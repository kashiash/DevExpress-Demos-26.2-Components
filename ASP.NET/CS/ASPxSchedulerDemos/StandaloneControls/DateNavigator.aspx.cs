using System;
using System.Web.UI;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxScheduler.Internal.Implementations;

namespace DevExpress.Web.Demos {
    public partial class StandaloneControls_DateNavigator : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            chkShowWeekNumbers.Theme = DemoHelper.Instance.Theme;
            chkShowTodayButton.Theme = DemoHelper.Instance.Theme;
            DataHelper.SetupDefaultMappings(ASPxSchedulerStorageControl1.Storage);
            DataHelper.SetupDefaultMappings(ASPxScheduler1.Storage);
        }

        protected void Page_Load(object sender, EventArgs e) {
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);

            PrepareDateNavigatorProperties();
        }
        void PrepareDateNavigatorProperties() {
            DateNavigatorProperties props = ASPxDateNavigator1.Properties;
            props.ShowTodayButton = chkShowTodayButton.Checked;
            props.ShowWeekNumbers = chkShowWeekNumbers.Checked;
            props.AppointmentDatesHighlightMode = (AppointmentDatesHighlightMode)cbAppointmentDatesHighlightMode.Value;
        }
    }
}
