Imports System
Imports System.Data
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Linq
Imports DevExpress.Web.Demos
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_ResourceHeaderLayout
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 340, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, DemoScheduler)
            SchedulerDemoUtils.ApplyWorkTime(Me, DemoScheduler)
            DataHelper.SetupDefaultMappings(DemoScheduler.Storage, True)
            DataHelper.ProvideRowInsertion(DemoScheduler, AppointmentDataSource)
            DataHelper.SetupStatuses(DemoScheduler)
            DataHelper.SetupLabels(DemoScheduler)
            If Not IsPostBack Then
                cbRotateCaption.Checked = DemoScheduler.OptionsView.ResourceHeaders.RotateCaption
                cbShowCaption.Checked = DemoScheduler.OptionsView.ResourceHeaders.ShowCaption
                cbResourceColorFillArea.Value = CInt((DemoScheduler.OptionsView.ResourceColorFillArea))
                cbImageAlign.Value = CInt((DemoScheduler.OptionsView.ResourceHeaders.ImageAlign))
            Else
                DemoScheduler.OptionsView.ResourceHeaders.RotateCaption = cbRotateCaption.Checked
                DemoScheduler.OptionsView.ResourceHeaders.ShowCaption = cbShowCaption.Checked
                DemoScheduler.OptionsView.ResourceHeaders.ImageAlign = CType(CInt((cbImageAlign.Value)), HeaderImageAlign)
                DemoScheduler.OptionsView.ResourceColorFillArea = CType(CInt((cbResourceColorFillArea.Value)), ResourceColorFillArea)
            End If
            DemoScheduler.DataBind()
        End Sub
    End Class
End Namespace
