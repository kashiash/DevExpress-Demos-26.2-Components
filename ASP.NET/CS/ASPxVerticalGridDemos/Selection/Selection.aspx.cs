using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Records_Selection : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!IsPostBack) { 
                VerticalGrid.DataBind();
                VerticalGrid.Selection.SelectRecord(1);
                VerticalGrid.Selection.SelectRecord(5);
            }
        }
    }
}
