using System;
using System.Web.UI;
using DevExpress.Web.Demos;
using DevExpress.CodeParser;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class TabControl_ClientSide : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }

}
