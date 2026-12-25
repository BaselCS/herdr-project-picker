<div align="center">

# Herdr Project Picker — باحث مشاريع هيردر

[![Bash](https://img.shields.io/badge/Bash-4EAA25.svg?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Herdr](https://img.shields.io/badge/Herdr-Popup%20Plugin-blue?style=for-the-badge)](https://herdr.dev)
[![fzf](https://img.shields.io/badge/fzf-Telescope%20Style-FF0055?style=for-the-badge)](https://github.com/junegunn/fzf)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

**اختر مشروعك بضغطة زر — نافذة بحث ضبابية شبيهة بـ Telescope للبحث عن مشاريعك، نسخ مسارها، ولصقه مباشرة في موضع المؤشر داخل Herdr**  
*Pick your project in a keystroke — a Telescope-inspired fuzzy project finder that copies the path and inserts it directly at your cursor inside Herdr.*

<br/>

### لقطات الشاشة / Screenshots

<table>
 <tr>
 <td align="center"><b>البحث في المشاريع<br/>Projects Mode</b></td>
 <td align="center"><b>البحث في الملفات (Tab)<br/>Files Mode (Tab)</b></td>
 <td align="center"><b>واجهة الإعدادات (Ctrl+S)<br/>Settings UI (Ctrl+S)</b></td>
 </tr>
 <tr>
 <td align="center"><a href="assets/projects.jpg"><img src="assets/projects.jpg" width="260" alt="Projects Mode"/></a></td>
 <td align="center"><a href="assets/files.jpg"><img src="assets/files.jpg" width="260" alt="Files Mode"/></a></td>
 <td align="center"><a href="assets/settings.jpg"><img src="assets/settings.jpg" width="260" alt="Settings UI"/></a></td>
 </tr>
</table>

</div>

---

## Arabic / العربية

### باحث المشاريع في هيردر — Herdr Project Picker
إضافةٌ خفيفة لمدير الطرفيات [Herdr](https://herdr.dev/) استُلهمت من [telescope](https://github.com/nvim-telescope/telescope.nvim) وكُتِبت بـ `Bash` و`fzf`. تستدعيها من أي لوح أو محادثةٍ مع أي وكيل سطري بالاختصار (`prefix + space`)، فتفتح لك نافذةً للبحث السريع في المشاريع والملفات ومعاينة تفاصيلها، ثم تنسخ مسار ما اخترتَ إلى الحافظة وتلصقه في موضع المؤشر.

### نهج التصميم
صُمّمت هذه الإضافة لتجمع بين العملية، وسرعة الاستجابة، وسعة التخصِيص:
- **ترتيبٌ للأولويات:** تعرض أولًا مسارات الألواح المفتوحة في `Herdr`، ثم أكثر المشاريع استعمالًا مما يرصده `zoxide`، فمستودعات `git` والمجلدات المثبّتة.
- **إدراجٌ مباشر عند المؤشر:** تلصق المسار في موضع المؤشر بالأمر `herdr pane send-text` وتحفظه في الحافظة، ويمكنك من الإعدادات تفعيل الانتقال التلقائي إلى المجلدات أو فتح الملفات بأداة `open` أو `xdg-open`.
- **إعداداتٌ مرنة في ملف مستقل:** تتيح لك ضبط مجلدات البحث، وعمقه، والمجلدات المستثناة، وهيئة المعاينة بيسرٍ من ملف `project-picker.conf`.

### أبرز المزايا
- **نافذة بحث على غرار Telescope:** واجهة `fzf` بالتخطيط المعكوس (`reverse`)، تجاورها نافذة معاينةٍ تعرض الفرع الحالي، وآخر 5 تعديلات في Git، وشجرة الملفات، ومقتطفًا من `README.md` أو `AGENTS.md`.
- **نسخٌ ولصقٌ في آنٍ واحد:** تنسخ مسار المشروع إلى الحافظة (`wl-copy` أو `xclip` أو `xsel` أو `pbcopy`) وتدرجه مباشرةً في اللوح النشط، كمحادثة الوكيل.
- **تقديم المشاريع الحديثة:** تتكامل تلقائيًا مع [zoxide](https://github.com/ajeetdsouza/zoxide) لتضع في صدارة القائمة المشاريع التي عملتَ عليها حديثًا.
- **مشاريع بلا Git:** تتيح لك تعيين مجلداتٍ رئيسة (`DIRECT_PROJECT_DIRS`) ومشاريع مثبّتة (`PINNED_PROJECTS`) لتظهر في القائمة وإن لم تكن مستودعات Git.
- **تخصيصٌ شامل:** تحكّمٌ كامل في مواضع البحث، وعمق الفحص، والمجلدات المستثناة، وإظهار المعاينة أو إخفائها.

### المتطلبات
- **أساسية:** `herdr`، و`fzf`، و`jq`، و`git`.
- **اختيارية (لتجربة أفضل):** `fd` لتسريع البحث، و`zoxide` لترتيب المشاريع الحديثة، و`eza` و`bat` لتلوين المعاينة، وأداةٌ للحافظة (`wl-copy` على Wayland، أو `xclip`/`xsel` على X11، أو `pbcopy` على macOS).

### التثبيت والتهيئة السريعة
1. استنسخ المستودع وشغّل ملف التثبيت:
```bash
git clone https://github.com/BaselCS/herdr-project-picker.git
cd herdr-project-picker
./install.sh
```
*(يمكنك تمرير `--link` لإنشاء رابط رمزي `symlink` بدل نسخ الملف، إن كنت تعمل على تطويره.)*

2. يتولّى `install.sh` تلقائيًا:
- تثبيت الأمر في `~/.local/bin/herdr-project-picker`.
- إنشاء ملف الإعدادات `~/.config/herdr/project-picker.conf`.
- إضافة الاختصار الآتي إلى `~/.config/herdr/config.toml` وإعادة تحميل إعدادات `herdr`:

```toml
[[keys.command]]
key = "prefix+space"
type = "popup"
command = "~/.local/bin/herdr-project-picker"
width = "85%"
height = "80%"
```

### الإعدادات والتخصيص (`~/.config/herdr/project-picker.conf`)
عدّل الملف `~/.config/herdr/project-picker.conf` لتعيين مواضع مشاريعك:

```bash
# المجلدات التي يبدأ منها البحث عن مستودعات Git ونتائج zoxide
SEARCH_DIRS=(
  "$HOME/Work"
  "$HOME/Projects"
  "$HOME/.config"
)

# مجلداتٌ تُعَدّ مجلداتها الفرعية المباشرة مشاريعَ وإن خلت من .git
DIRECT_PROJECT_DIRS=(
  "$HOME/Work/web"
  "$HOME/Work/python"
)

# مسارات ثابتة تظهر دائمًا في القائمة
PINNED_PROJECTS=(
  "$HOME/.config/herdr"
  "$HOME/.config/nvim"
)

MAX_DEPTH=4
USE_ZOXIDE=true
SHOW_PREVIEW=true
COPY_TO_CLIPBOARD=true
PASTE_TO_PANE=true
DIRECT_JUMP=false
```

### طريقة الاستعمال
- اضغط `prefix + space` داخل `Herdr` لفتح نافذة البحث.
- اكتب جزءًا من اسم المشروع أو مساره للبحث التقريبي.
- اضغط `Tab` للتنقل الفوري بين البحث في **المشاريع والمجلدات (`Projects`)** والبحث في **الملفات (`Files`)**.
- اضغط `Ctrl+S` لفتح **واجهة الإعدادات السريعة**؛ لإضافة مجلدات البحث أو حذفها، وتغيير عمقه، وتفعيل المعاينة أو الحافظة أو الانتقال المباشر أو تعطيلها.
- تنقّل بالأسهم أو بـ `Ctrl+J` و`Ctrl+K`، ومرّر المعاينة بـ `Ctrl+D` و`Ctrl+U`.
- اضغط `Enter` لنسخ المسار إلى الحافظة ولصقه مباشرةً في موضع المؤشر، أو `Esc` للإلغاء.
- ويمكنك تشغيله من الطرفية بالخيار `--settings` لفتح الإعدادات، أو `--print-only` لطباعة المسار المختار فحسب.

### المساهمة
نرحّب بالمساهمات والمقترحات في كل وقت؛ يمكنك فتح [Issue](https://github.com/BaselCS/herdr-project-picker/issues) أو تقديم [Pull Request](https://github.com/BaselCS/herdr-project-picker/pulls).

### الترخيص
يخضع هذا المشروع لرخصة [MIT License](LICENSE).

---

## English

### Herdr Project Picker
A lightweight plugin for the [Herdr](https://herdr.dev/) terminal workspace manager, inspired by [telescope](https://github.com/nvim-telescope/telescope.nvim) and written in `Bash` and `fzf`. Invoke it from any pane or CLI agent session with `prefix + space` to open a fast popup for searching projects and files, previewing their details, copying the selected path to the clipboard, and inserting it right at your cursor.

### Design Approach
Built to combine practicality, instant responsiveness, and deep customizability:
- **Smart Priority Ordering:** Displays currently open `Herdr` pane paths first, followed by frequently used projects tracked by `zoxide`, Git repositories, and pinned directories.
- **Direct Cursor Insertion:** Pastes the path at your cursor position via `herdr pane send-text` while saving it to the clipboard. You can also enable Direct Jump in settings to automatically `cd` into directories or open files with `open` / `xdg-open`.
- **Flexible Standalone Config:** Easily tune search roots, scan depth, excluded directories, and preview layout in `project-picker.conf`.

### Core Features
- **Telescope-Style Search Window:** Reverse `fzf` layout paired with a side preview showing the current Git branch, last 5 commits, directory tree, and a `README.md` or `AGENTS.md` snippet.
- **Copy & Paste Together:** Copies the selected path to your clipboard (`wl-copy`, `xclip`, `xsel`, or `pbcopy`) and inserts it directly into the active pane, such as an AI agent chat.
- **Recent Projects First:** Automatically integrates with [zoxide](https://github.com/ajeetdsouza/zoxide) to surface your recently visited projects at the top.
- **Non-Git Projects:** Configure `DIRECT_PROJECT_DIRS` and `PINNED_PROJECTS` so folders without `.git` still appear in the picker.
- **Full Customization:** Complete control over search roots, scan depth, excluded paths, and toggling the preview window.

### Requirements
- **Core:** `herdr`, `fzf`, `jq`, and `git`.
- **Optional (for a better experience):** `fd` for faster scanning, `zoxide` for recent project ranking, `eza` and `bat` for colored previews, and a clipboard tool (`wl-copy` on Wayland, `xclip`/`xsel` on X11, or `pbcopy` on macOS).

### Installation & Quick Setup
1. Clone the repository and run the installer:
```bash
git clone https://github.com/BaselCS/herdr-project-picker.git
cd herdr-project-picker
./install.sh
```
*(Pass `--link` to create a `symlink` instead of copying the file if you are developing on it.)*

2. `install.sh` automatically handles:
- Installing the command to `~/.local/bin/herdr-project-picker`.
- Creating the configuration file `~/.config/herdr/project-picker.conf`.
- Adding the following shortcut to `~/.config/herdr/config.toml` and reloading `herdr`:

```toml
[[keys.command]]
key = "prefix+space"
type = "popup"
command = "~/.local/bin/herdr-project-picker"
width = "85%"
height = "80%"
```

### Configuration (`~/.config/herdr/project-picker.conf`)
Edit `~/.config/herdr/project-picker.conf` to configure your project locations:

```bash
# Root directories to search for Git repositories and zoxide results
SEARCH_DIRS=(
  "$HOME/Work"
  "$HOME/Projects"
  "$HOME/.config"
)

# Parent directories whose immediate subdirectories are treated as projects even without .git
DIRECT_PROJECT_DIRS=(
  "$HOME/Work/web"
  "$HOME/Work/python"
)

# Pinned paths always shown in the list
PINNED_PROJECTS=(
  "$HOME/.config/herdr"
  "$HOME/.config/nvim"
)

MAX_DEPTH=4
USE_ZOXIDE=true
SHOW_PREVIEW=true
COPY_TO_CLIPBOARD=true
PASTE_TO_PANE=true
DIRECT_JUMP=false
```

### Usage
- Press `prefix + space` inside `Herdr` to open the search popup.
- Type part of a project name or path to fuzzy-search.
- Press `Tab` to switch instantly between **Projects / Directories (`Projects`)** and **Files (`Files`)** mode.
- Press `Ctrl+S` to open the **Quick Settings UI** to add or remove search roots, change scan depth, and toggle preview, clipboard, or direct jump.
- Navigate with arrow keys or `Ctrl+J` / `Ctrl+K`, and scroll the preview with `Ctrl+D` / `Ctrl+U`.
- Press `Enter` to copy the path to your clipboard and paste it directly at your cursor, or `Esc` to cancel.
- You can also run it from the terminal with `--settings` to open settings, or `--print-only` to just print the selected path.

### Contributing
Contributions and suggestions are always welcome. Feel free to open an [Issue](https://github.com/BaselCS/herdr-project-picker/issues) or submit a [Pull Request](https://github.com/BaselCS/herdr-project-picker/pulls).

### License
This project is licensed under the [MIT License](LICENSE).
