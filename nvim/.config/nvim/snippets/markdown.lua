---@diagnostic disable: undefined-global

local conditions = require("luasnip.extras.conditions.expand")

return {
    -- manually triggered snippets

    s({trig = "headerDate", desc = "# Day, Date Month, Year, HH:MM:SS"},
    {
        t({'# ',}),
        t({os.date("%A, %d %B, %Y, %H:%M:%S"), ''}),
        i(1),
       }
    ),

    s({trig = "twoColTable", desc = "Template 2 column table."},
    {
        t({'| Header1 | Header2 |',
           '| --- | --- |',
           '| X1 | Y1 |',
           '| X2 | Y2 |', 
           ''}),
        i(1),
       }
    ),

    s({trig = "threeColTable", desc = "Template 3 column table."},
    {
        t({'| Header1 | Header2 | Header3 |',
           '| --- | --- | --- |',
           '| X1 | Y1 | Z1 |',
           '| X2 | Y2 | Z2 |', 
           ''}),
        i(1),
       }
    ),

}, {
    -- autotriggered snippets

    s({trig = "![", desc = "embed"},
        t("![]()")
    ),

	s({trig = '```', desc = '``` Docstring'},
        { t('```'), i(1), t('```') }, {condition = conditions.line_end}
    ),

	s({trig = '<!--', desc = 'Markdown Comment'},
        { t('<!-- '), i(1), t(' -->') }
    ),

}
