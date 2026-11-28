using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.XtraScheduler;

namespace DevExpress.Web.Demos {
    public partial class StandaloneControls_ResourceNavigator : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 370,
                RightBlockWidth = 420,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            chShowResourceColor.Theme = DemoHelper.Instance.Theme;
            chShowExpandButton.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            ApplySchedulerSettings();
            ApplySettingsTokens(ASPxScheduler1.ResourceNavigator.SettingsTokens);
            ApplySettingsTokens(ASPxResourceNavigator1.Properties.SettingsTokens);

            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.DataBind();
        }

        void ApplySettingsTokens(ResourceNavigatorTokensProperties SettingsTokens) {
            SettingsTokens.ShowResourceColor = chShowResourceColor.Checked;
            SettingsTokens.ShowExpandButton= chShowExpandButton.Checked;
        }
        void ApplySchedulerSettings() {
            ASPxScheduler1.ResourceNavigator.Visibility = (ResourceNavigatorVisibility)cbVisibility.Value;
            ASPxScheduler1.ResourceNavigator.Mode = (ResourceNavigatorMode)cbMode.Value;
            ASPxResourceNavigator1.Properties.Mode = (ResourceNavigatorMode)cbMode.Value;
        }
    }
}
