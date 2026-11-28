using DevExpress.Web;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;
using DevExpress.XtraScheduler.Internal.Implementations;
using System;
using System.Collections.Generic;

namespace DevExpress.Web.Demos {
    public partial class StandaloneControls_StorageControl : System.Web.UI.Page {
        ASPxSchedulerStorage Storage { get { return ASPxSchedulerStorageControl1.Storage; } }

        protected void Page_Load(object sender, EventArgs e) {
            DataHelper.SetupCustomEventsMappings(Storage);

            ASPxSchedulerStorageControl1.AppointmentDataSource = schedulerDataSource.AppointmentDataSource;
            ASPxSchedulerStorageControl1.ResourceDataSource = schedulerDataSource.ResourceDataSource;
            ASPxSchedulerStorageControl1.DataBind();
        }

        protected void ASPxSchedulerStorageControl1_AppointmentCollectionLoaded(object sender, EventArgs e) {
            ASPxGridView1.DataSource = GetAppointments(); 
            ASPxGridView1.DataBind();
        }

        List<CustomAppointment> GetAppointments() {
            List<CustomAppointment> result = new List<CustomAppointment>();

            AppointmentBaseCollection appointments = Storage.GetAppointments(DateTime.Now.AddMonths(-1), DateTime.Now.AddMonths(1));
            foreach(AppointmentInstance apt in appointments) {
                if(apt.HasReminder)
                    result.Add(new CustomAppointment(apt));
            }

            ASPxButton1.ClientEnabled = result.Count < 5;

            return result;
        }

        protected Appointment CreateAppointmentWithReminder() {
            DateTime nowTime = DateTime.Now;
            DateTime now = new DateTime(nowTime.Year, nowTime.Month, nowTime.Day, nowTime.Hour, nowTime.Minute, nowTime.Second);
            now = now + TimeSpan.FromMinutes(5) + TimeSpan.FromSeconds(5);

            Appointment apt = Storage.CreateAppointment(AppointmentType.Normal);
            apt.Start = now;
            apt.Duration = TimeSpan.FromHours(2);
            apt.Subject = string.Format("Appointment with Reminder {0}", Storage.Appointments.Count + 1);
            apt.HasReminder = true;
            apt.Reminder.TimeBeforeStart = TimeSpan.FromMinutes(5);
            apt.ResourceId = EmptyResourceId.Id;

            return apt;
        }

        protected void ASPxCallbackPanel1_Callback(object sender, CallbackEventArgsBase e) {
            Storage.Appointments.Add(CreateAppointmentWithReminder());

            ASPxGridView1.DataSource = GetAppointments();
            ASPxGridView1.DataBind();
        }

        public class CustomAppointment {
            AppointmentInstance apt;

            public CustomAppointment(AppointmentInstance apt) {
                this.apt = apt;
            }

            public object ID { get { return apt.Id; } }
            public string Subject { get { return apt.Subject; } }
            public string AlertTime { get { return apt.Reminder != null ? apt.Reminder.AlertTime.ToLongTimeString() : string.Empty; } }
        }
    }

}
