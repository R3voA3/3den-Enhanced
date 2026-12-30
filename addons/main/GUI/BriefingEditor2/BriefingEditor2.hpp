class RscWebBrowser;

class ENH_BriefingEditor2
{
    idd = IDD_NONE;
    onLoad = "call ENH_fnc_briefingEditor2_onLoad";
    class ControlsBackground
    {
        DISABLE_BACKGROUND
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
            idc = -1;
            x = QUOTE(CENTER_X - 0.5 * WINDOW_W_WIDE * GRID_W);
            y = QUOTE(WINDOW_TOPAbs);
            w = QUOTE(WINDOW_W_WIDE * GRID_W);
            h = QUOTE(WINDOW_HAbs);
            url = "file://x/enh/addons/main/GUI/BriefingEditor2/BriefingEditor2.html";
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
