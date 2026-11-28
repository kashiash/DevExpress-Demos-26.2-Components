using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_VirtualPaging : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(ASPxGridView1);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1080);
        }
    }
}
