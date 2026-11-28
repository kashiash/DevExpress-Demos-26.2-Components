using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class DefaultDataSources : System.Web.UI.UserControl {
        bool initAppointments = true;
        string uniqueSessionPrefix = String.Empty;
        bool resourceSharing = false;

        public bool InitAppointments { get { return initAppointments; } set { initAppointments = value; } }
        public string UniqueSessionPrefix { get { return uniqueSessionPrefix; } set { uniqueSessionPrefix = value; } }
        string CustomEventsSessionName { get { return UniqueSessionPrefix + "CustomEvents"; } }
        string CustomResourcesSessionName { get { return UniqueSessionPrefix + "CustomResources"; } }
        public bool ResourceSharing { get { return resourceSharing; } set { resourceSharing = value; } }

        public DataSourceControl AppointmentDataSource {
            get { return temporaryAppointmentDataSource; }
        }
        public DataSourceControl ResourceDataSource {
            get { return temporaryResourceDataSource; }
        }

        public void AttachTo(BootstrapScheduler control, bool skipResourses = false) {
            if(!skipResourses)
                control.ResourceDataSource = this.ResourceDataSource;
            control.AppointmentDataSource = this.AppointmentDataSource;
            control.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e) {
        }

        protected void temporaryAppointmentDataSource_ObjectCreated(object sender, ObjectDataSourceEventArgs e) {
            SchedulerCustomEventList events = GetCustomEvents();
            e.ObjectInstance = new SchedulerCustomEventDataSource(events);
        }
        protected void temporaryResourceDataSource_ObjectCreated(object sender, ObjectDataSourceEventArgs e) {
            SchedulerCustomResourceList resources = GetCustomResources();
            e.ObjectInstance = new SchedulerCustomResourceDataSource(resources);
        }
        public SchedulerCustomEventList GetCustomEvents() {
            SchedulerCustomEventList events = Session[CustomEventsSessionName] as SchedulerCustomEventList;
            if(events != null)
                return events;

            events = InitAppointments ? SchedulerDemoUtils.CreateCustomEvents(ResourceSharing) : new SchedulerCustomEventList();
            Session[CustomEventsSessionName] = events;
            return events;
        }
        protected SchedulerCustomResourceList GetCustomResources() {
            SchedulerCustomResourceList resources = Session[CustomResourcesSessionName] as SchedulerCustomResourceList;
            if(resources != null)
                return resources;

            resources = SchedulerDemoUtils.CreateCustomResurces();
            Session[CustomResourcesSessionName] = resources;
            return resources;
        }
    }
}
