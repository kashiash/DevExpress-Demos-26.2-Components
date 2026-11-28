(function() {
    function Form() {
        this.openPayload = null;
        this.closePayload = null;

        this.opened = new ASPxClientEvent();
        this.closed = new ASPxClientEvent();
    }
    Form.prototype.open = function(payload) {
        this.openPayload = payload;
        this.opened.FireEvent(this);
    };
    Form.prototype.close = function(payload) {
        this.closePayload = payload;
        this.closed.FireEvent(this);
    };
    window.Form = Form;
})();