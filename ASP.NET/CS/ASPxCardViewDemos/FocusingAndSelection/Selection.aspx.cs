using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Cards_Selection : System.Web.UI.Page {
        protected void CardView_PreRender(object sender, EventArgs e) {
            CardView.Selection.SelectCard(1);
            CardView.Selection.SelectCard(2);
        }
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
