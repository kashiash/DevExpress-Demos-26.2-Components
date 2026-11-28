using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;

namespace DevExpress.Web.Demos {
    public class DataSourceControlRowInsertionProvider {
        List<Object> lastInsertedIdList = new List<object>();

        public void ProvideRowInsertion(ASPxScheduler.ASPxScheduler control, DevExpress.Web.DemoUtils.SchedulerDemoDataSource dataSource) {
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
