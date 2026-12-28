# almighty-bolt studio

A tool for making the interface of a native app by hand and in code at once,
for [almighty-bolt](https://github.com/killianarts/almighty-bolt), the GUI
library for Common Lisp. It runs in the same Lisp as the app being made: the
canvas is the app, running with its own data, and an edit there changes it as it
is made. It is drawn with the library, in its `:almighty` theme.

- **Design:** a catalogue of widgets to drag onto the app, an outline, and an
  inspector of what is selected.
- **Wire:** the view and the code that wires it side by side, what wires each
  widget, and the app's state, live.
- **Debug:** the events the app was given, the time each frame took, its state,
  and what a screen reader reads of it.
- **Theme:** a theme made by eye, with every widget drawn in it, how readable it
  is, and its `define-theme` form.

Under them are a REPL in the app's package and the problems found in the wiring.
[With Emacs connected](https://github.com/killianarts/almighty-bolt/blob/master/docs/reference.md#the-studio-and-emacs),
the studio and a buffer keep in step.

## Use it

It needs what almighty-bolt needs: SBCL 2.6, on a Mac with Apple silicon or on
Windows 11.

```sh
make deps
make run
```

`make deps` puts the library in `vendored/`: a link to the checkout beside this
one (`../almighty-bolt`) if there is one, or else a clone. To have the studio in
the Lisp your app is in, load it at the REPL:

```lisp
(load "/path/to/almighty-bolt-studio/load.lisp")
(almighty-bolt-studio:open-studio)
```

Then type the function that makes your app, as `my-app:make-app`, in the bar of
the window on the canvas.

`make test` runs the tests, with no window, and `make smoke` opens the studio
and works it as VoiceOver does. `make shots` draws each mode to `tmp/shots/`.
What is planned is in the [roadmap](docs/roadmap.md).

The studio is released under the [MIT license](LICENSE).
