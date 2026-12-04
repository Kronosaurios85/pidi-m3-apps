"""Conversión sRGB <-> CIELAB (D65) para derivar tonos PIDI (L* sobre el matiz de la clave)."""
import math

def _lin(c):
    c /= 255
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4

def _gam(c):
    c = 12.92 * c if c <= 0.0031308 else 1.055 * c ** (1 / 2.4) - 0.055
    return c * 255

WX, WY, WZ = 0.95047, 1.0, 1.08883

def _f(t):
    return t ** (1 / 3) if t > 216 / 24389 else (24389 / 27 * t + 16) / 116

def _finv(t):
    return t ** 3 if t ** 3 > 216 / 24389 else (116 * t - 16) / (24389 / 27)

def hex_to_lab(h):
    h = h.lstrip('#')
    r, g, b = (_lin(int(h[i:i + 2], 16)) for i in (0, 2, 4))
    x = 0.4124 * r + 0.3576 * g + 0.1805 * b
    y = 0.2126 * r + 0.7152 * g + 0.0722 * b
    z = 0.0193 * r + 0.1192 * g + 0.9505 * b
    fx, fy, fz = _f(x / WX), _f(y / WY), _f(z / WZ)
    return 116 * fy - 16, 500 * (fx - fy), 200 * (fy - fz)

def lab_to_rgb(L, a, b):
    fy = (L + 16) / 116
    fx, fz = fy + a / 500, fy - b / 200
    x, y, z = WX * _finv(fx), WY * _finv(fy), WZ * _finv(fz)
    r = 3.2406 * x - 1.5372 * y - 0.4986 * z
    g = -0.9689 * x + 1.8758 * y + 0.0415 * z
    bb = 0.0557 * x - 0.2040 * y + 1.0570 * z
    return [_gam(c) if c > 0 else -1 for c in (r, g, bb)]

def tone(key, L):
    """Color con luminosidad L* y el matiz de `key`; el croma de la clave es el máximo."""
    _, a, b = hex_to_lab(key)
    C, H = math.hypot(a, b), math.atan2(b, a)
    rgb = lab_to_rgb(L, C * math.cos(H), C * math.sin(H))
    if not all(-0.5 <= v <= 255.5 for v in rgb):
        lo, hi = 0.0, C
        for _ in range(40):
            c = (lo + hi) / 2
            cand = lab_to_rgb(L, c * math.cos(H), c * math.sin(H))
            if all(-0.5 <= v <= 255.5 for v in cand):
                rgb, lo = cand, c
            else:
                hi = c
        if not all(-0.5 <= v <= 255.5 for v in rgb):
            rgb = lab_to_rgb(L, 0, 0)
    best = rgb
    return '#' + ''.join(f'{max(0, min(255, round(v))):02X}' for v in best)

def luminance(h):
    h = h.lstrip('#')
    r, g, b = (_lin(int(h[i:i + 2], 16)) for i in (0, 2, 4))
    return 0.2126 * r + 0.7152 * g + 0.0722 * b

def contrast(a, b):
    la, lb = sorted((luminance(a), luminance(b)), reverse=True)
    return (la + 0.05) / (lb + 0.05)
