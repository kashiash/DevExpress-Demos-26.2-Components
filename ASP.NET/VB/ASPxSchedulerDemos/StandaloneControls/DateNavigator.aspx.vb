Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxScheduler.Internal.Implementations

Namespace DevExpress.Web.Demos
    Partial Public Class StandaloneControls_DateNavigator
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            chkShowWeekNumbers.Theme = DemoHelper.Instance.Theme
            chkShowTodayButton.Theme = DemoHelper.Instance.Theme
            DataHelper.SetupDefaultMappings(ASPxSchedulerStorageControl1.Storage)
            DataHelper.SetupDefaultMappings(ASPxScheduler1.Storage)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)

            PrepareDateNavigatorProperties()
        End Sub
        Private Sub PrepareDateNavigatorProperties()
            Dim props As DateNavigatorProperties = ASPxDateNavigator1.Properties
            props.ShowTodayButton = chkShowTodayButton.Checked
            props.ShowWeekNumbers = chkShowWeekNumbers.Checked
            props.AppointmentDatesHighlightMode = CType(cbAppointmentDatesHighlightMode.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
