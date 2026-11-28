Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_FormsVisibility
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            rbVisibility.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.DataBind()

            ApplyOptions()
        End Sub
        Private Sub ApplyOptions()
            Dim options As ASPxSchedulerOptionsForms = ASPxScheduler1.OptionsForms
            options.BeginUpdate()
            Try
                Dim value As SchedulerFormVisibility = CType(rbVisibility.Value, SchedulerFormVisibility)
                options.AppointmentFormVisibility = value
                options.GotoDateFormVisibility = value
            Finally
                options.EndUpdate()
            End Try
        End Sub
    End Class
End Namespace
