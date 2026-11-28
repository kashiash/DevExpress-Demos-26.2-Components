using DevExpress.Web.Demos;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Gantt_ContextMenu : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ShowDefaultItemsCheckbox.Theme = DemoHelper.Instance.Theme;
            PreventContextMenuCheckbox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
