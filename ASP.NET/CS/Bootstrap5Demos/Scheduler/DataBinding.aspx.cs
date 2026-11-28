using System;
using DevExpress.Web.ASPxScheduler;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_DataBinding : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentsDataBinding, AppointmentDataBindingDataSource);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerStatusesAndLabels, efAppointmentStatusesAndLabelsDataSource);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerRecurenceInfo, AppointmentSchedulerRecurenceInfoDataSource);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourcesDataBinding, AppointmentResourcesDataBindingDataSource);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFetchAppointments, AppointmentFetchAppointmentsDataSource);
        }
    }

}
