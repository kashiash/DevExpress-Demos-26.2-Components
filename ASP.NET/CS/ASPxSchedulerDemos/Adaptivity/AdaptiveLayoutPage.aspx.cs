using System;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;
using Microsoft.AspNet.EntityDataSource;

namespace DevExpress.Web.Demos {
    public partial class ViewTypes_AdaptiveLayoutPage : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.OptionsToolTips.ShowSelectionToolTip = false;
            ASPxScheduler1.DataBind();
        }
    }
}
