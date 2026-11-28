using System;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class API_CommandsAPI : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            RestartButton.Theme = DemoHelper.Instance.Theme;
        }
    }
}
