import {EditorState, StateEffect, StateField} from "@codemirror/state";
import {EditorView, Decoration, lineNumbers, placeholder, WidgetType} from "@codemirror/view";
import {javascript} from "@codemirror/lang-javascript";
import {basicSetup} from "codemirror";

const setErrorEffect = StateEffect.define();
const clearErrorEffect = StateEffect.define();

class ErrorWidget extends WidgetType {
    constructor(message) { super(); this.message = message; }
    eq(other) { return other.message === this.message; }
    toDOM() {
        const wrap = document.createElement("div");
        wrap.className = "CodeMirror-linewidget";
        const icon = document.createElement("span");
        icon.className = "CodeMirror-lint-message-error";
        wrap.appendChild(icon);
        wrap.appendChild(document.createTextNode(this.message));
        return wrap;
    }
}

const errorWidgetField = StateField.define({
    create() { return Decoration.none; },
    update(deco, tr) {
        deco = deco.map(tr.changes);
        for (const e of tr.effects) {
            if (e.is(clearErrorEffect)) return Decoration.none;
            if (e.is(setErrorEffect)) {
                const lastLine = tr.state.doc.line(tr.state.doc.lines);
                const widget = Decoration.widget({
                    widget: new ErrorWidget(String(e.value ?? "")),
                    block: true,
                    side: 1
                }).range(lastLine.to);
                return Decoration.set([widget]);
            }
        }
        return deco;
    },
    provide: f => EditorView.decorations.from(f)
});

function createEditor(parentEl, options = {}) {
    const state = EditorState.create({
        doc: options.doc ?? "",
        extensions: [
            basicSetup,
            javascript(),
            lineNumbers(),
            EditorView.lineWrapping,
            placeholder(options.placeholder ?? ""),
            errorWidgetField
        ]
    });
    return new EditorView({ state, parent: parentEl });
}

window.CodeMirror = {
    createEditor,
    setErrorEffect,
    clearErrorEffect
};