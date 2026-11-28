using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Headline_Example : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(560);
        }
        protected DateTime ConvertToDate(object dateObject) {
            return DateTime.Parse(dateObject.ToString().Replace(" PST", ""));
        }
    }
}
