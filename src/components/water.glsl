varying vec2 vUv;
uniform float motion, aspect;

float hash(vec2 p) {
  vec3 a = fract(p.xyx * vec3(.1031,.1030,.0973));
  a += dot(a, a.yzx + 33.33);
  return fract((a.x + a.y) * a.z);
}

float noise(vec2 p) {
  vec2 i = floor(p), u = fract(p);
  u = u*u*(3.-2.*u);
  return mix(mix(hash(i),hash(i+vec2(1,0)),u.x),
             mix(hash(i+vec2(0,1)),hash(i+1.),u.x),u.y);
}

// Accumulate wave slopes, carrying short ripples along the longer swells.
vec2 slope(vec2 p, float footprint) {
  vec2 dir = vec2(.8,.6), n = vec2(0);
  float k = 8., weight = .109;
  for (int i=0; i<24; ++i) {
    float phase = k * dot(p,dir) + sqrt(k)*motion*.14 + float(i)*43.7;
    float s = sin(phase);
    vec2 gradient = dir*cos(phase)*(1.+.46*s);
    n += gradient * weight * (1.-smoothstep(.5,3.,k*footprint));
    p -= .29 * gradient / k;
    dir = mat2(-.73737,.67549,-.67549,-.73737)*dir;
    k *= 1.239;
    weight *= .917;
  }
  return n;
}

void main() {
  vec2 uv = (vUv-.5)*vec2(aspect,1);
  vec2 delta = uv-vec2(0,.27);
  float radius = length(delta);
  vec3 ray = normalize(vec3(uv,.76));
  ray.yz = mat2(.882,-.471,.471,.882)*ray.yz;
  vec2 p = ray.xz/max(.04,ray.y);
  vec2 waves = slope(p,length(fwidth(p)));
  vec3 normal = normalize(vec3(waves.x,1.,waves.y));

  // The edge of Snell's window breaks up as individual facets tilt.
  float incidence = dot(ray,normal);
  float edge = .009 + .42*fwidth(incidence);
  float sky = smoothstep(.661-edge,.661+edge,incidence);
  vec3 transmitted = refract(ray,-normal,1.333);
  float sun = length(transmitted-normalize(vec3(0,.435,.9)));
  float clarity = smoothstep(.05,.63,ray.y);
  float light = exp(-2.8*radius);
  vec3 deep = mix(vec3(.001,.036,.115),vec3(.0,.47,.65),light);
  vec3 reflection = vec3(.002,.095,.17) + vec3(.0,.46,.55)*light;
  reflection += vec3(.02,.24,.28)*pow(max(0.,incidence),3.);
  vec3 surface = mix(reflection,vec3(.10,.59,.69)+vec3(.24,.26,.27)*transmitted.y,sky);
  surface += vec3(.58,.77,.8)*exp(-7.*sun) + 2.8*exp(-29.*sun);
  vec3 color = mix(deep,surface,clarity);

  // Scattered light fans out from the refracted sun.
  float angle = atan(delta.x,-delta.y);
  float t = motion*.055;
  float shafts = .55*noise(vec2(angle*9.,t)) + .32*noise(vec2(angle*32.,t+3.))
               + .18*noise(vec2(angle*92.,t*1.7)) + .09*noise(vec2(angle*217.,t));
  color += vec3(.105,.48,.54)*shafts*shafts*exp(-1.7*radius)*smoothstep(-.14,.24,-delta.y);
  color += vec3(.04,.22,.26)*light + vec3(1.,.99,.88)*1.65*exp(-19.*radius);
  color = min(color, .82 + .18*(1.-exp(-max(color-.82,0.)/.18)));
  color *= 1.-.46*smoothstep(.32,1.14,length(uv));

  // Sparse suspended particles at different distances.
  for (int i=0;i<3;i++) {
    float layer = float(i);
    vec2 q = uv*(19.+layer*23.) + vec2(.18*sin(t+layer+uv.y*3.),-t*(.6+layer));
    vec2 cell = floor(q);
    float seed = hash(cell);
    float d = length(fract(q)-.18-.64*vec2(hash(cell+7.),hash(cell-5.)));
    color += vec3(.55,.92,1.)*smoothstep(.85,1.,seed)*(.32*exp(-620.*d*d)+.06*exp(-65.*d*d));
  }
  gl_FragColor = vec4(color + (hash(gl_FragCoord.xy)-.5)*.012,1.);
}
