using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Layout_CallbackPanel : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(CallbackPanelDefault.IsCallback || CallbackPanelAnimation.IsCallback || CallbackPanelClientSideEvents.IsCallback)
                Thread.Sleep(1000);
        }
    }
}
