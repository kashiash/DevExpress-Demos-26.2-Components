using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;
using Microsoft.AspNet.EntityDataSource;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ViewTypes_AgendaView : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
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
                ASPxScheduler1.AgendaView.DayCount = (int)cbDayCount.Value;
                ASPxScheduler1.AgendaView.AllowFixedDayHeaders = cbAllowFixedDayHeaders.Checked;
                ASPxScheduler1.AgendaView.DayHeaderOrientation = (AgendaDayHeaderOrientation)cbDayHeaderOrientation.Value;

                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowTime = cbShowTime.Checked;
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowResource = cbShowResource.Checked;
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowLabel = cbShowLabel.Checked;
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowRecurrence = cbShowRecurrence.Checked;
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.StatusDisplayType = (AppointmentStatusDisplayType)cbAppointmentStatus.Value;
            } finally {
                ASPxScheduler1.EndUpdate();
            }
            ApplyCommonOptions();
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged);
        }

        void ApplyCommonOptions() {
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked;
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked;
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = (AppointmentDatesHighlightMode)DatesHighlightModeComboBox.Value;
        }
    }
}
