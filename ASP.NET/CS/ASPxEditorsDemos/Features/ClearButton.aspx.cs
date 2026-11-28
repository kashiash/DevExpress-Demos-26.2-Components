using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_ClearButton : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(240);

            if (!Page.IsPostBack) {
                ComboBox.DataBind();
                ComboBox.SelectedItem = ComboBox.Items.FindByText("C#");
            }
        }
    }
}
