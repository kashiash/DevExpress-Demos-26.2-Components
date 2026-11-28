using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ViewTypes_MonthView : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }

        protected void Page_Load(object sender, EventArgs e) {
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ApplyOptions();
            ASPxScheduler1.DataBind();
        }
        void ApplyOptions() {
            ASPxScheduler1.BeginUpdate();
            try {
                DevExpress.Web.ASPxScheduler.MonthView monthView = ASPxScheduler1.MonthView;
                monthView.ShowWeekend = chkShowWeekend.Checked;
                monthView.CompressWeekend = chkCompressWeekend.Checked;
                monthView.ShowMoreButtons = chkShowMoreButtons.Checked;
                monthView.WeekCount = (int)cbWeekCount.Value;
                ASPxScheduler1.OptionsToolTips.ShowSelectionToolTip = false;
            } finally {
                ASPxScheduler1.EndUpdate();
            }
            ApplyCommonOptions();
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged);
        }
        void ApplyCommonOptions() {
            ASPxScheduler1.OptionsBehavior.HighlightSelectionHeaders = HighlightSelectionCheckBox.Checked;
            ASPxScheduler1.OptionsView.AppointmentSelectionAppearanceMode = (AppointmentSelectionAppearanceMode)SelectionAppearanceModeComboBox.Value;
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked;
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked;
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = (AppointmentDatesHighlightMode)DatesHighlightModeComboBox.Value;
        }
    }
}
