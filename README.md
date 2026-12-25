<div align="center">

# Herdr Project Picker — باحث مشاريع هيردر

[![Bash](https://img.shields.io/badge/Bash-4EAA25.svg?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Herdr](https://img.shields.io/badge/Herdr-Popup%20Plugin-blue?style=for-the-badge)](https://herdr.dev)
[![fzf](https://img.shields.io/badge/fzf-Telescope%20Style-FF0055?style=for-the-badge)](https://github.com/junegunn/fzf)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

**اختر مشروعك بضغطة زر — نافذة بحث ضبابية شبيهة بـ Telescope للبحث عن مشاريعك، نسخ مسارها، ولصقه مباشرة في موضع المؤشر داخل Herdr**  
*Pick your project in a keystroke — a Telescope-inspired fuzzy project finder that copies the path and inserts it directly at your cursor inside Herdr.*

<br/>

<a href="assets/screenshot.jpg"><img src="assets/screenshot.jpg" width="820" alt="Herdr Project Picker Popup"/></a>

</div>

---

## Arabic / العربية

### إضافة باحث مشاريع هيردر — Herdr Project Picker
إضافة خفيفة وسريعة لمدير الألواح الطرفية [Herdr](https://herdr.dev) مبنية باستخدام `Bash` و`fzf`؛ تتيح لك فتح نافذة منبثقة (`popup`) من أي لوح أو محادثة وكيل ذكاء اصطناعي (مثل `agy` أو `claude` أو الطرفية) عبر اختصار لوحة المفاتيح (`prefix + space`)، للبحث السريع في جميع مشاريعك، ومعاينة تفاصيلها، ثم نسخ مسار المشروع المختار إلى الحافظة ولصقه فوراً في موضع المؤشر.

### ملاحظة حول التصميم
تم تصميم الإضافة لتكون عملية، فورية، وقابلة للتخصيص بالكامل:
* **التركيز على المشاريع لا الملفات:** تجمع الإضافة مجلدات المشاريع ومستودعات Git بدلاً من إغراقك بآلاف الملفات الفردية.
* **ترتيب ذكي حسب الأولوية:** تعرض أولاً مسارات الألواح المفتوحة حالياً في `Herdr`، تليها المشاريع الأكثر استخداماً عبر `zoxide`، ثم مستودعات `git` والمجلدات المثبتة.
* **إدراج مباشر في موضع المؤشر:** باستخدام `herdr pane send-text`، يُلصق المسار حرفياً في اللوح النشط دون تنفيذ أمر تلقائي، مع نسخه أيضاً إلى حافظة النظام.
* **إعدادات مرنة في ملف مستقل:** يمكنك تحديد مجلدات بداية البحث، عمق البحث، الاستثناءات، وشكل المعاينة بسهولة عبر ملف `project-picker.conf`.

### المميزات الأساسية
* **نافذة بحث شبيهة بـ Telescope:** واجهة `fzf` عكسية (`reverse`) مع نافذة معاينة جانبية تعرض الفرع الحالي وآخر 5 تعديلات في Git، وشجرة الملفات، ومقتطفاً من `README.md` أو `AGENTS.md`.
* **نسخ ولصق مزدوج:** ينسخ مسار المشروع إلى الحافظة (`wl-copy` / `xclip` / `xsel` / `pbcopy`) ويدرجه مباشرة في اللوح النشط (مثل محادثة الوكيل).
* **أولوية المشاريع الحديثة:** تكامل تلقائي مع [zoxide](https://github.com/ajeetdsouza/zoxide) لإظهار المشاريع التي عملت عليها مؤخراً في أعلى القائمة.
* **دعم المشاريع بدون Git:** إمكانية تحديد مجلدات أب (`DIRECT_PROJECT_DIRS`) ومشاريع مثبتة (`PINNED_PROJECTS`) لتظهر دائماً حتى لو لم تكن مستودعات Git.
* **إعدادات قابلة للتخصيص:** تحكم كامل بمواضع بداية البحث، عمق الفحص، المجلدات المستثناة، وإظهار أو إخفاء المعاينة.

### المتطلبات
* **أساسية:** `herdr`، `fzf`، `jq`، `git`
* **اختيارية (لتحسين التجربة):** `fd` (بحث أسرع)، `zoxide` (ترتيب المشاريع الحديثة)، `eza` و`bat` (معاينة ملونة)، وأداة حافظة (`wl-copy` على Wayland أو `xclip`/`xsel` على X11 أو `pbcopy` على macOS).

### التثبيت والدمج السريع
1. استنساخ المشروع وتشغيل سكربت التثبيت:
```bash
git clone https://github.com/BaselCS/herdr-project-picker.git
cd herdr-project-picker
./install.sh
```
*(يمكنك تمرير `--link` بدلاً من النسخ العادي لربط السكربت عبر symlink إذا كنت تطور عليه.)*

2. سيقوم `install.sh` تلقائياً بـ:
   * تثبيت الأمر في `~/.local/bin/herdr-project-picker`
   * إنشاء ملف الإعدادات `~/.config/herdr/project-picker.conf`
   * إضافة الاختصار التالي إلى `~/.config/herdr/config.toml` وإعادة تحميل إعدادات `herdr`:
```toml
[[keys.command]]
key = "prefix+space"
type = "popup"
command = "~/.local/bin/herdr-project-picker"
width = "85%"
height = "80%"
```

### الإعدادات والتخصيص (`~/.config/herdr/project-picker.conf`)
عدّل الملف `~/.config/herdr/project-picker.conf` لتحديد أماكن مشاريعك:
```bash
# مجلدات بداية البحث عن مستودعات Git ونتائج zoxide
SEARCH_DIRS=(
  "$HOME/Work"
  "$HOME/Projects"
  "$HOME/.config"
)

# مجلدات تُعامل مجلداتها الفرعية المباشرة كمشاريع حتى بدون .git
DIRECT_PROJECT_DIRS=(
  "$HOME/Work/web"
  "$HOME/Work/python"
)

# مسارات ثابتة تظهر دائماً في القائمة
PINNED_PROJECTS=(
  "$HOME/.config/herdr"
  "$HOME/.config/nvim"
)

MAX_DEPTH=4
USE_ZOXIDE=true
SHOW_PREVIEW=true
COPY_TO_CLIPBOARD=true
PASTE_TO_PANE=true
```

### طريقة الاستخدام
* اضغط `prefix + space` داخل `Herdr` لفتح نافذة البحث.
* اكتب جزءاً من اسم المشروع أو مساره للبحث الضبابي.
* اضغط `Tab` للتبديل الفوري بين البحث في **المشاريع والمجلدات (`Projects`)** والبحث في **الملفات (`Files`)**.
* اضغط `Ctrl+S` لفتح **واجهة الإعدادات البسيطة** (لإضافة/حذف مجلدات بداية البحث، تغيير العمق، وتفعيل/تعطيل المعاينة أو الحافظة).
* تنقّل بالأسهم أو `Ctrl+J` / `Ctrl+K`، ومرّر المعاينة بـ `Ctrl+D` / `Ctrl+U`.
* اضغط `Enter` لنسخ المسار إلى الحافظة ولصقه مباشرة في موضع المؤشر، أو `Esc` للإلغاء.
* يمكنك أيضاً تشغيله من الطرفية مع `--settings` لفتح الإعدادات أو `--print-only` لطباعة المسار المختار فقط.

### المساهمة
المساهمات والاقتراحات مرحب بها دائماً. يمكنك فتح [Issue](https://github.com/BaselCS/herdr-project-picker/issues) أو إرسال [Pull Request](https://github.com/BaselCS/herdr-project-picker/pulls).

### الترخيص
هذا المشروع مرخص تحت رخصة [MIT License](LICENSE).

---

## English

### Herdr Project Picker
A fast, lightweight plugin for the [Herdr](https://herdr.dev) terminal workspace manager built with `Bash` and `fzf`. Press `prefix + space` from any pane or AI agent session (such as `agy`, `claude`, or shell) to open a centered `popup`, fuzzy-search across your projects with live previews, and immediately copy the selected path to the clipboard while inserting it at your cursor position.

### Design Notes
Engineered to be practical, instant, and fully configurable:
- **Project-first, not file-first:** Focuses on project roots and Git repositories instead of cluttering results with thousands of individual files.
- **Smart priority ordering:** Lists currently open `Herdr` pane directories first, followed by recent/frequent projects from `zoxide`, Git repositories, and pinned folders.
- **Cursor-aware insertion:** Uses `herdr pane send-text` to paste the literal path into the active pane without pressing Enter, while also copying it to the system clipboard.
- **Clean external configuration:** Customize search roots, scan depth, exclusions, and preview behavior via `project-picker.conf`.

### Core Features
- **Telescope-Style Popup UI:** Reverse `fzf` layout with a side preview pane displaying the current Git branch, last 5 commits, directory tree (`eza`), and `README.md` / `AGENTS.md` snippet.
- **Dual Copy & Paste:** Copies the chosen path to the clipboard (`wl-copy`, `xclip`, `xsel`, or `pbcopy`) and inserts it into the active Herdr pane.
- **Recent Project Prioritization:** Integrates with [zoxide](https://github.com/ajeetdsouza/zoxide) so your most active projects appear at the top.
- **Non-Git Project Support:** Configure `DIRECT_PROJECT_DIRS` and `PINNED_PROJECTS` for folders that do not have `.git` initialized.
- **Flexible Configuration:** Toggle preview, clipboard copy, pane paste, search depth, and excluded paths.

### Requirements
- **Core:** `herdr`, `fzf`, `jq`, `git`
- **Optional (recommended):** `fd`, `zoxide`, `eza`, `bat`, and a clipboard utility (`wl-copy` on Wayland, `xclip`/`xsel` on X11, or `pbcopy` on macOS).

### Installation & Integration
1. Clone the repository and run the installer:
```bash
git clone https://github.com/BaselCS/herdr-project-picker.git
cd herdr-project-picker
./install.sh
```
*(Pass `--link` to symlink instead of copying if you want to edit the script directly from the repo.)*

2. `install.sh` automatically:
   - Installs the executable to `~/.local/bin/herdr-project-picker`
   - Creates `~/.config/herdr/project-picker.conf`
   - Adds the `prefix+space` popup binding to `~/.config/herdr/config.toml` and reloads Herdr:
```toml
[[keys.command]]
key = "prefix+space"
type = "popup"
command = "~/.local/bin/herdr-project-picker"
width = "85%"
height = "80%"
```

### Configuration (`~/.config/herdr/project-picker.conf`)
Edit `~/.config/herdr/project-picker.conf` to set your project search roots and preferences:
```bash
# Root directories to search for Git repositories and zoxide history
SEARCH_DIRS=(
  "$HOME/Work"
  "$HOME/Projects"
  "$HOME/.config"
)

# Parent directories whose immediate subdirectories are treated as projects
DIRECT_PROJECT_DIRS=(
  "$HOME/Work/web"
  "$HOME/Work/python"
)

# Specific directories always included in the list
PINNED_PROJECTS=(
  "$HOME/.config/herdr"
  "$HOME/.config/nvim"
)

MAX_DEPTH=4
USE_ZOXIDE=true
SHOW_PREVIEW=true
COPY_TO_CLIPBOARD=true
PASTE_TO_PANE=true
```

### Usage
- Press `prefix + space` inside `Herdr` to open the project picker popup.
- Type to fuzzy-search by project name or path.
- Press `Tab` to toggle between **Projects / Directories (`Projects`)** and **Files (`Files`)** mode.
- Press `Ctrl+S` to open the **Interactive Settings UI** (add/remove search roots, adjust scan depth, toggle preview or clipboard).
- Navigate with arrow keys or `Ctrl+J` / `Ctrl+K`, and scroll the preview with `Ctrl+D` / `Ctrl+U`.
- Press `Enter` to copy the path and paste it at your cursor in the active pane, or `Esc` to cancel.
- Run `herdr-project-picker --settings` to open settings directly, or `--print-only` to print the selected path to stdout.

### Contributing
Contributions and suggestions are always welcome. Feel free to open an [Issue](https://github.com/BaselCS/herdr-project-picker/issues) or submit a [Pull Request](https://github.com/BaselCS/herdr-project-picker/pulls).

### License
This project is licensed under the [MIT License](LICENSE).
