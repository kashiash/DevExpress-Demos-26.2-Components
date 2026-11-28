using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxTrackBar_Items : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
#pragma warning disable DX0025 // not a path (and no travesal here)
        protected string GetImageUrl(object day) {
            return string.Format("Images/TimeLapse{0}.jpg", day);
        }
#pragma warning restore DX0025
    }
}
