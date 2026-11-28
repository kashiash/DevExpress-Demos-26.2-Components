using System.Data.OleDb;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Bootstrap;
using DevExpress.Web.Demos;
using DevExpress.XtraScheduler;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;

namespace DevExpress.Web.Demos.Bootstrap {
    public static class SchedulerDataHelper {
        public static void SetupDefaultMappings(BootstrapScheduler control) {
            ASPxSchedulerStorage storage = control.Storage;
            storage.BeginUpdate();
            try {
                ASPxResourceMappingInfo resourceMappings = storage.Resources.Mappings;
                resourceMappings.ResourceId = "ID";
                resourceMappings.Caption = "DisplayName";

                ASPxAppointmentMappingInfo appointmentMappings = storage.Appointments.Mappings;
                appointmentMappings.AppointmentId = "ID";
                appointmentMappings.Start = "StartTime";
                appointmentMappings.End = "EndTime";
                appointmentMappings.Subject = "Subject";
                appointmentMappings.Description = "Description";
                appointmentMappings.Location = "Location";
                appointmentMappings.AllDay = "AllDay";
                appointmentMappings.Type = "EventType";
                appointmentMappings.RecurrenceInfo = "RecurrenceInfo";
                appointmentMappings.ReminderInfo = "ReminderInfo";
                appointmentMappings.Label = "Label";
                appointmentMappings.Status = "Status";
                appointmentMappings.ResourceId = "MedicId";
            }
            finally {
                storage.EndUpdate();
            }
        }
        public static void SetupCustomEventsMappings(BootstrapScheduler control) {
            ASPxSchedulerStorage storage = control.Storage;
            storage.BeginUpdate();
            try {
                ASPxResourceMappingInfo resourceMappings = storage.Resources.Mappings;
                resourceMappings.ResourceId = "ID";
                resourceMappings.Caption = "Caption";

                ASPxAppointmentMappingInfo appointmentMappings = storage.Appointments.Mappings;
                appointmentMappings.AppointmentId = "ID";
                appointmentMappings.Start = "StartTime";
                appointmentMappings.End = "EndTime";
                appointmentMappings.Subject = "Subject";
                appointmentMappings.AllDay = "AllDay";
                appointmentMappings.Description = "Description";
                appointmentMappings.Label = "Label";
                appointmentMappings.Location = "Location";
                appointmentMappings.RecurrenceInfo = "RecurrenceInfo";
                appointmentMappings.ReminderInfo = "ReminderInfo";
                appointmentMappings.ResourceId = "OwnerId";
                appointmentMappings.Status = "Status";
                appointmentMappings.Type = "EventType";
            }
            finally {
                storage.EndUpdate();
            }
        }
        public static void SetupLabels(BootstrapScheduler control) {
            var labels = control.Storage.Appointments.Labels;
            labels.Clear();
            labels.Add(0, "None", "bg-light", "text-dark");
            labels.Add(1, "Routine", "bg-primary", "text-white");
            labels.Add(2, "Follow-Up", "bg-success", "text-white");
            labels.Add(3, "Urgent", "bg-danger", "text-white");
            labels.Add(4, "Lab Testing", "bg-warning", "text-dark");
            labels.Add(5, "Service", "bg-secondary", "text-white");
        }
        public static void SetupStatuses(BootstrapScheduler control) {
            var statuses = control.Storage.Appointments.Statuses;
            statuses.Clear();
            statuses.Add(0, AppointmentStatusType.Custom, "NotSet",  "bg-white");
            statuses.Add(1, AppointmentStatusType.Custom, "Confirmed", "bg-success");
            statuses.Add(2, AppointmentStatusType.Custom, "Awaiting Confirmation", "bg-danger");
            statuses.Add(3, AppointmentStatusType.Custom, "Cancelled", "bg-secondary");
        }
        public static void ProvideRowInsertion(BootstrapScheduler control, DataSourceControl dataSource) {

            bool isDbDataSource = dataSource is EntityDataSource || dataSource is AccessDataSource;
            if(isDbDataSource) {
                SchedulerDbRowInsertionProvider provider = new SchedulerDbRowInsertionProvider();
                provider.ProvideRowInsertion(control, dataSource);
                return;
            }

            ObjectDataSource objectDataSource = dataSource as ObjectDataSource;
            if(objectDataSource != null) {
                SchedulerObjectDataSourceRowInsertionProvider provider = new SchedulerObjectDataSourceRowInsertionProvider();
                provider.ProvideRowInsertion(control, objectDataSource);
            }
        }
        public static void ProvideRowInsertion(BootstrapScheduler control, DevExpress.Web.DemoUtils.SchedulerDemoDataSource dataSource) {
            if(dataSource.IsSiteMode.Equals(DevExpress.Utils.DefaultBoolean.True)) {
                SchedulerDataSourceControlRowInsertionProvider provider = new SchedulerDataSourceControlRowInsertionProvider();
                provider.ProvideRowInsertion(control, dataSource);
            }
            else
                control.Storage.Appointments.AutoRetrieveId = true;
        }
        public static void EnsureOnlineVersionModificationLock(BootstrapScheduler control) {
            if(Utils.IsSiteMode) {
                SchedulerDemoOnlineRowModificationProvider provider = new SchedulerDemoOnlineRowModificationProvider();
                provider.ProvideModification(control);
            }
        }
        public static void EnsureOnlineVersionModificationLock(BootstrapScheduler control, SqlDataSource dataSource) {
            if(Utils.IsSiteMode) {
                SchedulerDemoOnlineRowModificationProvider provider = new SchedulerDemoOnlineRowModificationProvider();
                provider.ProvideModification(control, dataSource);
            }
        }
        public static SchedulerCustomEventList GenerateCustomEventList(ASPxSchedulerStorage Storage) {
            SchedulerCustomEventList eventList = new SchedulerCustomEventList();
            int count = Storage.Resources.Count;
            for(int i = 0; i < count; i++) {
                Resource resource = Storage.Resources[i];
                string subjPrefix = resource.Caption + "'s ";

                eventList.Add(CreateEvent(resource.Id, subjPrefix + "meeting", 2, 5));
                eventList.Add(CreateEvent(resource.Id, subjPrefix + "travel", 3, 6));
                eventList.Add(CreateEvent(resource.Id, subjPrefix + "phone call", 0, 10));
            }
            return eventList;
        }
        public static SchedulerCustomEventList GenerateCustomEventListByInterval(ASPxSchedulerStorage Storage, TimeOfDayInterval[] workTimes) {
            SchedulerCustomEventList eventList = GenerateCustomEventList(Storage);
            foreach(SchedulerCustomEvent evt in eventList) {
                TimeOfDayInterval workTime = workTimes[Int32.Parse(evt.OwnerId.ToString()) % workTimes.Length];
                int StartHour = workTime != null ? workTime.Start.Hours : 0;
                int EndHour = workTime != null ? workTime.End.Hours : 24;
                evt.StartTime = SchedulerDemoUtils.BaseDate + TimeSpan.FromHours(SchedulerDemoUtils.IndexProvider.Next(StartHour, EndHour - 2));
                evt.EndTime = evt.StartTime + TimeSpan.FromHours(SchedulerDemoUtils.IndexProvider.Next(1, EndHour - evt.StartTime.Hour));
            }
            return eventList;
        }
        public static SchedulerCustomEvent CreateEvent(object resourceId, string subject, int status, int label) {
            SchedulerCustomEvent customEvent = new SchedulerCustomEvent();
            customEvent.Subject = subject;
            customEvent.OwnerId = resourceId;
            int rangeInHours = 48;
            customEvent.StartTime = SchedulerDemoUtils.BaseDate + TimeSpan.FromHours(SchedulerDemoUtils.IndexProvider.Next(0, rangeInHours));
            customEvent.EndTime = customEvent.StartTime + TimeSpan.FromHours(SchedulerDemoUtils.IndexProvider.Next(0, rangeInHours / 8));
            customEvent.Status = status;
            customEvent.Label = label;
            customEvent.ID = "ev" + customEvent.GetHashCode();
            return customEvent;
        }
    }
    public class SchedulerDemoOnlineRowModificationProvider {
        public void ProvideModification(BootstrapScheduler control, SqlDataSource dataSource) {
            dataSource.Updating += OnSqlDataSourceModifying;
            dataSource.Inserting += OnSqlDataSourceModifying;
            dataSource.Deleting += OnSqlDataSourceModifying;
        }
        void OnSqlDataSourceModifying(object sender, SqlDataSourceCommandEventArgs e) {
            Utils.AssertNotReadOnlyText();
        }
        public void ProvideModification(BootstrapScheduler control) {
            control.AppointmentRowInserting += AppointmentRowChanging;
            control.AppointmentRowUpdating += AppointmentRowChanging;
            control.AppointmentRowDeleting += AppointmentRowChanging;
        }
        void AppointmentRowChanging(object sender, CancelEventArgs e) {
            Utils.AssertNotReadOnlyText();
        }
    }

    public class SchedulerDbRowInsertionProvider {
        List<int> lastInsertedIdList = new List<int>();

        void ProvideRowInsertionCore(BootstrapScheduler control) {
            control.AppointmentRowInserting += new ASPxSchedulerDataInsertingEventHandler(ControlOnAppointmentRowInserting);
            control.AppointmentRowInserted += new ASPxSchedulerDataInsertedEventHandler(ControlOnAppointmentRowInserted);
            control.AppointmentsInserted += new PersistentObjectsEventHandler(ControlOnAppointmentsInserted);
            control.AppointmentCollectionCleared += new EventHandler(OnControlAppointmentCollectionCleared);
        }

        public void ProvideRowInsertion(BootstrapScheduler control, DataSourceControl dataSource) {
            if(dataSource is AccessDataSource)
                (dataSource as AccessDataSource).Inserted += AppointmentsAccessDataSource_Inserted;
            if(dataSource is EntityDataSource)
                (dataSource as EntityDataSource).Inserted += AppointmentsEntityDataSource_Inserted;
            ProvideRowInsertionCore(control);
        }
        public void ProvideRowInsertion(BootstrapScheduler control, DevExpress.Web.DemoUtils.DemoDataSource dataSource) {
            dataSource.Inserted += AppointmentsAccessDataSource_Inserted;
            ProvideRowInsertionCore(control);
        }

        void OnControlAppointmentCollectionCleared(object sender, EventArgs e) {
            this.lastInsertedIdList.Clear();
        }

        void ControlOnAppointmentRowInserting(object sender, ASPxSchedulerDataInsertingEventArgs e) {
            // Autoincremented primary key case
            e.NewValues.Remove("ID");
        }
        void ControlOnAppointmentRowInserted(object sender, ASPxSchedulerDataInsertedEventArgs e) {
            // Autoincremented primary key case
            int count = this.lastInsertedIdList.Count;
            System.Diagnostics.Debug.Assert(count > 0);
            e.KeyFieldValue = this.lastInsertedIdList[count - 1];
        }
#pragma warning disable DX0024 // this sql command is safe
        void AppointmentsAccessDataSource_Inserted(object sender, SqlDataSourceStatusEventArgs e) {
            // Autoincremented primary key case
            OleDbConnection connection = (OleDbConnection)e.Command.Connection;
            using(OleDbCommand cmd = new OleDbCommand("SELECT @@IDENTITY", connection)) {
                this.lastInsertedIdList.Add((int)cmd.ExecuteScalar());
            }
        }
#pragma warning restore DX0024
        void AppointmentsEntityDataSource_Inserted(object sender, EntityDataSourceChangedEventArgs e) {
            this.lastInsertedIdList.Add((e.Entity as DevExpress.Web.Demos.MedicsSchedulingDb_MedicalAppointments).ID);
        }
        void ControlOnAppointmentsInserted(object sender, PersistentObjectsEventArgs e) {
            // Autoincremented primary key case
            int count = e.Objects.Count;
            System.Diagnostics.Debug.Assert(count == this.lastInsertedIdList.Count);
            ASPxSchedulerStorage storage = (ASPxSchedulerStorage)sender;
            for(int i = 0; i < count; i++) {
                Appointment apt = (Appointment)e.Objects[i];
                int appointmentId = this.lastInsertedIdList[i];
                storage.SetAppointmentId(apt, appointmentId);
            }

            this.lastInsertedIdList.Clear();
        }
    }
    public class SchedulerObjectDataSourceRowInsertionProvider {
        List<Object> lastInsertedIdList = new List<object>();

        public void ProvideRowInsertion(BootstrapScheduler control, ObjectDataSource dataSource) {
            control.AppointmentsInserted += new PersistentObjectsEventHandler(control_AppointmentsInserted);
            control.AppointmentCollectionCleared += new EventHandler(control_AppointmentCollectionCleared);
            dataSource.Inserted += new ObjectDataSourceStatusEventHandler(dataSource_Inserted);
        }

        void control_AppointmentCollectionCleared(object sender, EventArgs e) {
            this.lastInsertedIdList.Clear();
        }
        void dataSource_Inserted(object sender, ObjectDataSourceStatusEventArgs e) {
            this.lastInsertedIdList.Add(e.ReturnValue);
        }
        void control_AppointmentsInserted(object sender, PersistentObjectsEventArgs e) {
            ASPxSchedulerStorage storage = (ASPxSchedulerStorage)sender;
            int count = e.Objects.Count;
            System.Diagnostics.Debug.Assert(count == this.lastInsertedIdList.Count);
            for(int i = 0; i < count; i++) { //B184873
                Appointment apt = (Appointment)e.Objects[i];
                storage.SetAppointmentId(apt, this.lastInsertedIdList[i]);
            }
            this.lastInsertedIdList.Clear();
        }
    }
    public class SchedulerDataSourceControlRowInsertionProvider {
        List<Object> lastInsertedIdList = new List<object>();

        public void ProvideRowInsertion(BootstrapScheduler control, DevExpress.Web.DemoUtils.SchedulerDemoDataSource dataSource) {
            control.AppointmentRowInserting += new ASPxSchedulerDataInsertingEventHandler(ControlOnAppointmentRowInserting);
            control.AppointmentRowInserted += new ASPxSchedulerDataInsertedEventHandler(ControlOnAppointmentRowInserted);
            control.AppointmentsInserted += new PersistentObjectsEventHandler(control_AppointmentsInserted);
            control.AppointmentCollectionCleared += new EventHandler(control_AppointmentCollectionCleared);
        }

        void control_AppointmentCollectionCleared(object sender, EventArgs e) {
            this.lastInsertedIdList.Clear();
        }
        void ControlOnAppointmentRowInserting(object sender, ASPxSchedulerDataInsertingEventArgs e) {
            this.lastInsertedIdList.Add(e.GetHashCode());
        }
        void ControlOnAppointmentRowInserted(object sender, ASPxSchedulerDataInsertedEventArgs e) {
            e.KeyFieldValue = this.lastInsertedIdList[this.lastInsertedIdList.Count - 1];
        }
        void control_AppointmentsInserted(object sender, PersistentObjectsEventArgs e) {
            ASPxSchedulerStorage storage = (ASPxSchedulerStorage)sender;
            int count = e.Objects.Count;
            System.Diagnostics.Debug.Assert(count == this.lastInsertedIdList.Count);
            for(int i = 0; i < count; i++) {
                Appointment apt = (Appointment)e.Objects[i];
                storage.SetAppointmentId(apt, this.lastInsertedIdList[i]);
            }
            this.lastInsertedIdList.Clear();
        }
    }
}
