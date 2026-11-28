using System;
using System.Web.UI;
using System.Threading;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class TabControl_EnableCallBacks : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            // Intentionally pauses server-side processing, 
            // to demonstrate the Loading Panel functionality.
            if(IsCallback)
                Thread.Sleep(1000);
        }
    }
}
