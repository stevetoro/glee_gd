import gleam/bit_array
import glee_gd as egd
import glee_gd/egd as raw
import gleeunit
import gleeunit/should
import simplifile

pub fn main() {
  gleeunit.main()
}

pub fn color_test() {
  egd.color(#(0, 127, 255))
  |> should.equal(#(0.0, 127.0 /. 255.0, 1.0, 1.0))
}

pub fn destroy_returns_nil_test() {
  let image = egd.create(4, 4) |> should.be_ok
  egd.destroy(image)
  |> should.equal(Nil)
}

pub fn raw_ffi_returns_nil_test() {
  let image = raw.create(4, 4)
  let color = raw.color(#(0, 0, 0))

  raw.line(image, #(0, 0), #(3, 3), color)
  |> should.equal(Nil)

  raw.destroy(image)
  |> should.equal(Nil)
}

pub fn create_rejects_invalid_size_test() {
  egd.create(0, 1)
  |> should.equal(Error(egd.InvalidSize(0, 1)))

  egd.create(1, 0)
  |> should.equal(Error(egd.InvalidSize(1, 0)))

  egd.create(-5, 10)
  |> should.equal(Error(egd.InvalidSize(-5, 10)))
}

pub fn render_blank_png_test() {
  let image = egd.create(20, 20) |> should.be_ok
  let png = egd.render(image) |> should.be_ok
  egd.destroy(image)

  png |> should_be_png
}

pub fn render_after_destroy_test() {
  let image = egd.create(4, 4) |> should.be_ok
  egd.destroy(image)
  sleep(10)

  egd.render(image)
  |> should.equal(Error(egd.Destroyed))
}

@external(erlang, "timer", "sleep")
fn sleep(milliseconds: Int) -> Nil

pub fn render_ellipse_test() {
  let color = egd.color(#(109, 74, 126))
  let image =
    egd.create(500, 500)
    |> should.be_ok
    |> egd.filled_ellipse(#(100, 400), #(400, 100), color)

  image
  |> egd.render
  |> should.be_ok
  |> should_be_fixture("elixir-ellipse")

  egd.destroy(image)
}

pub fn render_rectangle_test() {
  let color = egd.color(#(0, 172, 216))
  let image =
    egd.create(500, 500)
    |> should.be_ok
    |> egd.filled_rectangle(#(100, 400), #(400, 100), color)

  image
  |> egd.render
  |> should.be_ok
  |> should_be_fixture("go-rectangle")

  egd.destroy(image)
}

pub fn render_triangle_test() {
  let color = egd.color(#(255, 175, 243))
  let image =
    egd.create(500, 500)
    |> should.be_ok
    |> egd.filled_triangle(#(250, 125), #(100, 375), #(400, 375), color)

  image
  |> egd.render
  |> should.be_ok
  |> should_be_fixture("gleam-triangle")

  egd.destroy(image)
}

pub fn line_test() {
  let color = egd.color(#(0, 0, 0))
  let image =
    egd.create(20, 20)
    |> should.be_ok
    |> egd.line(#(0, 0), #(19, 19), color)

  image |> should_draw_png
}

pub fn rectangle_test() {
  let color = egd.color(#(0, 0, 0))
  let image =
    egd.create(20, 20)
    |> should.be_ok
    |> egd.rectangle(#(2, 2), #(17, 17), color)

  image |> should_draw_png
}

pub fn polygon_test() {
  let color = egd.color(#(0, 0, 0))
  let image =
    egd.create(20, 20)
    |> should.be_ok
    |> egd.polygon([#(2, 2), #(17, 2), #(10, 17)], color)

  image |> should_draw_png
}

pub fn arc_test() {
  let color = egd.color(#(0, 0, 0))
  let image =
    egd.create(20, 20)
    |> should.be_ok
    |> egd.arc(#(2, 10), #(17, 10), color)

  image |> should_draw_png
}

pub fn arcd_test() {
  let color = egd.color(#(0, 0, 0))
  let image =
    egd.create(20, 20)
    |> should.be_ok
    |> egd.arcd(#(2, 10), #(17, 10), 8, color)

  image |> should_draw_png
}

fn should_draw_png(image) {
  let png = egd.render(image) |> should.be_ok
  egd.destroy(image)

  png |> should_be_png
  png |> should.not_equal(blank_png())
}

fn blank_png() -> BitArray {
  let image = egd.create(20, 20) |> should.be_ok
  let png = egd.render(image) |> should.be_ok
  egd.destroy(image)
  png
}

fn should_be_png(binary: BitArray) {
  binary
  |> bit_array.slice(at: 0, take: 8)
  |> should.equal(Ok(<<137, 80, 78, 71, 13, 10, 26, 10>>))
}

fn should_be_fixture(binary: BitArray, file: String) {
  let binary_b64 =
    binary
    |> bit_array.base64_encode(False)

  let file_b64 =
    simplifile.read_bits("test/fixtures/" <> file <> ".png")
    |> should.be_ok
    |> bit_array.base64_encode(False)

  binary_b64 |> should.equal(file_b64)
}
