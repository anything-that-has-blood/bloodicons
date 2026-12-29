<a href="https://anything-that-has-blood.github.io/bloodicons/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/anything-that-has-blood/bloodicons/main/docs/hero-dark.png">
    <img src="https://raw.githubusercontent.com/anything-that-has-blood/bloodicons/main/docs/hero.png" alt="Bloodicons: one thin line, one solid part. 638 icons for the web.">
  </picture>
</a>

# Bloodicons

638 line icons for the web, as React components and plain SVG. They follow your text colour. The solid part can have a colour of its own, and in 251 icons it moves.

**[Browse the icons](https://anything-that-has-blood.github.io/bloodicons/)**: search, set colour and movement, copy the code.

## Install

```sh
npm install https://github.com/anything-that-has-blood/bloodicons/releases/download/v0.2.0/bloodicons-0.2.0.tgz
```

## React

```jsx
import { Bell, LoaderCircle, Trash2 } from "bloodicons"
import "bloodicons/motion.css" // only for movement

<Bell />
<Trash2 size={20} solid="crimson" motion="hover" />
<LoaderCircle title="Loading" />
```

| Prop | Default | |
| --- | --- | --- |
| `size` | `24` | width and height |
| `solid` | text colour | colour of the solid part |
| `strokeWidth` | `1.5` | the thin line; solid lines are 1.5 times as thick |
| `motion` | `none` | `hover`, `always`, `once` or `none`; loaders default to `always` |
| `title` | | name for screen readers; without it they skip the icon |

All other props go to the `svg`. Bundlers leave out the icons you do not import. Types are included.

## Other frameworks

`bloodicons/nodes` has the same icons as plain data and imports nothing. Each is a list of tags with their attributes, named as in SVG. In Solid:

```jsx
import { For } from "solid-js"
import { Dynamic } from "solid-js/web"
import { Bell } from "bloodicons/nodes"

const Icon = props => (
  <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor"
    stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
    <For each={props.node}>{([tag, attributes]) => <Dynamic component={tag} {...attributes} />}</For>
  </svg>
)

<Icon node={Bell} />
```

The type of such a list is `IconNode`.

## Plain SVG

Copy an icon from [the website](https://anything-that-has-blood.github.io/bloodicons/) or take the file from [`svg/`](https://github.com/anything-that-has-blood/bloodicons/tree/main/svg), and put it in your HTML. In an `<img>` it cannot take your colours.

For movement, add the stylesheet. "Copy SVG" on the website already includes the attributes:

```html
<link rel="stylesheet" href="https://anything-that-has-blood.github.io/bloodicons/motion.css">
```

## Colour

Icons use `currentColor`, so they follow light and dark by themselves. To colour all solid parts:

```css
:root { --bloodicons-solid: crimson }
```

## Movement

`hover` also plays when the button or link around the icon is hovered. With reduced motion turned on, only loaders move, slowly.

## Names

The names are those of [Lucide](https://lucide.dev), so `trash-2` is `Trash2` and most imports stay the same. The drawings are our own.

## Contributing

The icons are written in [Blood](https://blood-lang.org), in `src/icons_*.blood`:

```
icon("lock", "password, private")
    .line(rect(4.0, 10.5, 16.0, 10.5, 3.5))
    .line(path("M7.5 10.5V7.5a4.5 4.5 0 0 1 9 0v3"))
    .solid(circle(12.0, 15.75, 1.6))
    .moves("pop"),
```

`line` is the thin outline, `solid` a filled shape, `heavy` a thicker line, and `moves` a movement from `src/motion.blood`. Draw between 2 and 22 on a grid of 24, with round ends, and give an icon at most one small solid part: the part that acts.

```sh
blood test
sh scripts/build.sh   # svg/, the package in dist/, the website in out/pages/
```

The build needs `wasm-ld`, a part of LLVM's lld. The website is Blood too: `src/page.blood` writes the HTML, and `src/browser.blood` runs in the browser as WebAssembly.

## Licence

[MIT](LICENSE)
