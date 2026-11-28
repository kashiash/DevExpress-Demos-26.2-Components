using System;
using System.Web.UI;


namespace DevExpress.Web.Demos {
    public partial class Adaptivity_ResponsiveLayout : Page {
        protected void Page_Load(object sender, EventArgs e) {
            (Master as DeviceViewer).Url = "~/Adaptivity/ResponsiveLayoutPage.aspx";
        }
    }
}
