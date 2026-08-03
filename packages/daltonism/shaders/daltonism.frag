#include <flutter/runtime_effect.glsl>

// Colour vision deficiency simulation and correction, done properly.
//
// The 3x3 matrices this package uses are defined for LINEAR RGB. A
// ColorFilter.matrix cannot linearise — Skia applies it straight onto
// gamma-encoded channels — so the widget-wide path used to render a
// noticeably different, far too dark result than ColorTransform.simulate
// produced for the same colour. This shader decodes, transforms and
// re-encodes, which is the only way to get the two to agree.

// Set by the engine to the size of the bound texture. Must be first.
uniform vec2 uSize;

// The simulation matrix, row-major.
uniform vec3 uRow0;
uniform vec3 uRow1;
uniform vec3 uRow2;

// The Daltonize error-shift matrix, row-major. Unused when simulating.
uniform vec3 uShift0;
uniform vec3 uShift1;
uniform vec3 uShift2;

// How far to carry the effect, 0 to 1.
uniform float uSeverity;

// 0 simulates the deficiency, 1 corrects for it.
uniform float uMode;

// Set by the engine to the filter input. Must be present.
uniform sampler2D uTexture;

out vec4 fragColor;

float toLinear(float c) {
  return c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4);
}

float toSrgb(float c) {
  return c <= 0.0031308 ? c * 12.92 : 1.055 * pow(c, 1.0 / 2.4) - 0.055;
}

vec3 decode(vec3 c) {
  return vec3(toLinear(c.r), toLinear(c.g), toLinear(c.b));
}

vec3 encode(vec3 c) {
  return vec3(toSrgb(c.r), toSrgb(c.g), toSrgb(c.b));
}

void main() {
  vec2 uv = FlutterFragCoord().xy / uSize;
#ifdef IMPELLER_TARGET_OPENGLES
  uv.y = 1.0 - uv.y;
#endif

  vec4 src = texture(uTexture, uv);

  // The texture arrives premultiplied. Transforming premultiplied channels
  // would darken anything translucent, so undo it and put it back at the end.
  vec3 straight = src.a > 0.0 ? src.rgb / src.a : src.rgb;

  vec3 lin = decode(straight);

  // Severity blends the matrix towards identity, which is the same thing as
  // blending in linear light and is what ColorTransform.simulate does.
  vec3 r0 = mix(vec3(1.0, 0.0, 0.0), uRow0, uSeverity);
  vec3 r1 = mix(vec3(0.0, 1.0, 0.0), uRow1, uSeverity);
  vec3 r2 = mix(vec3(0.0, 0.0, 1.0), uRow2, uSeverity);

  vec3 simSrgb = encode(
    clamp(vec3(dot(r0, lin), dot(r1, lin), dot(r2, lin)), 0.0, 1.0)
  );

  vec3 result;
  if (uMode < 0.5) {
    result = simSrgb;
  } else {
    // Daltonize: take what the viewer cannot see and put it where they can.
    // On the encoded channels, because that is where the shift coefficients
    // were chosen — see ColorTransform.correct.
    vec3 err = straight - simSrgb;
    vec3 shift = vec3(dot(uShift0, err), dot(uShift1, err), dot(uShift2, err));
    result = clamp(straight + shift, 0.0, 1.0);
  }

  fragColor = vec4(result * src.a, src.a);
}
