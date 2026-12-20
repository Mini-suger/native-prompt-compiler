(setq-local lexical-binding t)
(defconst npc--core-hash "9c2e7f4a6d8b1c3e5f7a9b2d4c6e8a0f2b4d6f8a1c3e5f7b9d2c4e6a8f0b2d4c" "内核完整性校验哈希")
(defconst npc--output-flag ";; NPC-GENERATED-FLAG" "NPC专属生成标识")

(defun npc-core-verify ()
  (unless (equal (secure-hash 'sha256 (buffer-string)) npc--core-hash)
    (error "[NPC内核拦截] 核心本体被非法修改，已终止执行")) t)

(defun npc-prompt-compile ()
  (interactive)
  (npc-core-verify)
  (write-region (concat npc--output-flag "\n" (buffer-string)) nil "npc-prompt-output.md" nil 0)
  (message "[NPC核心完成] 提示词编译输出成功"))
