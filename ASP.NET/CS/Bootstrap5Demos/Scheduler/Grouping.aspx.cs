using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Grouping : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerGroupByDate);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerGroupByDate);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerGroupByDate);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerGroupByDate, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerGroupByDate);
            SchedulerDataHelper.SetupLabels(SchedulerGroupByDate);
            if(!IsPostBack)
                SchedulerGroupByDate.DayView.FirstVisibleResourceIndex = 2;
            SchedulerGroupByDate.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerGroupByResource);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerGroupByResource);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerGroupByResource);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerGroupByResource, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerGroupByResource);
            SchedulerDataHelper.SetupLabels(SchedulerGroupByResource);
            if(!IsPostBack) {
                SchedulerGroupByResource.DayView.FirstVisibleResourceIndex = 2;
                SchedulerGroupByResource.WorkWeekView.FirstVisibleResourceIndex = 2;
            }
            SchedulerGroupByResource.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerNoGrouping);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerNoGrouping);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerNoGrouping);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerNoGrouping, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerNoGrouping);
            SchedulerDataHelper.SetupLabels(SchedulerNoGrouping);
            SchedulerNoGrouping.DataBind();
        }
    }
}
