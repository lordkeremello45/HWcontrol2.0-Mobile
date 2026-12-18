# Design System — Color Tokens

All project-owned design colors are authored as six-digit HEX strings in
`lib/app/app_theme.dart`, using the exact `#RRGGBB` format.

The `AppColors.fromHex()` helper validates the format and converts a token to
an opaque Flutter `Color`. Alpha is not written into palette tokens; opacity
should be applied separately at the point of use.

| Token | HEX | Intended use |
|---|---|---|
| Background | `#0B1220` | Main application background |
| Surface | `#151F30` | Cards and panels |
| Surface elevated | `#1C2A3D` | Elevated surfaces |
| Primary | `#168BFF` | Brand and primary actions |
| Primary hover | `#40A3FF` | Interactive emphasis |
| Primary muted | `#173E68` | Selected navigation state |
| Text primary | `#F2F6FC` | Main text |
| Text secondary | `#9BAEC4` | Supporting text |
| Border | `#29394F` | Dividers and outlines |
| Success | `#27C98B` | Success state |
| Warning | `#FFB547` | Warning state |
| Error | `#F06464` | Error state |

## Rules

- Do not hardcode project palette colors inside feature screens.
- Add new palette tokens here before using them in widgets.
- Keep tokens in `#RRGGBB`; do not store Flutter ARGB literals as palette
  definitions.
- Use semantic tokens (such as `success`, `warning`, and `error`) instead
  of selecting colors ad hoc.
- If a future theme is added, keep the same semantic token contract.
