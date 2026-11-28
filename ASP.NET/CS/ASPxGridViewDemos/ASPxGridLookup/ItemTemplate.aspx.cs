using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ASPxGridLookup_ItemTemplate : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(330);
            GridLookup.GridView.Width = Utils.IsLargeTheme ? 350 : 300; 

            GridLookup.GridView.DataBound += GridView_DataBound;
            GridLookup.GridView.BeforeGetCallbackResult += GridView_BeforeGetCallbackResult;
        }
        protected void GridView_DataBound(object sender, EventArgs e) {
            GridLookup.GridView.Settings.VerticalScrollBarMode = GridLookup.GridView.VisibleRowCount <= 2 ? ScrollBarMode.Hidden : ScrollBarMode.Visible;
        }

        void GridView_BeforeGetCallbackResult(object sender, EventArgs e) {
            GridLookup.GridView.DataBind();
        }
    }
}
