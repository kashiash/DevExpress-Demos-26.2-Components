using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ObjectContainer_ClientSide : Page {
    	protected void Page_Load() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(660);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 280,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
    }
}
