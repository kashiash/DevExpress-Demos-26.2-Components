using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos.ASPxScheduler;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Templates_TimeRulerHeaderTemplate : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            SetTimeRulersProperties();
            ASPxScheduler1.DataBind();
        }
        void SetTimeRulersProperties() {
            foreach (TimeRuler ruler in ASPxScheduler1.DayView.TimeRulers)
                ruler.ShowMinutes = true;
        }
        protected void ASPxScheduler1_BeforeExecuteCallbackCommand(object sender, SchedulerCallbackCommandEventArgs e) {
            if(e.CommandId == ChangeTimeZoneCallbackCommand.CommandId)
                e.Command = new ChangeTimeZoneCallbackCommand((DevExpress.Web.ASPxScheduler.ASPxScheduler)sender);
        }
    }
}
