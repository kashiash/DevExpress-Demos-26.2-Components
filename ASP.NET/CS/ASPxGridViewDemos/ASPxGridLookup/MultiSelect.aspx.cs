using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxGridLookup_MultiSelect : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(230);
            GridLookup.GridView.Width = GridLookup.Width;
        }
    }
}
