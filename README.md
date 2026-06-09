# Gym Exercise Image Generator

Simple bash script that takes a set of base exercise images and a set of gym logos and generates versions of every exercise image for each gym with its logo in the corner, using ImageMagick.

---

## Dependencies

- ImageMagick
  - Fedora: `sudo dnf in -y ImageMagick`

---

## Instructions

1. Place the logos of the gyms you frequent in [./gyms/](gyms/).
2. Place the images of the exercises you need in [./exercises/base/](exercises/base/).
3. Run the script: `./generate-images.sh`.

## Options

All options are optional. Run `./generate-images.sh --help` for a quick reference.

| Option                  | Default            | Description                                               |
| ----------------------- | ------------------ | --------------------------------------------------------- |
| `-e`, `--exercises-dir` | `./exercises/base` | Directory containing base exercise images.                |
| `-g`, `--gyms-dir`      | `./gyms`           | Directory containing gym logo images.                     |
| `-s`, `--size`          | `120x120`          | Logo resize dimensions passed to ImageMagick's `-resize`. |
| `-p`, `--position`      | `southeast`        | Gravity for logo placement (e.g. `northwest`, `center`).  |
| `-o`, `--offset`        | `+10+10`           | Pixel offset from the chosen gravity (e.g. `+10+10`).     |
| `-h`, `--help`          | —                  | Print usage and exit.                                     |

Example with a smaller logo in the top-left corner:

```bash
./generate-images.sh -s 80x80 -p northwest -o +10+10
```

## Example

#### Input

```
.
├── exercises
│   └── base
│       └── wide-grip-pulldown.png
└── gyms
    └── specific-gym.png
```

#### Result

```
.
├── exercises
│   ├── base
│   │   └── wide-grip-pulldown.png
│   └── specific-gym
│       └── wide-grip-pulldown.png
└── gyms
    └── specific-gym.png
```

---

## Use Case

Every popular workout tracking app on the market features generic versions of exercises that can be included in created workout programmes. Using those default exercises only works if you train at a single gym and only use a single model of machine per exercise, because your working weight will vary between different machines of the same exercise.

In my opinion, the ideal workout tracker would allow users to create gym-specific instances of each exercise, thereby keeping metadata like its name, description, instructions, muscles worked, etc. the same, but tracking progression independently for each gym. However, no such app exists—at least for now—so the best workaround is to create gym-specific exercises as custom exercises.

As of June 2026, I am currently using [Lyfta](https://www.lyfta.app/), which allows assigning images to custom exercises. I don't want to take pictures of the machines at my gym, because, for one, I would be a little embarrassed, and second, they would look out of place among the digitally rendered default exercises. This script lets me download Lyfta's exercise images and, in one go, generate versions for all the gyms I need. Much cleaner than seeing a square bracket `[` as the placeholder for every exercise (I add the gym's abbreviation in square brackets as the prefix for my custom exercises).
