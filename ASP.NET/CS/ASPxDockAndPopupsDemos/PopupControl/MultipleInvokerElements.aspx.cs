using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PopupControl_MultipleInvokerElements : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            Utils.RegisterCssLink(this, "~/PopupControl/CSS/MultipleInvokerElements.css");
        }
    }
}
