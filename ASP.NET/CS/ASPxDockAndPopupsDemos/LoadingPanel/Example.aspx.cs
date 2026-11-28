using System;
using System.Threading;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ASPxLoadingPanel_Example : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ASPxCheckBox1.Theme = DemoHelper.Instance.Theme;
            if(IsCallback) {
                // Intentionally pauses server-side processing, 
                // to demonstrate the Loading Panel functionality.
                Thread.Sleep(500);
            }
            LoadingPanel.ContainerElementID = ASPxCheckBox1.Checked ? "Panel" : "";
        }
    }
}
