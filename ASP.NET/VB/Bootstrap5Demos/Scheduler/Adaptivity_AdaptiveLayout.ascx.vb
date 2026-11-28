Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Adaptivity_AdaptiveLayout
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Page, SchedulerAdaptiveLayout)
            SchedulerDemoUtils.ApplyWorkTime(Page, SchedulerAdaptiveLayout)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAdaptiveLayout)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAdaptiveLayout, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerAdaptiveLayout)
            SchedulerDataHelper.SetupLabels(SchedulerAdaptiveLayout)
            SchedulerAdaptiveLayout.DataBind()
        End Sub
    End Class
End Namespace
