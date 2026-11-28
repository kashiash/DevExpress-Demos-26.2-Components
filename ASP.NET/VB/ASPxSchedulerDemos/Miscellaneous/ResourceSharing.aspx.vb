Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_ResourceSharing
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            DataHelper.SetupCustomEventsMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, DataSource1.AppointmentDataSource)
            DataSource1.AttachTo(ASPxScheduler1)
        End Sub
    End Class
End Namespace
