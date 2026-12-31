//// Low-level Erlang bindings for EGD.
////
//// Prefer the pipe-friendly wrappers in `glee_gd`.

/// An Erlang process identifier.
pub type Pid

/// An EGD image process.
pub type Image =
  Pid

/// An RGBA color with channels in the range `0.0` to `1.0`.
pub type Color =
  #(Float, Float, Float, Float)

/// An RGB color with integer channels, typically `0` to `255`.
pub type RGB =
  #(Int, Int, Int)

/// A pixel coordinate.
pub type Point =
  #(Int, Int)

/// The Erlang atom `ok` returned by EGD casts.
type Ok

/// Draw an arc from `p1` to `p2`.
pub fn arc(image: Image, p1: Point, p2: Point, color: Color) -> Nil {
  let _ = arc_ffi(image, p1, p2, color)
  Nil
}

@external(erlang, "egd", "arc")
fn arc_ffi(image: Image, p1: Point, p2: Point, color: Color) -> Ok

/// Draw an arc from `p1` to `p2` with curvature `d`.
pub fn arcd(image: Image, p1: Point, p2: Point, d: Int, color: Color) -> Nil {
  let _ = arcd_ffi(image, p1, p2, d, color)
  Nil
}

@external(erlang, "egd", "arc")
fn arcd_ffi(image: Image, p1: Point, p2: Point, d: Int, color: Color) -> Ok

/// Convert an RGB triple to an EGD color.
@external(erlang, "egd", "color")
pub fn color(color: RGB) -> Color

/// Create an image of `width` by `height` pixels.
@external(erlang, "egd", "create")
pub fn create(width: Int, height: Int) -> Image

/// Stop the image process.
pub fn destroy(image: Image) -> Nil {
  let _ = destroy_ffi(image)
  Nil
}

@external(erlang, "egd", "destroy")
fn destroy_ffi(image: Image) -> Ok

/// Draw a filled ellipse inside the box from `p1` to `p2`.
pub fn filled_ellipse(image: Image, p1: Point, p2: Point, color: Color) -> Nil {
  let _ = filled_ellipse_ffi(image, p1, p2, color)
  Nil
}

@external(erlang, "egd", "filledEllipse")
fn filled_ellipse_ffi(image: Image, p1: Point, p2: Point, color: Color) -> Ok

/// Draw a filled rectangle from `p1` to `p2`.
pub fn filled_rectangle(
  image: Image,
  p1: Point,
  p2: Point,
  color: Color,
) -> Nil {
  let _ = filled_rectangle_ffi(image, p1, p2, color)
  Nil
}

@external(erlang, "egd", "filledRectangle")
fn filled_rectangle_ffi(image: Image, p1: Point, p2: Point, color: Color) -> Ok

/// Draw a filled triangle through `p1`, `p2`, and `p3`.
pub fn filled_triangle(
  image: Image,
  p1: Point,
  p2: Point,
  p3: Point,
  color: Color,
) -> Nil {
  let _ = filled_triangle_ffi(image, p1, p2, p3, color)
  Nil
}

@external(erlang, "egd", "filledTriangle")
fn filled_triangle_ffi(
  image: Image,
  p1: Point,
  p2: Point,
  p3: Point,
  color: Color,
) -> Ok

/// Print debug information about the image to standard output.
pub fn information(image: Image) -> Nil {
  let _ = information_ffi(image)
  Nil
}

@external(erlang, "egd", "information")
fn information_ffi(image: Image) -> Ok

/// Draw a line from `p1` to `p2`.
pub fn line(image: Image, p1: Point, p2: Point, color: Color) -> Nil {
  let _ = line_ffi(image, p1, p2, color)
  Nil
}

@external(erlang, "egd", "line")
fn line_ffi(image: Image, p1: Point, p2: Point, color: Color) -> Ok

/// Draw a filled polygon through `points`.
pub fn polygon(image: Image, points: List(Point), color: Color) -> Nil {
  let _ = polygon_ffi(image, points, color)
  Nil
}

@external(erlang, "egd", "polygon")
fn polygon_ffi(image: Image, points: List(Point), color: Color) -> Ok

/// Draw a rectangle outline from `p1` to `p2`.
pub fn rectangle(image: Image, p1: Point, p2: Point, color: Color) -> Nil {
  let _ = rectangle_ffi(image, p1, p2, color)
  Nil
}

@external(erlang, "egd", "rectangle")
fn rectangle_ffi(image: Image, p1: Point, p2: Point, color: Color) -> Ok

/// Render the image to PNG bytes.
///
/// Prefer `glee_gd.render`, which returns `Result` if the image is gone.
@external(erlang, "egd", "render")
pub fn render(image: Image) -> BitArray
