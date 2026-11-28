using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxCalendar_InlineFastNavigation: System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 370,
                RightBlockWidth = 420,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            DatePickerType maxView = (DatePickerType)Enum.Parse(typeof(DatePickerType), maxViewComboBox.Value.ToString());
            bool enablePeriodNavigation = enablePeriodNavigationCheckBox.Checked;
            bool showFastNavHeaderBackElement = showFastNavHeaderBackElementCheckBox.Checked;

            calendar.FastNavProperties.MaxView = maxView;
            calendar.EnablePeriodNavigation = enablePeriodNavigation;
            calendar.FastNavProperties.ShowFastNavHeaderBackElement = showFastNavHeaderBackElement;
        }
    }
}
