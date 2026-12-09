# Portfolio site

Static one-page portfolio for Hussein Aldegeily. Plain HTML and CSS, no framework, hosted free on GitHub Pages. Every push to `main` compiles the resume from LaTeX and publishes the site.

- Live site: **https://hussein1055.github.io**
- Repo: https://github.com/Hussein1055/hussein1055.github.io

## What's in here

| Path | What it is |
|---|---|
| `index.html` | The whole site: hero, experience, projects, skills, education, contact |
| `css/style.css` | All styling. Colors and type sizes are variables at the top |
| `fonts/` | Archivo (variable font, self-hosted, OFL license) |
| `img/` | Project images, favicon, link-preview image (`og-image.png`) |
| `archcheck/` | Built copy of ArchCheck so visitors can use it at `/archcheck/` |
| `resume/resume.tex` | Public copy of the resume master, phone number and `%%` notes removed |
| `sync_resume.ps1` | Refreshes `resume/resume.tex` from `Job_Finding\00_Master\Resume_Master_1page.tex` |
| `.github/workflows/deploy.yml` | Compiles the resume to `Hussein_Aldegeily_Resume.pdf` and deploys the site |
| `404.html` | Page shown for broken links |

## Link your Desktop folder to the repo (one time)

The site was uploaded to GitHub from a copy, so `Desktop\Profolio_Wesbite` isn't a git folder yet. In PowerShell:

```powershell
cd $HOME\Desktop\Profolio_Wesbite
git init -b main
git remote add origin https://github.com/Hussein1055/hussein1055.github.io.git
git fetch origin
git reset origin/main
git checkout -- .github/workflows/deploy.yml
Remove-Item -Recurse setup, .github\workflows\.gitkeep
git status
```

`git status` should then say the working tree is clean. (GitHub Desktop works too: File > Clone repository, into a new folder.)

## Updating

- **Resume changed?** Run `powershell -ExecutionPolicy Bypass -File .\sync_resume.ps1`, then commit and push. The build refuses to publish if a phone number shows up in the public copy.
- **Text changes:** edit `index.html`, commit, push. The site updates about 2 minutes later (watch the Actions tab).
- **New images:** export as `.webp` or `.jpg`, 1600 px wide max, into `img/`. Phone photos carry GPS location; converting them with squoosh.app or `cwebp` drops it.
- **ArchCheck updates:** in `Inventory\Projects\System_Checker_Project`, change the favicon link in `index.html` to `./favicon.svg`, run `npm run build -- --base=./`, and copy `dist\*` over `archcheck\`.
- **Renaming your GitHub account later:** rename the repo to match, then find and replace `hussein1055.github.io` in `index.html` (4 places) and `github.com/Hussein1055` in `index.html` and the resume master.

## Still to fill in

- **VFD card:** ratings (input voltage, output power), switching devices, controller, and a photo of the build. It's marked `TODO(Hussein)` in `index.html`.
- **AI RoboTaxi:** on-course results (obstacle-stop trials, autonomous runs) and a photo or short clip of the car when it's built.
- **Optional:** custom domain. The GitHub Student Developer Pack covers one year free; after that it renews at normal price. Add it under Settings > Pages > Custom domain.

## What stays off the site

- SpaceX, Magna and Blue Origin: nothing beyond resume-level descriptions. No photos of hardware or sites, no drawings or schematics, no internal tool screenshots, no numbers that aren't already on the resume.
- Course projects: write-ups, photos and demos are fine. Check each course's policy before posting full lab source code.
- Phone number and street address.
