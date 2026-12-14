<p align="center">
  <img src="./assets/logo.svg" alt="iPhoto" width="144">
</p>

<h1 align="center">iPhoto</h1>

[简体中文](./README_zh.md) | English

## Features

- Fully static, no backend required, easy to deploy, excellent performance
- Supports CI/CD via GitHub Actions
- Allows setting a password and hint for individual folders

## Preview

![iPhoto gallery in light mode](./assets/preview.png)

![Question prompt for a protected folder](./assets/need_password.png)

## Quick Start

First, click the `Use this template` button on GitHub to create a new repository. Edit the `meta.yml` file and photos in the `photos` directory, and push to your repository. GitHub Actions will automatically build and deploy to GitHub Pages. The same build works at the site root or under a subdirectory without changing the configuration.

### Photos Directory Structure

```
./photos
├── meta.yml          # Folder metadata
└── travel            # Photo folder matching the name in meta.yml
    ├── IMG_0001.jpg  # Photo file, filename can be customized
    └── IMG_0010.jpg
```

### Example of meta.yml

```yaml
version: 1.0                 # Config file version, default 1.0
album:
  - name: travel             # Folder name (cannot be `default`)
    friendly_name: Travel    # Folder display name
    preview: IMG_0001.jpg    # Preview image (must be an existing filename)
  - name: secret
    friendly_name: Secret Folder
    password: 2008           # Folder password (optional)
    hint: The year I was born  # Folder password hint (optional)
    preview: IMG_1010.jpg
```

## Changelog

- Forked by [JiJi](https://github.com/mmdjiji), 2024.11
- Created by [Miyuki](https://github.com/acane77), 2020.1, Licensed under MIT license
