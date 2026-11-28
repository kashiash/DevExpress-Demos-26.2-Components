using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class DateTime_DateEditor : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            dateEdit.TimeSectionProperties.Visible = chkShowTimeSection.Checked;
            dateEdit.UseMaskBehavior = chkMaskBehavior.Checked;
            dateEdit.EditFormatString = GetFormatString(cbDateEditFormatString.Value);
            dateEdit.DisplayFormatString = GetFormatString(cbDateDisplayFormatString.Value);
        }
        protected string GetFormatString(object value) {
            return value == null ? string.Empty : value.ToString();
        }
    }
}
