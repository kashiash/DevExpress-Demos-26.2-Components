using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Customization_CustomAppointmentForm : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            PrepareAppointmentDialog();
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.DataBind();
        }

        void PrepareAppointmentDialog() {
            var dialog = ASPxScheduler1.OptionsForms.DialogLayoutSettings.AppointmentDialog;
            dialog.ViewModel = new CustomAppointmentEditDialogViewModel(ASPxScheduler1);
            dialog.GenerateDefaultLayoutElements();

            dialog.FindLayoutElement("ResourceIds").ColSpan = 1;
            dialog.InsertAfter(
                dialog.LayoutElements.CreateField((CustomAppointmentEditDialogViewModel m) => m.Phone),
                dialog.FindLayoutElement("ResourceIds")
            );
            dialog.ViewModel.PrepareControlFor<CustomAppointmentEditDialogViewModel, string, ASPxTextBox>(m => m.Phone, PrepareResourceDetailPhone);
        }
        private void PrepareResourceDetailPhone(ASPxTextBox ctrl) {
            ctrl.ReadOnly = true;
        }
    }

}
