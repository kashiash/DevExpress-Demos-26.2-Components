using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_StandAloneControls : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerDateNavigator);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerDateNavigator);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDateNavigator);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDateNavigator, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerDateNavigator);
            SchedulerDataHelper.SetupLabels(SchedulerDateNavigator);
            SchedulerDateNavigator.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerResourceNavigator);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerResourceNavigator);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerResourceNavigator);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceNavigator, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerResourceNavigator);
            SchedulerDataHelper.SetupLabels(SchedulerResourceNavigator);
            SchedulerResourceNavigator.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerViewNavigator);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerViewNavigator);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerViewNavigator);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerViewNavigator, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerViewNavigator);
            SchedulerDataHelper.SetupLabels(SchedulerViewNavigator);
            SchedulerViewNavigator.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerViewSelector);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerViewSelector);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerViewSelector);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerViewSelector, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerViewSelector);
            SchedulerDataHelper.SetupLabels(SchedulerViewSelector);
            SchedulerViewSelector.DataBind();
        }
    }
}
