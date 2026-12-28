;; TIPS
;; * 大小写
;;     upcase region: C-x C-u
;;     downcase region: C-x C-l
;;     upcase word: M-u
;;     downcase word: M-l
;;     capitalize word: M-c 将光标下单词首字母大写，其他字母小写
;; word wrap on/off: M-x visual-line-mode
;; * C-q 后可以输入不可见字符，在 emacs 中换行符是 C-j
;; * ctags: `find -type f -name '*.java' | xargs ~/AppData/Local/nvim-data/ctags/ctags -e`
;; * etags: `find src/ -type f -name '*.java' | etags -`
;;      `find ./src/ d:/Java/jdk-1.8/src/ -type f -name '*.java' | etags -`
;;      jdk-1.8 下面有 src.zip，即 jdk 源码：`unzip src.zip -d src` 解压即可
;; * isearch related:
;;      M-e: isearch-edit-string: 很有用，可以修改 isearch 的 string

;; windows移动文件夹显示：
;;      操作无法完成，因为其中的文件夹已在另一程序中打开； 如何解决排查
;;      C-S-Esc(任务管理器) => 性能 -> 资源管理器 => cpu选项 -> 关联的句柄: 这里输入文件[夹]名，进行搜索；

;; revert-buffer
;; eval-buffer

(require 'package)
(setq package-archives '(("gnu" . "https://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
                         ("melpa" .  "https://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/")))

;; 关闭菜单、工具栏、滑动栏；开启列模式
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(column-number-mode 1)
;; (visual-line-mode 1)
(setq inhibit-startup-message t)

;; 设置默认行为为截断行
(setq-default truncate-lines t)

(setq make-backup-files nil)    ;; 禁用文件备份
(setq auto-save-default t)    ;; 自动保存
(electric-pair-mode 1) ;; 1-开启；0-关闭； 自动括号匹配

;;; ido
(ido-mode 1)
(ido-everywhere 1)

;; 剪贴板优化
(delete-selection-mode 1) ;; 让粘贴的内容直接覆盖被选中的内容
(setq x-select-enable-clipboard t) ;; 启用 emacs 与 系统剪贴板交互
(setq save-interprogram-paste-before-kill t) ;; 剪切(kill)前先将系统剪贴板的内容保存下来
(setq mouse-drag-copy-region nil) ;; 鼠标拖动选择的内容自动复制

;; 设置字体
(set-face-attribute 'default nil :font "Iosevka Term 18")
;;(set-face-attribute 'default nil :font "Fira Code 14")
;;(set-face-attribute 'default nil :font "Monaco 14")
;;(set-face-attribute 'default nil :font "Source Code Pro 14")
;;(set-face-attribute 'default nil :font "Comic Sans MS 17")
(set-fontset-font t 'han (font-spec :family "SimHei"))
;;(set-face-attribute 'default nil :font "Iosevka Term" :height 160) ;; 设置字体和大小
(set-buffer-file-coding-system 'utf-8) ;; 编码集设置
(setq-default indent-tabs-mode nil) ; 使用空格缩进  这个如果不设置，把代码从 emacs 复制出去的时候，格式就会乱
(setq-default tab-width 4)        ; 设置缩进宽度为4个空格

(when (executable-find "fd")
  (setq ag/command "fd --type f --search-path ./")
  (setq counsel-rg-base-command "rg --vimgrep --no-heading --smart-case '%s' %s")
  (setq ripgrep-arguments '("--smart-case" "--no-heading" "--line-number")))

(require 'use-package)
(setq use-package-always-ensure t)

;;(use-package solarized-theme
;;  :ensure t
;;  :config
;;;;  (load-theme 'solarized-light-high-contrast t)
;;  (load-theme 'solarized-dark-high-contrast t)
;;  )
;;(load-theme 'gruvbox-dark-hard t)

;; 基础功能增强
(use-package vertico
  :ensure t
  :init (vertico-mode))

;; orderless：增强匹配方式
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil))

;; marginalia：在 minibuffer 中显示额外信息
(use-package marginalia
  :init (marginalia-mode))

;; =============== 动作系统 ========================
(use-package embark    :ensure t
  :bind (("C-." . embark-act)      ; 当前候选执行动作
         ("C-;" . embark-dwim)))

(use-package embark-consult
  :after (embark consult)
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

;; =============== 统一搜索 ========================
;; consult 主插件
(use-package consult
  :ensure t
  :init
  (setq consult-find-command nil)
  (setq consult-find-args "find . -type f
                           -not -path \"*/.git/*\"
                           -not -path \"*/node_modules/*\"
                           -not -path \"*/.idea/*\"
                           -not -path \"*/target/*\"
                           ")
  :bind (
         ;;("C-s" . consult-line)            ; 搜索当前 buffer 中的行
         ("C-M-l" . consult-imenu)         ; 跳转到当前 buffer 的 symbol
         ;;("M-y" . consult-yank-pop)        ; 选择性粘贴 kill-ring
         ("C-x b" . consult-buffer)        ; 更好的 buffer 切换
         ("M-j" . consult-buffer)        ; 更好的 buffer 切换
         ("C-c h" . consult-history)       ; minibuffer 历史
         ;;         ("C-x f" . consult-fd)       ; fd
         ("C-x f" . project-find-file)       ; fd
         ("C-c g" . consult-ripgrep)       ; rg
         ("C-c k" . consult-kmacro)        ; keyboard macro
         ("C-c m" . consult-mode-command)) ; 列出当前 mode 的命令
  :hook (completion-list-mode . consult-preview-at-point-mode)
  ;;:custom
  ;;(consult-preview-key "M-.") ; 仅在按下 M-. 时预览
  ;;(consult-async-min-input 1)
  )

;; emacs 原生如何多光标
;; 将光标放在起始位置。
;; 按下 C-x SPC（即 M-x rectangle-mark-mode）。
;; 移动光标选择一个矩形区域。
;; 按 C-x r t 输入文本，可以批量插入。

;; 多光标
(use-package multiple-cursors
  :ensure t
  :bind (
         ("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c n" . mc/unmark-next-like-this)
         ("C-c p" . mc/unmark-previous-like-this)
         ("C-c C-'" . mc/mark-all-like-this)
         ("C-M->" . mc/skip-to-next-like-this)
         ("C-M-<" . mc/skip-to-previous-like-this)
         ))

;; whichkey
(use-package which-key
  :ensure t
  :config
  (which-key-mode 1))

;;(use-package counsel
;;  :ensure t
;;  :bind (("M-x" . counsel-M-x)          ; 增强版 M-x
;;         ("C-x C-f" . counsel-find-file) ; 文件查找
;;;;         ("C-x b" . counsel-switch-buffer) ; 缓冲区切换
;;         ("C-x C-r" . counsel-recentf)  ; 最近文件
;;         ("C-c f" . counsel-git)       ; Git 文件
;;;;         ("C-c g" . counsel-git-grep)  ; Git 项目内搜索
;;         ("C-c s" . counsel-ag)        ; ag 搜索
;;;;         ("C-c r" . counsel-rg)
;;         ))      ; ripgrep 搜索



;;(use-package swiper
;;  :ensure t
;;  :bind (("C-s" . swiper)              ; 增强版 isearch
;;         ("C-r" . swiper-backward)))

;; 内置的窗口间导航工具，默认使用 shift + 方向键 切换窗口
;;(windmove-default-keybindings)

;; 窗口导航工具
(use-package ace-window
  :ensure t
  :bind ("M-o" . ace-window))

;; (use-package expand-region
;;   :ensure t
;;   :bind ("C-=" . er/expand-region))

;; emacs自带的 回退：`C-u C-space`
;; winner-mode 实现前进后退的功能（类似 vim 的 Ctrl + o/i）
;; C-c left/right 回退/前进
;; (winner-mode 1)

;; undo-tree
(use-package undo-tree
  :ensure t
  :config
  ;; 启用全局 undo-tree 模式
  (global-undo-tree-mode 1)

  ;; 自定义设置
  (setq undo-tree-auto-save-history nil) ; 不自动保存历史
  (setq undo-tree-history-directory-path "~/.emacs.d/undo") ; 历史保存路径
  (setq undo-tree-visualizer-timestamps t) ; 显示时间戳
  (setq undo-tree-visualizer-show-diff t) ; 显示 diff
  (setq undo-tree-visualizer-timestamps t) ; 显示时间戳o
  (setq undo-tree-visualizer-follows-cursor t) ; 光标跟随

  ;; 自定义快捷键（可选）
  (global-set-key (kbd "C-c u") 'undo-tree-visualize) ; 打开撤销树视图
  (global-set-key (kbd "C-/") 'undo-tree-undo) ; 撤销
  (global-set-key (kbd "C-?") 'undo-tree-undo) ; 撤销
  (global-set-key (kbd "M-/") 'undo-tree-redo) ; 重做
  (global-set-key (kbd "C-x u") 'undo-tree-undo) ; 撤销
  )

;; --- Magit -------------------------------------------------
;; Tips
;; - 在 commit message 编写界面：
;; C-c C-c 提交更改
;; C-c C-k 放弃提交
;; - 常见开发流程：
;;   gitee新建分支 a => Magit: b -> c 输入 origin/a RET 输入新分支名 a RET
;;                   => 修改代码后提交
;;                   => Magit: S(stash all) -> c -> 写 commit message -> C-c C-c/k(提交/撤销) -> P(push) -> u(origin)
;; - 持久化 magit 的配置，比如 l(log)中的 -n 256 改为 255 后，当前会话持久化：C-x s, 永久保存：C-u C-x s

(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status)         ;; 随时打开仓库面板
  :custom
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1)
  ;; 自动保存被修改的文件，而不是每次问
  (magit-save-repository-buffers 'dontask)
  ;; 提交信息窗口用 utf-8
  (magit-commit-show-diff nil))

;; (setq magit-diff-refine-hunk 'all) ;; 显示 word 差异

;; 然后再加载 magit-delta
(use-package magit-delta
  :ensure t
  :hook (magit-mode . magit-delta-mode))

;; 避免 Windows 上文件名大小写检测慢
(setq magit-refresh-status-buffer nil)

;; 会显示光标所在行的 git blame 信息
(use-package blamer
  :ensure t                ;; 如果 blamer 插件尚未安装，use-package 会自动从 MELPA（或其他你配置的包源）安装它。
  :defer t                 ;; 延迟加载插件，直到第一次使用时才加载。
  ;;:custom
  ;;(blamer-idle-delay 0.3)  ;; 延迟显示（秒）: 默认值：0.5; 光标在某一行停留 0.3 秒后，显示该行的 Git blame 信息。
  ;;(blamer-min-offset 20)   ; 距离光标的最小行数才显示: 默认值：70; 只有当光标距离该行超过 20 行时，才显示 blame 信息。
  ;;:bind ("C-c g b" . blamer-show-commit-info)
  ;;:config
  ;;(global-blamer-mode 1) ; 启用全局模式: 也就是在所有支持 Git 的缓冲区中启用自动显示 blame 信息的功能。
  )

;; reference: https://github.com/rexim/dotfiles
(defun duplicate-line ()
  "Duplicate current line"
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) "" ))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))

;;(global-set-key (kbd "C-,") 'duplicate-line)
(global-set-key (kbd "M-y") 'duplicate-line)

(setq ediff-split-window-function 'split-window-horizontally)

;; 可选：把 .git/info/exclude 也当成全局 ignore
;; (add-to-list 'magit-git-global-arguments "-c" "core.excludesfile=~/.gitignore_global")

;; Tips
;; mark mode 选择模式
;;   M-@ 选择扩大
;;   M-h 标记段落，遇到空行为止；继续按，重复下去；
;;   C-M-h 标记函数
;;   C-x C-v 重新加载文件
;; Dired mode
;;   1) +: 创建新文件夹
;;   2) ^ or C-x C-j or q: 回退到上一级目录
;;   3) Dired 缓冲区中，输入 C-x C-q 或 M-x wdired-change-to-wdired-mode。
;;      此时，文件名部分变为可编辑的文本。你可以使用任何 Emacs 的编辑命令（如搜索替换 M-%、矩形编辑 C-x r t 等）来批量修改文件名。
;;      编辑完成后，按 C-c C-c 保存更改，或按 C-c C-k 取消。

;; 搜索技巧： C-s C-w 搜索当前光标下内容
;;
;; 设置全局编码为 UTF-8
(setq locale-coding-system 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
;; (setq default-process-coding-system '(gbk . gbk))
(setq default-buffer-file-coding-system 'utf-8)

;; 确保子进程使用 UTF-8 编码
(setq-default process-coding-system-alist
              '(
                ("rg" . (utf-8 . gbk))
                ("find" . (utf-8 . gbk))
                ("fd" . (utf-8 . gbk))
                ))

;;(set-selection-coding-system 'utf-8) 
;;(set-clipboard-coding-system 'gbk) ;; alias for set-selection-coding-system
(set-clipboard-coding-system 'utf-16le-dos) ;; solving problem, see https://github.com/doomemacs/doomemacs/issues/6398

;; 抑制 libpng 警告
(setq libpng-warning nil)

;; 配置 markdown-mode
(use-package markdown-mode
  :ensure t
  :commands (markdown-mode gfm-mode)
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'" . markdown-mode)
         ("\\.markdown\\'" . markdown-mode))
  :init
  (setq markdown-command "pandoc")  ; 使用 pandoc 渲染
  :config
  (setq markdown-fontify-code-blocks-natively t)  ; 代码块语法高亮
  (setq markdown-hide-urls t)  ; 隐藏链接 URL
  (setq markdown-asymmetric-header t)  ; 不对称标题
  (setq markdown-margin-auto-align nil))  ; 不自动对齐
(use-package grip-mode
  :ensure t
  :bind (:map markdown-mode-map
         ("C-c C-c g" . grip-mode))
  :config
  (setq grip-preview-use-webkit nil))  ; 不使用 webkit

;; M-!: shell-command
;; <C-u>是否覆盖选中region => M-| => 输入 shell_command
(defun run-script-on-region-or-line (script-path)
  "通用函数：如果选中了内容，处理选中区域；
   否则自动选中当前光标所在的整行，再处理。
   SCRIPT-PATH 是要执行的 Python 脚本路径。"
  (interactive)
  (message "Running formatter script: %s" script-path) ; 显示提示信息
  (if (and transient-mark-mode mark-active)
      ;; 有选中区域，处理选中内容
      (shell-command-on-region
       (region-beginning) (region-end)
       (format "py %s" script-path)
       nil t nil)
    ;; 没有选中区域，自动选中当前行并处理
    (progn
      (beginning-of-line)
      (set-mark (point))
      (end-of-line)
      (shell-command-on-region
       (region-beginning) (region-end)
       (format "py %s" script-path)
       nil t nil)
      (setq mark-active nil)))) ; 清除选中状态

;; ;; XML 格式化快捷键：C-c x
;; (defun run-xml-on-region-or-line ()
;;   (interactive)
;;   (run-script-on-region-or-line "D:/code-repository/ZYY/py/xml_formatter_for_vim.py"))

;; ;; JSON 格式化快捷键：C-c j
;; (defun run-json-on-region-or-line ()
;;   (interactive)
;;   (run-script-on-region-or-line "D:/code-repository/ZYY/py/json_formatter_for_vim.py"))

;; ;; 绑定快捷键
;; (global-set-key (kbd "C-c x") 'run-xml-on-region-or-line)
;; (global-set-key (kbd "C-c j") 'run-json-on-region-or-line)

;; 开启禁用的功能
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
(put 'dired-find-alternate-file 'disabled nil)

;; company
;;
;; ;; 在 init.el 中添加
;; (use-package company
;;   :ensure t
;;   :hook (after-init . global-company-mode)
;;   :custom
;;   (company-minimum-prefix-length 1)      ; 输入1个字符就开始提示
;;   (company-idle-delay 0.2)               ; 延迟0.2秒后显示补全
;;   (company-selection-wrap-around t)      ; 循环选择
;;   (company-tooltip-align-annotations t)  ; 对齐注解
;;   (company-show-numbers t)               ; 显示编号（方便按数字选择）
;;   (company-require-match nil)            ; 不要求强制匹配
;;   :config
;;   ;; 全局启用 company
;;   (global-company-mode 1)

;;   ;; 设置补全后端
;;   (setq company-backends
;;         '((company-capf          ; 使用内置的 completion-at-point
;;            company-keywords      ; 关键字补全
;;            company-files         ; 文件路径补全
;;            company-yasnippet)    ; Yasnippet 补全
;;           (company-abbrev company-dabbrev)))

;;   ;; 增强显示
;;   (use-package company-box
;;     :ensure t
;;     :hook (company-mode . company-box-mode)
;;     :custom
;;     (company-box-icons-alist 'company-box-icons-all-the-icons))

;;   ;; 快速补全快捷键
;;   (define-key company-active-map (kbd "TAB") #'company-complete-selection)
;;   (define-key company-active-map (kbd "<tab>") #'company-complete-selection)
;;   (define-key company-active-map (kbd "<return>") nil)
;;   (define-key company-active-map (kbd "RET") nil)
;;   (define-key company-active-map (kbd "<down>") #'company-select-next)
;;   (define-key company-active-map (kbd "<up>") #'company-select-previous))

;; (setq display-line-numbers-type 'relative) ;; 设置相对行号
;; (global-display-line-numbers-mode t) ;; 开启行号
(global-display-line-numbers-mode -1)
(setq require-final-newline nil)
(setq dired-dwim-target t) ;; 打开并排窗口时，在一个dired中操作时，会智能填另一个buffer的路径
;;(setq-default show-trailing-whitespace t) ;; 高亮尾部空格
(setq kill-whole-line t)          ;; 在行首的时候，按下C-k 会直接删除整行，包含换行符
(setq tab-bar-show 1)           ;; 大于1个tab时才显示tab

(setq dired-listing-switches "-alh")

;; Bind C-c k globally to the 'kill-buffer command
(keymap-set global-map "M-k" 'kill-buffer)
(keymap-set global-map "M-s" 'save-buffer)
(keymap-set global-map "M-0" 'delete-window)
(keymap-set global-map "M-1" 'delete-other-windows)
(keymap-set global-map "M-2" 'split-window-below)
(keymap-set global-map "M-3" 'split-window-right)

;; magit 优化速度
(setq magit-git-executable "D:/Git/Git/bin/git.exe") ;; 不用去path中找
;; git config --global core.preloadindex true ;; 使用多线程读取和对比索引
;; git config --global core.fscache true      ;; 开启文件系统缓存
;; git config --global gc.auto 256            ;; 设置垃圾自动回收阈值，默认6700


(use-package company
  :ensure t
  :init
  (add-hook 'after-init-hook 'global-company-mode)
  :config
  (setq company-minimum-prefix-length 3)         ;; 输入 3 个字段即开始补全
  (setq company-dabbrev-ignore-case t)           ;; 大小写不敏感
  (setq company-dabbrev-downcase nil)            ;; 不自动转小写
  (setq company-transformers                     ;; 补全列表的显示顺序
        '(company-sort-by-backend-importance     ;;来自 lsp 的补全会被认为比 company-dabbrev 更重要，会排在前面
          company-sort-by-occurrence))           ;; 你之前选择过的补全项会优先显示
  (setq company-selection-wrap-around t)         ;; 循环选择
  (setq company-require-match nil)             ;; default:t
  (setq company-idle-delay 0.3)                 ;; default: 0.2
  ;;(setq company-show-numbers 1)
  (define-key company-active-map (kbd "<tab>") #'company-complete-selection)
  ;;(define-key company-active-map (kbd "<return>") #'company-complete-selection)
  ;;(define-key company-active-map (kbd "<return>") nil)
  ;;(define-key company-active-map (kbd "C-p") nil)
  ;;(define-key company-active-map (kbd "C-n") 'company-select-next)
  ;;(define-key company-active-map (kbd "C-p") 'company-select-previous)
  ;;(define-key company-active-map (kbd "M-n") 'company-select-next)
  ;;(define-key company-active-map (kbd "M-p") 'company-select-previous)
  )

;; 禁用 c-electric-colon，使 : 插入为普通字符
(with-eval-after-load 'cc-mode
  (define-key c-mode-base-map (kbd ":") 'self-insert-command)
  )

;; 实现 single directory 的效果
(with-eval-after-load 'dired
  (defun my-dired-up-directory ()
    "返回父目录，并把光标定位到刚离开的目录。"
    (interactive)
    (let ((old-dir (file-name-nondirectory
                    (directory-file-name default-directory))))
      (find-alternate-file "..")
      (dired-goto-file
       (expand-file-name old-dir default-directory))))

  (define-key dired-mode-map (kbd "M-p") 'my-dired-up-directory)

  (defun my-dired-smart-open ()
    "智能打开：目录在当前buffer，文件在新buffer"
    (interactive)
    (let ((file (dired-get-file-for-visit)))
      (if (file-directory-p file)
          (dired-find-alternate-file)  ; 目录：复用当前 buffer
        (dired-find-file))))            ; 文件：新 buffer

  (define-key dired-mode-map (kbd "RET") 'my-dired-smart-open)
  (define-key dired-mode-map (kbd "M-n") 'my-dired-smart-open)
  (define-key dired-mode-map (kbd "a") 'my-dired-smart-open)

  )

;; zyy customize keybindings
(global-set-key (kbd "M-s") 'save-buffer)
(global-set-key (kbd "M-n") 'forward-paragraph)
(global-set-key (kbd "M-p") 'backward-paragraph)
(global-set-key (kbd "M-k") 'ido-kill-buffer)
(global-set-key (kbd "M-]") 'forward-paragraph)
(global-set-key (kbd "M-[") 'backward-paragraph)
;;(global-set-key (kbd "M-a") 'move-beginning-of-line)
;;(global-set-key (kbd "M-e") 'move-end-of-line)
(global-set-key (kbd "M-0") 'delete-window)
(global-set-key (kbd "M-1") 'delete-other-windows)
(global-set-key (kbd "M-2") 'split-window-below)
(global-set-key (kbd "M-3") 'split-window-right)
(global-set-key (kbd "M-a") 'mark-sexp)
(global-set-key (kbd "M-e") 'mark-word)

(add-hook 'compilation-mode-hook
          (lambda () (visual-line-mode 1)))
;;(add-hook 'java-mode-hook
;;          (lambda () (setq show-trailing-whitespace t)))


;; 1. 定义前缀命令和对应的 keymap
(define-prefix-command 'my-mq-map)

;; 2. 将全局 M-q 绑定到该前缀（会自动覆盖默认的 fill-paragraph）
(global-set-key (kbd "M-q") 'my-mq-map)

;; 3. 在 M-q 下绑定具体子命令（示例）
(define-key my-mq-map (kbd "M-e") #'ido-find-file)
(define-key my-mq-map (kbd "M-d") #'project-find-file)
(define-key my-mq-map (kbd "q") #'fill-paragraph) ; 建议把原功能放到 M-q q
(global-set-key (kbd "M-q M-j") 'dired-jump)
(global-set-key (kbd "M-q M-q") 'exchange-point-and-mark)
(global-set-key (kbd "M-q SPC") 'rectangle-mark-mode)
(global-set-key (kbd "M-q 0") 'delete-window)
(global-set-key (kbd "M-q 1") 'delete-other-windows)
(global-set-key (kbd "M-q 2") 'split-window-below)
(global-set-key (kbd "M-q 3") 'split-window-right)
(global-set-key (kbd "M-q s") 'save-some-buffers)
;;(global-set-key (kbd "M-q M-c") 'save-buffers-kill-terminal)
(global-set-key (kbd "M-q M-s") 'project-find-regexp)
(global-set-key (kbd "M-q g") 'magit-status)
(global-set-key (kbd "M-q M-w") 'consult-ripgrep)
;;(global-set-key (kbd "M-q M-=") 'text-scale-adjust)
;;(global-set-key (kbd "M-q M--") 'text-scale-adjust)

(global-set-key (kbd "C-M-j") 'list-buffers)
(global-set-key (kbd "C-M-l") 'goto-line)


;; 安装 treemacs
(use-package treemacs
  :ensure t
  :defer t
  :bind
  (:map global-map
        ;;("M-q `" . treemacs)
        ("M-q `" . treemacs-select-window)
        ;;("M-`" . treemacs-select-window)
        ("M-<f1>" . treemacs-find-file) 
        )
  :config
  (treemacs-follow-mode -1)
  (treemacs-filewatch-mode -1)
  (treemacs-fringe-indicator-mode -1)
  (setq treemacs-width-is-initially-locked nil)
  )

(setq compile-command "sh build.sh")

(add-hook 'eshell-mode-hook (lambda () (company-mode -1)))

(global-set-key (kbd "C-l") (lambda () (interactive) (recenter 0)))
(global-set-key (kbd "C-S-l") (lambda () (interactive) (recenter -1)))

(global-set-key (kbd "M-{") (lambda () (interactive) (move-to-window-line-top-bottom 0)))
(global-set-key (kbd "M-}") (lambda () (interactive) (move-to-window-line-top-bottom -1)))

(unbind-key "C-c C-c" prog-mode-map)
;;(global-set-key (kbd "C-c C-c") (lambda () (interactive) (project-compile)))
(global-set-key
 (kbd "C-c C-c")
 (lambda () (interactive)
   (if (project-current)
       (project-compile)
     (call-interactively #'compile))))

(defun my-dired-open-external (&optional arg)
  "Open marked files, or the file at point, with Windows default application."
  (interactive "P")
  (let ((files (if (mouse-event-p last-nonmenu-event)
                   (save-excursion
                     (mouse-set-point last-nonmenu-event)
                     (dired-get-marked-files nil arg))
                 (dired-get-marked-files nil arg))))
    (dolist (file files)
      (w32-shell-execute
       nil
       (convert-standard-filename file)))))

(with-eval-after-load 'dired
  (define-key dired-mode-map
              (kbd "E")
              #'my-dired-open-external))

(with-eval-after-load 'markdown-mode
  (set-face-attribute 'markdown-code-face nil
                      :family (face-attribute 'default :family))
  (set-face-attribute 'markdown-inline-code-face nil
                      :family (face-attribute 'default :family)))

(unbind-key "M-q" prog-mode-map)
;;(global-set-key
;; (kbd "M-q")
;; (lambda ()
;;   (interactive)
;;   (if (project-current)
;;       (call-interactively #'project-find-file)
;;     (call-interactively #'ido-find-file))))

;; dired-create-empty-file

(global-set-key (kbd "S-C-SPC") 'rectangle-mark-mode)

(unbind-key "C-M-q" emacs-lisp-mode-map)
(global-set-key (kbd "C-M-q") 'ido-dired)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(blamer clipetty company embark-consult grip-mode gruvbox-theme
            magit-delta marginalia markdown-mode multiple-cursors
            orderless solarized-theme treemacs-icons-dired
            treemacs-magit treemacs-projectile undo-tree vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(add-to-list 'custom-theme-load-path "~/.emacs.d/manual-packages/theme/")

;; 加载 Naysayer 主题
(load-theme 'naysayer t)
(setq window-divider-default-places t) ; 在窗口底部和右侧显示分割线
(setq window-divider-default-bottom-width 1) ; 设置底部线宽（像素）
(setq window-divider-default-right-width 1) 
(window-divider-mode 1) ; 开启全局窗口分割线模式

;; 将 M-z 在键盘输入层面直接“翻译”为内置的取消信号
(define-key key-translation-map (kbd "M-z") (kbd "C-g"))

(global-set-key (kbd "M-`") 'goto-line)
(global-set-key (kbd "M-r") 'query-replace)
(global-set-key (kbd "M-C-r") 'query-replace-regexp)

;; HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Keyboard Layout\Scancode Map

;;(setq-default visual-line-fringe-indicators t)
;;(setq-local visual-line-fringe-indicators t)
;; 显式指定使用弯曲箭头
;;(setq-default visual-line-fringe-indicators '(left-curly-arrow right-curly-arrow))
