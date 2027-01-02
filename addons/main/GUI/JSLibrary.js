let keywords = new Set();
let functionPrefixes = /$^/i;
let preprocessorCommands = new Set();
let operators = new Set();
let commands = new Set();

function setSyntaxData(data) {
    if (typeof data === "string") {
        data = JSON.parse(data);
    }

    keywords = new Set(data.keywords);
    functionPrefixes = new RegExp("^(?:" + data.functionPrefixes.join("|") + ")_fnc_", "i");
    preprocessorCommands = new Set(data.preprocessorCommands);
    operators = new Set(data.operators);
    commands = new Set(data.commands);

    const style = document.documentElement.style;
    style.setProperty("--sqf-comment", data.colors.colorComments);
    style.setProperty("--sqf-string", data.colors.colorStrings);
    style.setProperty("--sqf-variable", data.colors.colorVariables);
    style.setProperty("--sqf-number", data.colors.colorNumbers);
    style.setProperty("--sqf-keyword", data.colors.colorKeywords);
    style.setProperty("--sqf-command", data.colors.colorCommands);
    style.setProperty("--sqf-function", data.colors.colorFunctions);
    style.setProperty("--sqf-operator", data.colors.colorOperators);
    style.setProperty("--sqf-preprocessor", data.colors.colorPreprocessor);
    style.setProperty("--sqf-selection", data.colors.colorSelection);
}

function escapeHtml(value) {
    return value
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;");
}

function highlightSqf(value) {
    const tokenPattern = /(\/\*[\s\S]*?\*\/|\/\/[^\r\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|#[A-Za-z_][A-Za-z0-9_]*|__[A-Za-z][A-Za-z0-9_]*|\b_[A-Za-z0-9_]+\b|\b\d+(?:\.\d+)?\b|>>|>=|<=|==|!=|&&|\|\||[!#%*+\-/:=<>^]|\b[A-Za-z][A-Za-z0-9_]*\b)/g;
    let result = "";
    let position = 0;
    let match;

    while ((match = tokenPattern.exec(value)) !== null) {
        result += escapeHtml(value.slice(position, match.index));
        const token = match[0];
        let className = "";

        if (token.startsWith("//") || token.startsWith("/*")) {
            className = "comment";
        } else if (token.startsWith("\"") || token.startsWith("'")) {
            className = "string";
        } else if (token.startsWith("_")) {
            className = "variable";
        } else if (/^\d/.test(token)) {
            className = "number";
        } else if (keywords.has(token)) {
            className = "keyword";
        } else if (preprocessorCommands.has(token)) {
            className = "preprocessor";
        } else if (operators.has(token) || operators.has(token.toLowerCase())) {
            className = "operator";
        } else if (functionPrefixes.test(token)) {
            className = "function";
        } else if (commands.has(token.toLowerCase())) {
            className = "command";
        }

        result += className
            ? '<span class="' + className + '">' + escapeHtml(token) + "</span>"
            : escapeHtml(token);
        position = tokenPattern.lastIndex;
    }

    return result + escapeHtml(value.slice(position)) + "\n";
}

function decodeBase64(base64) {
    const bytes = Uint8Array.from(atob(base64), character => character.charCodeAt(0));
    return new TextDecoder("utf-8").decode(bytes);
}
