<!-- markdownlint-disable-file line-length -->

# ControllerBuddy-Flatpak

## 📖 Description

This repository provides the official Flatpak package for [ControllerBuddy](https://controllerbuddy.org), the highly advanced game controller mapping application.

In addition to the application itself, the package includes:

- Official [ControllerBuddy-Profiles](https://github.com/bwRavencl/ControllerBuddy-Profiles) located at `/app/share/ControllerBuddy-Profiles`
- Two helper scripts (`proton-wrapper.sh` and `dosbox-wrapper.sh`) to simplify integration with [Proton](https://github.com/ValveSoftware/Proton) and [DOSBox Staging](https://www.dosbox-staging.org)

## ⬇️ Installation

Open [controllerbuddy.flatpakref](https://flatpak.controllerbuddy.org/controllerbuddy.flatpakref) with your software center, such as GNOME Software or KDE Discover.

Alternatively, run from a terminal:

```sh
flatpak install https://flatpak.controllerbuddy.org/controllerbuddy.flatpakref
```

## 📜 Wrapper Scripts

The package includes two scripts (`proton-wrapper.sh` and `dosbox-wrapper.sh`) located in `/app/share/`. These enable seamless integration between ControllerBuddy, Steam/Proton games, and DOSBox Staging.
Using these scripts is optional.

> [!IMPORTANT]
> Although these scripts are delivered via Flatpak, they are intended to run inside the Steam Linux Runtime (Proton) or directly on the host system (DOSBox), rather than within the ControllerBuddy Flatpak container itself.

### ⚛️ Proton Wrapper

The `proton-wrapper.sh` script automates the following steps:

- Ensures the [Protontricks](https://github.com/matoking/protontricks) Flatpak is installed
- Disables native joysticks in the game's Proton prefix
- Updates the ControllerBuddy Flatpak
- Launches ControllerBuddy with the specified profile
- Ensures [PowerShell](https://github.com/powershell/powershell) is installed in the game's Proton prefix
- Runs the profile's configuration script within the game's Proton prefix
- Launches the game
- Shuts down ControllerBuddy when the game exits

Use the following commands as the game's **Launch Options** in Steam (replace `<profile.json>` with the ControllerBuddy profile filename).

- For **regular Steam games**:

    ```sh
    "$(steam-runtime-launch-client --host -- flatpak info -l de.bwravencl.ControllerBuddy)/files/share/proton-wrapper.sh" <profile.json> %command%
    ```

- For **Non-Steam games** that have been added to Steam:

    ```sh
    "$(flatpak info -l de.bwravencl.ControllerBuddy)/files/share/proton-wrapper.sh" <profile.json> %command%
    ```

> [!IMPORTANT]
> The `%command%` argument must be appended as shown above.
> Steam substitutes it with the actual launch command.
> Definitions of environment variables can be added at the beginning of the line, if necessary.

### 📺 DOSBox Wrapper

The `dosbox-wrapper.sh` script automates the following steps:

- Updates the ControllerBuddy Flatpak
- Launches ControllerBuddy with the specified profile
- Forces DOSBox to use the ControllerBuddy virtual joystick
- Overrides mouse sensitivity in DOSBox if `mouse_sensitivity` is provided
- Launches DOSBox
- Shuts down ControllerBuddy when DOSBox exits

Use the following commands (replace `<profile.json>` with the ControllerBuddy profile filename and `<dosbox.conf>` with the path of the DOSBox configuration file).

- For **regular DOS games**:

    ```sh
    "$(flatpak info -l de.bwravencl.ControllerBuddy)/files/share/dosbox-wrapper.sh" <profile.json> <dosbox.conf> [mouse_sensitivity]
    ```

- For **DOS games bought on Steam**:

    ```sh
    IGNORE='%command%'; "$(steam-runtime-launch-client --host -- flatpak info -l de.bwravencl.ControllerBuddy)/files/share/dosbox-wrapper.sh" <profile.json> <dosbox.conf> [mouse_sensitivity]
    ```

| Argument            | Description                                                      |
|---------------------|------------------------------------------------------------------|
| `profile.json`      | Filename of the ControllerBuddy profile                          |
| `dosbox.conf`       | Path of the DOSBox configuration file                            |
| `mouse_sensitivity` | Optional floating-point value setting the scale for mouse motion |

## 🛠️ Development

The project includes a [dev container](https://containers.dev) configuration with [Flatpak Builder](https://github.com/flathub/org.flatpak.Builder).

To use the container with the [dev container CLI](https://github.com/devcontainers/cli), follow these steps:

1. Create and start the container:

    ```sh
    devcontainer up
    ```

2. To build and install the Flatpak:

    ```sh
    devcontainer exec flatpak run org.flatpak.Builder \
      --force-clean --user --install-deps-from=flathub --repo=repo --install \
      build de.bwravencl.ControllerBuddy.yml
    ```

3. Launch the installed app (accessible via noVNC at <http://127.0.0.1:6080>):

    ```sh
    devcontainer exec flatpak de.bwravencl.ControllerBuddy
    ```

4. To create a `.flatpak` bundle from the build:

    ```sh
    devcontainer exec flatpak build-bundle \
      --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo \
      repo ControllerBuddy.flatpak de.bwravencl.ControllerBuddy
    ```

5. Lint the manifest:

    ```sh
    devcontainer exec flatpak run --command=flatpak-builder-lint \
      org.flatpak.Builder manifest de.bwravencl.ControllerBuddy.yml
    ```

6. Lint the repository created in step 2:

    ```sh
    devcontainer exec flatpak run --command=flatpak-builder-lint \
      org.flatpak.Builder repo repo
    ```

## ⚖️ License

[CC0 1.0 Universal](LICENSE)
