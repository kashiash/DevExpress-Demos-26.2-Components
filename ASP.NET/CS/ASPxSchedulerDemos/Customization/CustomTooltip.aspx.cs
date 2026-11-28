using System;
using System.Web.UI;
using DevExpress.Web.ASPxScheduler.Internal;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Customization_CustomTooltip : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            chkEnableSelectionToolTip.Theme = DemoHelper.Instance.Theme;
            chkEnableAppointmentToolTip.Theme = DemoHelper.Instance.Theme;
            chkEnableAppointmentDragToolTip.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.OptionsToolTips.ShowSelectionToolTip = true;
            ASPxScheduler1.DataBind();
        }

        protected void OnSchedulerBeforeExecuteCallbackCommand(object sender, DevExpress.Web.ASPxScheduler.SchedulerCallbackCommandEventArgs e) {
            if(e.CommandId == "EnableToolTipCallback") {
                e.Command = new EnableToolTipCallback(ASPxScheduler1);
            }
        }
    }
    public class EnableToolTipCallback : SchedulerCallbackCommand {
        public EnableToolTipCallback(DevExpress.Web.ASPxScheduler.ASPxScheduler control)
            : base(control) {
        }
        public override void Execute(string parameters) {
            base.Execute(parameters);
            string[] args = parameters.Split(new char[] { '=' });
            if(args[0] == "selection") {
                if(args[1] == "false")
                    Control.OptionsToolTips.ShowSelectionToolTip = false;
                else if(args[1] == "true")
                    Control.OptionsToolTips.ShowSelectionToolTip = true;
            } else if(args[0] == "appointment") {
                if(args[1] == "false")
                    Control.OptionsToolTips.ShowAppointmentToolTip = false;
                else if(args[1] == "true")
                    Control.OptionsToolTips.ShowAppointmentToolTip = true;
            } else if(args[0] == "drag") {
                if(args[1] == "false")
                    Control.OptionsToolTips.ShowAppointmentDragToolTip = false;
                else if(args[1] == "true")
                    Control.OptionsToolTips.ShowAppointmentDragToolTip = true;
            }
            Control.ApplyChanges(ASPxSchedulerChangeAction.All);
        }

        public override string Id {
            get { return "EnableToolTipCallback"; }
        }

        protected override void ParseParameters(string parameters) {
            //do nothing
        }

        protected override void ExecuteCore() {
            //do nothing
        }
    }
}
