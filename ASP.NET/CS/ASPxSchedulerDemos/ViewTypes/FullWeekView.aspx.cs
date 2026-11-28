using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using DevExpress.XtraScheduler;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ViewTypes_FullWeekView : System.Web.UI.Page {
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
            ApplyOptions();
            ASPxScheduler1.DataBind();
        }
        void ApplyOptions() {
            ASPxScheduler1.BeginUpdate();
            try {
                DevExpress.Web.ASPxScheduler.FullWeekView fullWeekView = ASPxScheduler1.FullWeekView;

                fullWeekView.ShowWorkTimeOnly = chkShowWorkTimeOnly.Checked;
                fullWeekView.ShowAllDayArea = chkShowAllDayArea.Checked;
                fullWeekView.ShowDayHeaders = chkShowDayHeaders.Checked;

                fullWeekView.AppointmentDisplayOptions.SnapToCellsMode = (AppointmentSnapToCellsMode)cbSnapToCellsMode.Value;
                fullWeekView.AppointmentDisplayOptions.StartTimeVisibility = (AppointmentTimeVisibility)cbStartTimeVisibility.Value;
                fullWeekView.AppointmentDisplayOptions.EndTimeVisibility = (AppointmentTimeVisibility)cbEndTimeVisibility.Value;
                fullWeekView.AppointmentDisplayOptions.ShowRecurrence = cbShowRecurrence.Checked;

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
