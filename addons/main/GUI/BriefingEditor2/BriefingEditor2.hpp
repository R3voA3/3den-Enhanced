class ENH_BriefingEditor2
{
    idd = IDD_NONE;
    onLoad = "call ENH_fnc_briefingEditor2_onLoad";
    class ControlsBackground
    {
        DISABLE_BACKGROUND
        class Header: ctrlStaticTitle
        {
            text = "$STR_ENH_MAIN_BRIEFINGEDITOR";
            x = QUOTE(CENTER_X - 0.5 * WINDOW_W_WIDE * GRID_W);
            y = QUOTE(WINDOW_TOPAbs);
            w = QUOTE(WINDOW_W_WIDE * GRID_W);
            h = QUOTE(CTRL_DEFAULT_H);
        };
        class FooterBackground: ctrlStaticBackground
        {
            x = QUOTE(CENTER_X - 0.5 * WINDOW_W_WIDE * GRID_W);
            y = QUOTE(WINDOW_TOPAbs + WINDOW_HAbs - CTRL_DEFAULT_H - 2 * GRID_H);
            w = QUOTE(WINDOW_W_WIDE * GRID_W);
            h = QUOTE(CTRL_DEFAULT_H + 2 * GRID_H);
        };
        class Footer: ctrlStaticFooter
        {
            x = QUOTE(CENTER_X - 0.5 * WINDOW_W_WIDE * GRID_W);
            y = QUOTE(WINDOW_TOPAbs + WINDOW_HAbs - CTRL_DEFAULT_H - 2 * GRID_H);
            w = QUOTE(WINDOW_W_WIDE * GRID_W);
            h = QUOTE(CTRL_DEFAULT_H + 2 * GRID_H);
        };
    };
    class Controls
    {
        class Browser: RscWebBrowser
        {
            idc = 100;
            x = QUOTE(CENTER_X - 0.5 * WINDOW_W_WIDE * GRID_W);
            y = QUOTE(WINDOW_TOPAbs + CTRL_DEFAULT_H);
            w = QUOTE(WINDOW_W_WIDE * GRID_W);
            h = QUOTE(WINDOW_HAbs - 2 * CTRL_DEFAULT_H - 2 * GRID_H);
            url = "file://x/enh/addons/main/GUI/BriefingEditor2/BriefingEditor2.html";
            colorBackground[] = {0, 0, 0, 1};
        };
        class Close: ctrlButtonClose
        {
            x = QUOTE(CENTER_X + 0.5 * WINDOW_W_WIDE * GRID_W - 26 * GRID_W);
            y = QUOTE(WINDOW_TOPAbs + WINDOW_HAbs - CTRL_DEFAULT_H - GRID_H);
            w = QUOTE(25 * GRID_W);
            h = QUOTE(CTRL_DEFAULT_H);
        };
    };
};
