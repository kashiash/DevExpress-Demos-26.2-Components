using System.Web;
using DevExpress.Web.ASPxScheduler;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class VerticalAppointment : System.Web.UI.UserControl {
        public VerticalAppointmentTemplateContainer TemplateContainer { get { return (VerticalAppointmentTemplateContainer)Parent; } }

        public string GetSubject() {
            return HttpUtility.HtmlEncode(TemplateContainer.AppointmentViewInfo.Appointment.Subject);
        }
        public string GetDescription() {
            return HttpUtility.HtmlEncode(TemplateContainer.AppointmentViewInfo.Appointment.Description);
        }
        public string GetLocationText() {
            var location = TemplateContainer.AppointmentViewInfo.Appointment.Location;
            if(string.IsNullOrEmpty(location))
                return string.Empty;
            else
                return string.Format("({0})", HttpUtility.HtmlEncode(location));
        }
    }
}
