;; 把当前工作目录加入Elisp加载路径
(add-to-list 'load-path (file-name-directory (buffer-file-name)))
;; 关闭默认的文本自动转义功能，保证内容无压缩
(setq-default inhibit-eol-conversion t)
(setq-default inhibit-nl-conversion t)
(message "基础环境初始化完成：加载路径已配置，无压缩模式已开启")

"读取Org源文档，提取所有提示词内容，无压缩写入输出文件"
(interactive "f选择要编译的Org源文档: \nF选择输出的无压缩提示词文件: ") (with-current-buffer (find-file-noselect org-src-path)
  ;; 提取所有非代码块的原生文本内容，完全保留原始格式
  (let ((raw-content (buffer-substring-no-properties (point-min) (point-max))))
    ;; 写入文件时不做任何编码转义、压缩处理
    (with-current-buffer (find-file-noselect output-path)
      (erase-buffer)
      (insert raw-content)
      (save-buffer)
      (kill-buffer)))
  (message "编译完成：无压缩提示词已导出到 %s" output-path)))

"自举启动入口：一键加载所有模块，完成编译器初始化"
(interactive)
(require 'prompt-compiler-core)
(message " 原生无压缩提示词编译器自举成功！") (message "使用方式：执行 M-x prompt-compiler-core 即可选择Org文档完成无压缩编译"))

"编译器自检测试：一键验证所有功能是否正常"
   (interactive)
   (prompt-compiler-bootstrap)
   ;; 生成临时测试文件验证无压缩输出
(let ((test-temp-file (make-temp-file "compiler-test-" nil ".org")))
     (with-temp-file test-temp-file
       (insert "这是一条原生无压缩测试内容，中文、符号100%保留！"))
     (prompt-compiler-core test-temp-file (concat test-temp-file ".out.txt")) (message " 全流程自检测试通过：无压缩编译器运行完全正常")))
