using System;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.ASPxScheduler.Internal;

namespace DevExpress.Web.Demos {
    public class MyInplaceEditorSaveCallbackCommand : AppointmentInplaceEditorSaveCallbackCommand {
        public MyInplaceEditorSaveCallbackCommand(DevExpress.Web.ASPxScheduler.ASPxScheduler control)
            : base(control) {
        }
        protected override void AssignControllerValues() {
            TextBox txSubject = (TextBox)FindControlByID("txSubject");
            if(txSubject != null) Controller.Subject = txSubject.Text;
        }
    }
}
