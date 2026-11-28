using System.Web.UI;
using System;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class ASPxCalendar_Features : Page {
        const int AutoSelectedDatesCount = 5;
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 250,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            calendar.PickerType = (DatePickerType)Enum.Parse(typeof(DatePickerType), cbPickerType.Value.ToString());
            calendar.HighlightToday = cbHighlightToday.Checked;
            calendar.HighlightWeekends = cbHighlightWeekends.Checked;
            calendar.ShowClearButton = cbShowClearButton.Checked;
            calendar.ShowTodayButton = cbShowTodayButton.Checked;
            calendar.ShowDayHeaders = cbShowDayHeaders.Checked;
            calendar.ShowHeader = cbShowHeader.Checked;
            calendar.ShowWeekNumbers = cbShowWeekNumber.Checked;
            bool isDaysPickerType = cbPickerType.Value.ToString() == "Days";
            cbHighlightWeekends.ClientEnabled = isDaysPickerType;
            cbShowDayHeaders.ClientEnabled = isDaysPickerType;
            cbShowWeekNumber.ClientEnabled = isDaysPickerType;
            ToggleMultiSelect();
        }

        protected void ToggleMultiSelect() {
            calendar.EnableMultiSelect = cbEnableMultiSelect.Checked;
            if (calendar.EnableMultiSelect) {
                int visibleDaysCount = (calendar.GetLastVisibleDate() - calendar.GetFirstVisibleDate()).Days;
                var rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default;
                for (int i = 0; i < AutoSelectedDatesCount; i++) {
                    DateTime selectedDate = calendar.GetFirstVisibleDate().AddDays(rnd.Next(visibleDaysCount));
                    calendar.SelectedDates.Add(selectedDate);
                }
            } else
                calendar.SelectedDates.Clear();
        }
    }
}
