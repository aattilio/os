import QtQuick
import QtQuick.Shapes

// The 15x15 Omarchy glyph (logo.svg), shaded into five horizontal bands from
// the theme's accent to match the shutdown icon (omarchy-theme-logo-colors).
// The 20-unit cells give a 300x300 square, the size of Plymouth's logo.png.
Item {
  id: logo

  property color color

  width: 300
  height: 300

  readonly property string glyphPath: "M0 0h20v20h-20z M20 0h20v20h-20z M40 0h20v20h-20z M60 0h20v20h-20z M80 0h20v20h-20z M100 0h20v20h-20z M120 0h20v20h-20z M140 0h20v20h-20z M160 0h20v20h-20z M180 0h20v20h-20z M200 0h20v20h-20z M220 0h20v20h-20z M240 0h20v20h-20z M260 0h20v20h-20z M280 0h20v20h-20z M0 20h20v20h-20z M140 20h20v20h-20z M280 20h20v20h-20z M0 40h20v20h-20z M40 40h20v20h-20z M60 40h20v20h-20z M80 40h20v20h-20z M100 40h20v20h-20z M120 40h20v20h-20z M140 40h20v20h-20z M220 40h20v20h-20z M240 40h20v20h-20z M280 40h20v20h-20z M0 60h20v20h-20z M40 60h20v20h-20z M240 60h20v20h-20z M280 60h20v20h-20z M0 80h20v20h-20z M40 80h20v20h-20z M240 80h20v20h-20z M280 80h20v20h-20z M0 100h20v20h-20z M40 100h20v20h-20z M240 100h20v20h-20z M280 100h20v20h-20z M0 120h20v20h-20z M40 120h20v20h-20z M240 120h20v20h-20z M280 120h20v20h-20z M0 140h20v20h-20z M20 140h20v20h-20z M40 140h20v20h-20z M240 140h20v20h-20z M280 140h20v20h-20z M0 160h20v20h-20z M40 160h20v20h-20z M240 160h20v20h-20z M280 160h20v20h-20z M0 180h20v20h-20z M40 180h20v20h-20z M240 180h20v20h-20z M280 180h20v20h-20z M0 200h20v20h-20z M40 200h20v20h-20z M240 200h20v20h-20z M280 200h20v20h-20z M0 220h20v20h-20z M40 220h20v20h-20z M240 220h20v20h-20z M280 220h20v20h-20z M0 240h20v20h-20z M40 240h20v20h-20z M60 240h20v20h-20z M80 240h20v20h-20z M100 240h20v20h-20z M120 240h20v20h-20z M140 240h20v20h-20z M160 240h20v20h-20z M180 240h20v20h-20z M200 240h20v20h-20z M220 240h20v20h-20z M240 240h20v20h-20z M280 240h20v20h-20z M0 260h20v20h-20z M140 260h20v20h-20z M280 260h20v20h-20z M0 280h20v20h-20z M20 280h20v20h-20z M40 280h20v20h-20z M60 280h20v20h-20z M80 280h20v20h-20z M100 280h20v20h-20z M120 280h20v20h-20z M140 280h20v20h-20z M180 280h20v20h-20z M200 280h20v20h-20z M220 280h20v20h-20z M240 280h20v20h-20z M260 280h20v20h-20z M280 280h20v20h-20z"

  // Same five-step lightness and saturation curve as omarchy-theme-logo-colors,
  // mapped onto the glyph's 15-row pixel grid (rows 0..4, 4..6, 6..9, 9..11, 11..15).
  readonly property var bands: {
    const h = color.hslHue < 0 ? 0 : color.hslHue
    const l = color.hslLightness
    const s = color.hslSaturation
    const mid = Math.max(0.45, Math.min(0.72, l))
    const l0 = Math.min(0.92, mid + (1 - mid) * 0.62)
    const l1 = Math.min(0.84, mid + (1 - mid) * 0.30)
    const l3 = Math.max(0.28, mid * 0.66)
    const l4 = Math.max(0.18, mid * 0.38)
    return [
      { start: 0, end: 4, color: Qt.hsla(h, s, l0, 1) },
      { start: 4, end: 6, color: Qt.hsla(h, s, l1, 1) },
      { start: 6, end: 9, color: Qt.hsla(h, s, mid, 1) },
      { start: 9, end: 11, color: Qt.hsla(h, s * 0.65, l3, 1) },
      { start: 11, end: 15, color: Qt.hsla(h, s * 0.50, l4, 1) }
    ]
  }

  Repeater {
    model: logo.bands

    Item {
      required property var modelData

      x: 0
      y: logo.height * modelData.start / 15
      width: logo.width
      height: logo.height * modelData.end / 15 - y
      clip: true

      Shape {
        y: -parent.y
        width: logo.width
        height: logo.height

        ShapePath {
          fillColor: modelData.color
          strokeColor: "transparent"
          fillRule: ShapePath.OddEvenFill
          scale: Qt.size(logo.width / 300, logo.height / 300)

          PathSvg {
            path: logo.glyphPath
          }
        }
      }
    }
  }
}
