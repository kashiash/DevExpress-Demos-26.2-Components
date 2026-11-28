using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Data_Summaries_TotalSummary : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.ControlAreaMinWidth = Unit.Pixel(650);
        }
    }
}
