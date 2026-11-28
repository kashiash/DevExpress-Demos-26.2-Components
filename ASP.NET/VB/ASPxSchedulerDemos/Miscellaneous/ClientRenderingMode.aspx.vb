Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_ClientRenderingMode
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            cbEnableClientRender.Theme = DemoHelper.Instance.Theme
            FormLayout.Theme = DemoHelper.Instance.Theme
            CommandNameLabel.Theme = DemoHelper.Instance.Theme
            TimeLabel.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, DemoScheduler)
            DataHelper.SetupDefaultMappings(DemoScheduler)
            DataHelper.ProvideRowInsertion(DemoScheduler, AppointmentDataSource)
            DataHelper.SetupStatuses(DemoScheduler)
            DataHelper.SetupLabels(DemoScheduler)
            If Not IsPostBack Then
                cbEnableClientRender.Checked = DemoScheduler.EnableClientRender
            Else
                DemoScheduler.EnableClientRender = cbEnableClientRender.Checked
            End If
            DemoScheduler.DataBind()

        End Sub
    End Class
End Namespace
