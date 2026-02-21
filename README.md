# ISS Thesis Template - Installation & Setup Guide

A Typst template for Bachelor's, Master's theses, and seminar papers at the University of Paderborn.

On a Windows Machine you might need to switch Fonts to "Times New Roman" you can do that in the main.typst file.

## Table of Contents

- [Typst Installation](#typst-installation)
- [Editor Setup](#editor-setup)
  - [Visual Studio Code](#visual-studio-code)
  - [LazyVim](#lazyvim)
- [Project Setup](#project-setup)
  - [SSH Key Setup (Windows)](#ssh-key-setup-windows)
  - [Clone Template](#clone-template)
  - [Replace Origin & Keep Template Updates](#replace-origin--keep-template-updates)
- [Usage](#usage)
- [Issues & Support](#issues--support)

---

## Typst Installation

### Official Installation

Download and install Typst from the official release page:

https://github.com/typst/typst/releases

### Package Manager Installation

**Windows (Winget):**
```bash
winget install --id Typst.Typst
```

**macOS (Homebrew):**
```bash
brew install typst
```

**Linux (Arch):**
```bash
pacman -S typst
```

**Linux (Fedora/RHEL):**
```bash
sudo dnf copr enable claaj/typst
sudo dnf install typst
```

**Linux (Ubuntu/Debian):**
```bash
snap install typst --classic
```

### Verify Installation

```bash
typst --version
```

### Essential Documentation

- Official Documentation: https://typst.app/docs
- Tutorial: https://typst.app/docs/tutorial/
- Reference: https://typst.app/docs/reference/
- Packages: https://typst.app/universe

---

## Editor Setup

### Visual Studio Code

#### 1. Install Typst LSP Extension

Open VS Code and install the extension:

```
ID: myriad-dreamin.tinymist
```


#### 2. Configure Extension (Optional)

Open Settings (Ctrl+,) and search for "Typst LSP" to configure:
- PDF export on save
- Preview settings
- Compiler path

#### 3. Usage

- Open any `.typ` file
- Use `Ctrl+Shift+P` and type "Typst" to see available commands
- Preview: `Ctrl+K V` (split view) or click "Preview" button

Always preview main.typst

---

### LazyVim

:LazyExtras

Search for typst.

<leader>cp activates preview for a file.

Always preview main.typst

## Project Setup

### SSH Key Setup (Windows)

#### 1. Generate SSH Key

Open PowerShell or Git Bash:

```bash
ssh-keygen -t ed25519 -C "your.email@uni-paderborn.de"
```

Press Enter to accept default location. Set a passphrase (optional but recommended).

#### 2. Copy Public Key

```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the entire output.

#### 3. Add to GitLab

1. Go to: https://git.uni-paderborn.de/-/profile/keys
2. Log in with your university credentials
3. Paste your public key
4. Add a title (e.g., "My Laptop")
5. Click "Add key"

#### 4. Test Connection

```bash
ssh -T git@git.uni-paderborn.de
```

Expected output: "Welcome to GitLab, @yourusername!"

**Detailed guide:** https://docs.gitlab.com/ee/user/ssh.html

---

### Clone Template

```bash
git clone git@git.uni-paderborn.de:marcog/template-iss-ba-ma-studienarbeit.git
cd template-iss-ba-ma-studienarbeit
```

---

### Replace Origin & Keep Template Updates

This setup allows you to:
1. Push your thesis to your own repository
2. Pull template updates from the original repository
3. Merge updates into your project when needed

#### Step 1: Create Your Own Repository

1. Go to https://git.uni-paderborn.de/projects/new
2. Create a new project (e.g., "my-bachelor-thesis")
3. Do NOT initialize with README
4. Copy the SSH URL (e.g., `git@git.uni-paderborn.de:yourname/my-bachelor-thesis.git`)

#### Step 2: Rename Original Remote to 'template'

```bash
git remote rename origin template
```

#### Step 3: Add Your Repository as 'origin'

```bash
git remote add origin git@git.uni-paderborn.de:yourname/my-bachelor-thesis.git
```

#### Step 4: Push to Your Repository

```bash
git push -u origin main
```

If your default branch is called `master`:
```bash
git push -u origin master
```

#### Step 5: Verify Remote Configuration

```bash
git remote -v
```

Expected output:
```
origin      git@git.uni-paderborn.de:yourname/my-bachelor-thesis.git (fetch)
origin      git@git.uni-paderborn.de:yourname/my-bachelor-thesis.git (push)
template    git@git.uni-paderborn.de:marcog/template-iss-ba-ma-studienarbeit.git (fetch)
template    git@git.uni-paderborn.de:marcog/template-iss-ba-ma-studienarbeit.git (push)
```

#### Daily Workflow

**Work on your thesis:**
```bash
git add .
git commit -m "Add chapter 2"
git push origin main
```

**Pull template updates (when available):**
```bash
git fetch template
git merge template/main
```

**Resolve conflicts (if any):**
```bash
# Edit conflicting files
git add .
git commit -m "Merge template updates"
git push origin main
```

#### Best Practices

1. Commit your changes before pulling template updates
2. Always check what changed: `git log template/main`
3. Test your document after merging updates: `typst compile main.typ`
4. If merge conflicts occur, prioritize your content over template structure changes

---

## Usage

### Compile Document

```bash
typst compile main.typ
```

### Watch Mode (Auto-compile on save)

```bash
typst watch main.typ
```

### Project Structure

```
.
├── lib/                  # Template components
│   ├── abbreviations.typ
│   ├── certification.typ
│   ├── cover.typ
│   ├── figures.typ
│   ├── tables.typ
│   └── toc.typ
├── media/                # Images and logos
├── main.typ              # Main document
├── references.bib        # Bibliography
└── README.md
```

### Customize

Edit `main.typ` to customize:
- Title, subtitle, author
- Supervisor names
- Submission date
- Degree type

---

## Issues & Support

### Before Reporting

**Please open an issue on GitLab first:**

https://git.uni-paderborn.de/marcog/template-iss-ba-ma-studienarbeit/-/issues

This allows me to:
1. Check if the issue is already documented
2. Provide a solution from existing documentation
3. Update the documentation if needed

### Creating a Good Issue

Include:
1. Typst version: `typst --version`
2. Operating system
3. Error message (full output)
4. What you tried
5. Minimal example that reproduces the problem(Not always needed)

### Direct Contact

For questions not covered by documentation:

**Email:** marcog@mail.uni-paderborn.de

**Please mention:**
- Issue number (if you created one)
- Brief description of your problem

---

## License

This template is provided for use by students at the University of Paderborn.

---

## Contributing

Pull requests for improvements are welcome. Please open an issue first to discuss major changes.
