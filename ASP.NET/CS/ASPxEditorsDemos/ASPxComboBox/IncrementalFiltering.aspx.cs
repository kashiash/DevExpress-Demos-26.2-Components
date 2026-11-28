using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_IncrementalFiltering : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(350);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800);
        }
    }
}
