using System;
using DevExpress.Web;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Miscellaneous_EndUserRestrictions : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 270,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            rbGroupType.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.DataBind();

            ApplyUserRestrictions();
        }

        void ApplyUserRestrictions() {
            ASPxScheduler1.BeginUpdate();
            try {
                SchedulerOptionsCustomization options = ASPxScheduler1.OptionsCustomization;
                options.AllowAppointmentConflicts = chkAllowConflicts.Checked ? AppointmentConflictsMode.Allowed : AppointmentConflictsMode.Forbidden;
                options.AllowAppointmentCopy = ToUsedAppointmentType(chkAllowCopy);
                options.AllowAppointmentCreate = ToUsedAppointmentType(chkAllowCreate);
                options.AllowAppointmentDelete = ToUsedAppointmentType(chkAllowDelete);
                options.AllowAppointmentDrag = ToUsedAppointmentType(chkAllowDrag);
                options.AllowAppointmentDragBetweenResources = ToUsedAppointmentType(chkAllowDragBetweenResources);
                options.AllowAppointmentEdit = ToUsedAppointmentType(chkAllowEdit);
                options.AllowInplaceEditor = ToUsedAppointmentType(chkAllowInplaceEditor);
                options.AllowAppointmentMultiSelect = chkAllowMultiSelect.Checked;
                options.AllowAppointmentResize = ToUsedAppointmentType(chkAllowResize);
            } finally {
                ASPxScheduler1.EndUpdate();
            }
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.RenderViewMenu);
        }

        UsedAppointmentType ToUsedAppointmentType(ASPxCheckBox chk) {
            return chk.Checked ? UsedAppointmentType.All : UsedAppointmentType.None;
        }
    }
}
