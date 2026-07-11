---
weight: 80
title: "Tina's Secrets"
uid: XCoDy2Pf
---

<!-- curik:body:start -->
You might think you know a lot about Tina, but Tina actually has a lot of
secrets. However, they are not very secret, because someone wrote them all down, in
the [Python Turtle Documentation](https://docs.python.org/3.8/library/turtle.html).

If you want to know everything that Tina can do, you should read the
documentation, but here are some of the most interesting things, with links to
parts of the documentation. 

## Circles

See the <a href="https://docs.python.org/3.8/library/turtle.html#turtle.circle" target="_blank">documentation for the `.circle()` function</a>.

The `.circle()` function can make a lot of diferent shapes, because it doesn't
really draw a circle; it draws a polygon with a lot of sides and a hecatontagon
( thats a shape with 100 sides, obviously! ) looks a lot like a circle.  You can
set the number of sides with the `steps=` parameters. You can also set how far
Tina moves around the circle with the `extent=` parameter.


With `steps=6` you can draw a hexagon:

{{< trinket >}}
import turtle
tina = turtle.Turtle()
tina.shape('turtle')

#
# Draw a hexagon
#
tina.goto(0,-80)
tina.pendown()
tina.begin_fill()
tina.color('green')

tina.circle(130, steps=6)

tina.end_fill()
tina.penup()
tina.goto(30,-150)
{{< /trinket >}}

And with `extent=180` you can draw a half circle:

{{< trinket >}}
import turtle
tina = turtle.Turtle()
tina.shape('turtle')

#
# Draw half a circle
#

tina.penup()
tina.goto(30,-150)

tina.pendown()
tina.begin_fill()
tina.color('green')

tina.circle(130, extent=180)

tina.end_fill()
tina.penup()
{{< /trinket >}}

You can use both `steps` and `extent` at the same time, to make a lot of different shapes. Try something
like `tina.circle(130, steps=3, extent=180)` to see what happens.

 ( Hmmm .... does steps have to be a whole number? What would a decimal number of steps, like 1.4,  do? )

## Heading

You can turn Tina with `.left()` and `.right()`, but you can also set the direction that Tina is facing with the `.setheading()` function. The half circle we did above could have been a smile, if we use `.setheading(90)` before drawing the circle.

See the <a href="https://docs.python.org/3.8/library/turtle.html#turtle.setheading" target="_blank">documentation for the .setheading() function</a>.

{{< trinket >}}
import turtle
tina = turtle.Turtle()
tina.shape('turtle')

#
# Draw a smile
#

tina.penup()
tina.goto(-120,0)

tina.pendown()
tina.begin_fill()
tina.color('green')

tina.setheading(270)
tina.circle(130, extent=180)

tina.end_fill()
tina.penup()
{{< /trinket >}}

## Towards

The `.towards()` function can be used to get the angle that Tina needs to turn to be facing another turtle. This can be useful if you want to make Tina follow another turtle.

See the <a href="https://docs.python.org/3.8/library/turtle.html#turtle.towards" target="_blank">documentation for the `.towards()` function</a>.

{{< trinket height="400" >}}
import turtle
# First make Tina
tina = turtle.Turtle()
tina.shape('turtle')

# Then make Tony
tony = turtle.Turtle()
tony.shape('triangle')
tony.color('red')

tony.penup()
tony.setpos(-200,-150)
tony.pendown()

tina.penup()
tina.setpos(0,200)
tina.pendown()

for x in range(-200,200,10):
  
  tony.goto(x, -150) # Tony moves across bottom of screen
  
  # Get the angle Tina must face to be pointing at Tony
  heading = tina.towards(tony.xcor(), tony.ycor())

  # Turn tina towards Tony
  tina.setheading(heading)
  tina.forward(10) # Tina moves toward Tony
{{< /trinket >}}

<!-- curik:body:end -->

{{< instructor-guide >}}

Instructor guide content goes here.

{{< /instructor-guide >}}
 there's a whole lot of our programs that are running off the top of the screen, and that's because the previous model had the screen in the editors side by side. Can we try that? Let's split the width of the screen half editor, half screen, and then make it, I think, 600 high, so we need to make our screen at least 600 high. Let's try that. 