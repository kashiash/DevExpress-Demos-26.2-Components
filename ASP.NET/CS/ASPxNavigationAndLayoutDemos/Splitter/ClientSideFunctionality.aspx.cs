using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Splitter_ClientSideFunctionality : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);
        }
    }
}
