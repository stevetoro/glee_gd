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

/// Draw an arc from `p1` to `p2`.
@external(erlang, "egd", "arc")
pub fn arc(image: Image, p1: Point, p2: Point, color: Color) -> Nil

/// Draw an arc from `p1` to `p2` with curvature `d`.
@external(erlang, "egd", "arc")
pub fn arcd(image: Image, p1: Point, p2: Point, d: Int, color: Color) -> Nil

/// Convert an RGB triple to an EGD color.
@external(erlang, "egd", "color")
pub fn color(color: RGB) -> Color

/// Create an image of `width` by `height` pixels.
@external(erlang, "egd", "create")
pub fn create(width: Int, height: Int) -> Image

/// Stop the image process.
@external(erlang, "egd", "destroy")
pub fn destroy(image: Image) -> Nil

/// Draw a filled ellipse inside the box from `p1` to `p2`.
@external(erlang, "egd", "filledEllipse")
pub fn filled_ellipse(image: Image, p1: Point, p2: Point, color: Color) -> Nil

/// Draw a filled rectangle from `p1` to `p2`.
@external(erlang, "egd", "filledRectangle")
pub fn filled_rectangle(image: Image, p1: Point, p2: Point, color: Color) -> Nil

/// Draw a filled triangle through `p1`, `p2`, and `p3`.
@external(erlang, "egd", "filledTriangle")
pub fn filled_triangle(
  image: Image,
  p1: Point,
  p2: Point,
  p3: Point,
  color: Color,
) -> Nil

/// Print debug information about the image to standard output.
@external(erlang, "egd", "information")
pub fn information(image: Image) -> Nil

/// Draw a line from `p1` to `p2`.
@external(erlang, "egd", "line")
pub fn line(image: Image, p1: Point, p2: Point, color: Color) -> Nil

/// Draw a filled polygon through `points`.
@external(erlang, "egd", "polygon")
pub fn polygon(image: Image, points: List(Point), color: Color) -> Nil

/// Draw a rectangle outline from `p1` to `p2`.
@external(erlang, "egd", "rectangle")
pub fn rectangle(image: Image, p1: Point, p2: Point, color: Color) -> Nil

/// Render the image to PNG bytes.
@external(erlang, "egd", "render")
pub fn render(image: Image) -> String
