Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_CustomAppointmentForm
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            PrepareAppointmentDialog()
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.DataBind()
        End Sub

        Private Sub PrepareAppointmentDialog()
            Dim dialog = ASPxScheduler1.OptionsForms.DialogLayoutSettings.AppointmentDialog
            dialog.ViewModel = New CustomAppointmentEditDialogViewModel(ASPxScheduler1)
            dialog.GenerateDefaultLayoutElements()

            dialog.FindLayoutElement("ResourceIds").ColSpan = 1
            dialog.InsertAfter(dialog.LayoutElements.CreateField(Function(m As CustomAppointmentEditDialogViewModel) m.Phone), dialog.FindLayoutElement("ResourceIds"))
            dialog.ViewModel.PrepareControlFor(Of CustomAppointmentEditDialogViewModel, String, ASPxTextBox)(Function(m) m.Phone, AddressOf PrepareResourceDetailPhone)
        End Sub
        Private Sub PrepareResourceDetailPhone(ByVal ctrl As ASPxTextBox)
            ctrl.ReadOnly = True
        End Sub
    End Class

End Namespace
