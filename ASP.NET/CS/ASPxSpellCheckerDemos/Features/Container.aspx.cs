using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Modules_Container : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = 450;
            DemoHelper.Instance.PrepareControlOptions(FormContainer, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
    }
}
