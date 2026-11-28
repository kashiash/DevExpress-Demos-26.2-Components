using System;
using System.Web.UI;
using System.Threading;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class PopupControl_LoadOnDemand : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ShowButton.Theme = DemoHelper.Instance.Theme;

            if(PopupControl.IsCallback) {
                // Intentionally pauses server-side processing, 
                // to demonstrate the Loading Panel functionality.
                Thread.Sleep(1000);
            }
        }
    }
}
