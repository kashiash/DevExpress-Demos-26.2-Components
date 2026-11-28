using System;
using System.Drawing;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_FixedColumns : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(770);
            Grid.Styles.FixedColumn.BackColor = ASPxWebControl.GlobalTheme != "Office365Dark" ? Color.LightYellow : Color.DarkGray;
        }
    }
}
