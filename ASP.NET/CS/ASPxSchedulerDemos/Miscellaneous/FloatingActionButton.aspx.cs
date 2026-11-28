using System;
using System.Web.UI;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Miscellaneous_FloatingActionButton : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, DemoScheduler);
            DataHelper.SetupDefaultMappings(DemoScheduler);
            DataHelper.ProvideRowInsertion(DemoScheduler, AppointmentDataSource);
            DataHelper.SetupStatuses(DemoScheduler);
            DataHelper.SetupLabels(DemoScheduler);

            DemoScheduler.DataBind();
        }

        protected void DemoScheduler_CustomCallback(object sender, DevExpress.Web.CallbackEventArgsBase e) {
            if (e.Parameter == "Scale1Hour") {
                (DemoScheduler.ActiveView as DayView).TimeScale = new TimeSpan(1, 0, 0);
            }
            else if (e.Parameter == "Scale30Minutes") {
                (DemoScheduler.ActiveView as DayView).TimeScale = new TimeSpan(0, 30, 0);
            }
            else if (e.Parameter == "Scale15Minutes") {
                (DemoScheduler.ActiveView as DayView).TimeScale = new TimeSpan(0, 15, 0);
            }
        }
    }
}
