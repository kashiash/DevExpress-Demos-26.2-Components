using System;
using System.Web.UI;


namespace DevExpress.Web.Demos {
    public partial class Adaptivity_AdaptiveLayoutWithFormLayout : Page {
        protected void Page_Load(object sender, EventArgs e) {
            (Master as DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutWithFormLayoutPage.aspx";
        }
    }
}
