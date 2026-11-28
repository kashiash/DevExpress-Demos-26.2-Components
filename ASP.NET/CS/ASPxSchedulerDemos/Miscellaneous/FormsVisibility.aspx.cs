using System;
using System.Web.UI;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Miscellaneous_FormsVisibility : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            rbVisibility.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.DataBind();

            ApplyOptions();
        }
        void ApplyOptions() {
            ASPxSchedulerOptionsForms options = ASPxScheduler1.OptionsForms;
            options.BeginUpdate();
            try {
                SchedulerFormVisibility value = (SchedulerFormVisibility)rbVisibility.Value;
                options.AppointmentFormVisibility = value;
                options.GotoDateFormVisibility = value;
            } finally {
                options.EndUpdate();
            }
        }
    }
}
