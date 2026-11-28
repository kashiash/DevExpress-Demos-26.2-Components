using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Splitter_ControlsResizing : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);

            if(ASPxWebControl.GlobalTheme.Contains("Metropolis"))
                ASPxSplitter1.Styles.Pane.CssClass = "metropolisPane";
            else if(ASPxWebControl.GlobalTheme.Contains("Youthful"))
                ASPxSplitter1.Styles.Pane.CssClass = "youthfulPane";
            else
                ASPxSplitter1.Styles.Pane.CssClass = string.Empty;
        }
    }
}
