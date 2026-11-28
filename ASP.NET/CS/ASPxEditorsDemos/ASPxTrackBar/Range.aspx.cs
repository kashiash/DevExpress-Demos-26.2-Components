using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxTrackBar_Range : Page {
        protected void Page_Load(object sender, EventArgs e) {        
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
