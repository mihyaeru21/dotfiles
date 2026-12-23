local prefix = 'ctrl+t'
local function p(key) return prefix .. '>' .. key end

-- prefix 2回で ctrl-t 自体を送る
rex.bind(p(prefix), 'pane.send_key', { key = prefix })

-- 分割
rex.bind(p('shift+5'), 'pane.split', { direction = 'right' }) -- %
rex.bind(p("shift+'"), 'pane.split', { direction = 'down' }) -- "

-- フォーカス移動
rex.bind(p('h'), 'pane.focus', { direction = 'left' })
rex.bind(p('j'), 'pane.focus', { direction = 'down' })
rex.bind(p('k'), 'pane.focus', { direction = 'up' })
rex.bind(p('l'), 'pane.focus', { direction = 'right' })

-- タブ
rex.bind(p('c'), 'client.tab.new')
rex.bind(p('n'), 'client.tab.next')
rex.bind(p('p'), 'client.tab.previous')
for i = 1, 9 do
  rex.bind(p(tostring(i)), 'client.tab.goto', { index = i })
end

-- コピーモード
rex.bind(p('['), 'pane.copy_mode.enter')
