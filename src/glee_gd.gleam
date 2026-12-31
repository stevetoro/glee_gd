//// Gleam bindings for the Erlang Graphical Drawer.
////
//// Each image is an Erlang process. Create an image, draw on it, render it to
//// PNG bytes, then destroy it. Drawing functions return the same image so they
//// can be piped.

import glee_gd/egd

/// An EGD image. The process handle is private.
pub opaque type Image {
  Image(egd.Image)
}

/// An RGBA color with channels in the range `0.0` to `1.0`.
pub type Color =
  egd.Color

/// An RGB color with integer channels, typically `0` to `255`.
pub type RGB =
  egd.RGB

/// A pixel coordinate.
pub type Point =
  egd.Point

/// Why `create` or `render` could not complete.
pub type Error {
  /// Width and height must both be greater than zero.
  InvalidSize(width: Int, height: Int)
  /// The image process is no longer running.
  Destroyed
}

/// Draw an arc from `p1` to `p2`.
///
/// The radius is taken from the bounding box of the two points.
pub fn arc(image: Image, p1: Point, p2: Point, color: Color) {
  let Image(raw) = image
  egd.arc(raw, p1, p2, color)
  image
}

/// Draw an arc from `p1` to `p2` with curvature `d`.
pub fn arcd(image: Image, p1: Point, p2: Point, d: Int, color: Color) {
  let Image(raw) = image
  egd.arcd(raw, p1, p2, d, color)
  image
}

/// Convert an RGB triple to the color value used by drawing functions.
///
/// Each channel is an integer, typically `0` to `255`.
pub fn color(color: RGB) {
  egd.color(color)
}

/// Create an image of `width` by `height` pixels.
///
/// The image starts as a blank white canvas. Call `destroy` when finished.
/// Returns `Error(InvalidSize(...))` unless both dimensions are greater than zero.
pub fn create(width: Int, height: Int) -> Result(Image, Error) {
  case width > 0 && height > 0 {
    True -> Ok(Image(egd.create(width, height)))
    False -> Error(InvalidSize(width:, height:))
  }
}

/// Stop the image process and free its resources.
///
/// Do not use the image after calling this function.
pub fn destroy(image: Image) -> Nil {
  let Image(raw) = image
  egd.destroy(raw)
}

/// Draw a filled ellipse inside the box from `p1` to `p2`.
pub fn filled_ellipse(image: Image, p1: Point, p2: Point, color: Color) {
  let Image(raw) = image
  egd.filled_ellipse(raw, p1, p2, color)
  image
}

/// Draw a filled rectangle from `p1` to `p2`.
pub fn filled_rectangle(image: Image, p1: Point, p2: Point, color: Color) {
  let Image(raw) = image
  egd.filled_rectangle(raw, p1, p2, color)
  image
}

/// Draw a filled triangle through `p1`, `p2`, and `p3`.
pub fn filled_triangle(
  image: Image,
  p1: Point,
  p2: Point,
  p3: Point,
  color: Color,
) {
  let Image(raw) = image
  egd.filled_triangle(raw, p1, p2, p3, color)
  image
}

/// Print debug information about the image to standard output.
pub fn information(image: Image) {
  let Image(raw) = image
  egd.information(raw)
  image
}

/// Draw a line from `p1` to `p2`.
pub fn line(image: Image, p1: Point, p2: Point, color: Color) {
  let Image(raw) = image
  egd.line(raw, p1, p2, color)
  image
}

/// Draw a filled polygon through `points`.
pub fn polygon(image: Image, points: List(Point), color: Color) {
  let Image(raw) = image
  egd.polygon(raw, points, color)
  image
}

/// Draw a rectangle outline from `p1` to `p2`.
pub fn rectangle(image: Image, p1: Point, p2: Point, color: Color) {
  let Image(raw) = image
  egd.rectangle(raw, p1, p2, color)
  image
}

/// Render the image to PNG bytes.
///
/// The result is a binary, not UTF-8 text. Write it to a file or send it as
/// binary data. Returns `Error(Destroyed)` if the image process is gone.
pub fn render(image: Image) -> Result(BitArray, Error) {
  let Image(raw) = image
  render_ffi(raw)
}

@external(erlang, "glee_gd_ffi", "render")
fn render_ffi(image: egd.Image) -> Result(BitArray, Error)
