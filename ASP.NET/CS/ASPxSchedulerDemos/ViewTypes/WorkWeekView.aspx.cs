using System;
using DevExpress.XtraScheduler;
using DevExpress.Web.ASPxScheduler;
using System.Threading;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ViewTypes_WorkWeekView : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }

        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);

            ApplyWorkDays();
            ApplyCommonOptions();
            ApplyViewLayoutOptions();

            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged);
            ASPxScheduler1.DataBind();
        }

        void ApplyWorkDays() {
            WeekDays weekDays = (WeekDays)0;

            if(chkSunday.Checked)
                weekDays |= WeekDays.Sunday;
            if(chkMonday.Checked)
                weekDays |= WeekDays.Monday;
            if(chkTuesday.Checked)
                weekDays |= WeekDays.Tuesday;
            if(chkWednesday.Checked)
                weekDays |= WeekDays.Wednesday;
            if(chkThursday.Checked)
                weekDays |= WeekDays.Thursday;
            if(chkFriday.Checked)
                weekDays |= WeekDays.Friday;
            if(chkSaturday.Checked)
                weekDays |= WeekDays.Saturday;

            ASPxScheduler1.BeginUpdate();
            try {
                WorkDaysCollection workDays = ASPxScheduler1.WorkDays;
                workDays.Clear();
                workDays.Add(weekDays);
            } finally {
                ASPxScheduler1.EndUpdate();
            }

        }
        void ApplyViewLayoutOptions() {
            DevExpress.Web.ASPxScheduler.WorkWeekView workWeekView = ASPxScheduler1.WorkWeekView;

            workWeekView.ShowWorkTimeOnly = chkShowWorkTimeOnly.Checked;
            workWeekView.ShowAllDayArea = chkShowAllDayArea.Checked;
            workWeekView.ShowDayHeaders = chkShowDayHeaders.Checked;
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
