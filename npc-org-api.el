(defun npc-org-auto-tangle ()
  "NPC预留Org自动导出空接口，可自行扩展对接任意Org文件"
  (interactive) (message "[NPC互操作] org-babel-tangle 触发点"))

(defun npc-org-auto-sync ()
  "NPC预留Org自动同步空接口，可自行扩展双向同步逻辑"
  (interactive) (message "[NPC互操作] 双向同步触发点"))
