/* 折镜 · 搜索增强：空态提示与无结果提示
   不替换主题 fastsearch，只在其结果列表旁补充中文提示。 */
(function () {
    'use strict';
    var input = document.getElementById('searchInput');
    var list = document.getElementById('searchResults');
    var box = document.getElementById('searchbox');
    if (!input || !list || !box) return;

    var hint = document.createElement('p');
    hint.className = 'search-hint';
    hint.textContent = '输入关键词，例如：VPS、AI、月报、SSH';
    box.appendChild(hint);

    var empty = document.createElement('p');
    empty.className = 'search-empty';
    empty.hidden = true;
    empty.textContent = '没有找到相关文章，换个更短的关键词试试。';
    box.appendChild(empty);

    function sync() {
        var q = input.value.trim();
        hint.hidden = q.length > 0;
        empty.hidden = !q.length || list.children.length > 0;
    }

    // fastsearch 在 input 后 50ms 防抖再写入结果；这里稍晚一点同步空态
    input.addEventListener('input', function () { setTimeout(sync, 120); });
    input.addEventListener('search', function () { setTimeout(sync, 120); });
})();
