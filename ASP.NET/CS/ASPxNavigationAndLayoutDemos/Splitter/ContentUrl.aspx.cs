using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Splitter_ContentUrl : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);
            ASPxSplitter1.GetPaneByName("ContentUrlPane").ContentUrl = ASPxNavBar1.SelectedItem.NavigateUrl;
        }
    }
}
