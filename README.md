<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
<!--
*** I'm using markdown "reference style" links for readability.
*** Reference links are enclosed in brackets [ ] instead of parentheses ( ).
*** See the bottom of this document for the declaration of the reference variables
*** https://www.markdownguide.org/basic-syntax/#reference-style-links
-->

<!-- PROJECT LOGO -->
<br />
<div align="center">
<h1 align="center">Music Player</h1>

  <p align="center">
    Music app to play local files on your device.
    <br />
  </p>
</div>

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->

## About The Project

![Music Player App][product-screenshot-1]

I created this app because I wanted to have a simple, ad-free way to listen to music I had saved on my phone. It can access album folders in the Music folder and play the songs that are located there.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Built With

- [![Flutter][Flutter.dev]][Flutter-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->

## Getting Started

Here you find the instructions on how to set up the project locally.

### Prerequisites

Make sure you have the following installed:

- [Flutter](https://docs.flutter.dev/install/manual) (current version used for the project is 3.44.8) with additional setup for [Android development](https://docs.flutter.dev/platform-integration/android/setup)
- Phone emulator set up in Android Studio (for development API 35 was used)

### Installation

1. Clone the repo (or download the project as a zip file)
   ```sh
   git clone https://github.com/alexS317/comfort_zone_remake
   cd comfort_zone_remake
   ```
2. Install dependencies
   ```sh
   flutter pub get
   ```
3. Launch your emulator

4. Run the app by using your code editor's GUI or the command
   ```sh
   flutter run
   ```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- USAGE EXAMPLES -->

## Usage

Folders in your Music folder are treated as albums. You can play them in shuffle or loop mode, or loop individual songs. Common options like pause/play, skipping to the previous/next song or jumping to any point within the song are available as well. The controls can also be accessed through Bluetooth devices that the phone is connected to, such as wireless headphones or a car radio.

To test this project properly, you'll have to add at least one folder containing some music files. In the device manager of Android Studio, select "Open in Device Explorer" from the dot menu of a running device. Navigate to storage/emulated/0/Music and add your folder per drag & drop. If it doesn't show up right away on the phone, you may have to restart the emulator and/or the virtual device itself.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ROADMAP -->

## Roadmap

- [x] Add fetching of album folders and song playback
- [x] Add audio controls for songs and playlists (play/pause, previous/next, looping, shuffling)
- [x] Add song progress bar
- [x] Add current song overlay
- [ ] Improve implementation of current song overlay
- [ ] Add settings to let user choose root folder for albums
- [ ] Add feature to create custom playlists and combine songs from several albums without copying

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ACKNOWLEDGMENTS -->

## Acknowledgments

- Based on [Best README Template](https://github.com/othneildrew/Best-README-Template)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->

[product-screenshot-1]: readme-screenshots/music-player-1.webp

<!-- Shields.io badges. You can a comprehensive list with many more badges at: https://github.com/inttter/md-badges -->

[Flutter.dev]: https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white
[Flutter-url]: https://flutter.dev/