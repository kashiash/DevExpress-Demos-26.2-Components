Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler.Internal
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_CustomTooltip
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            chkEnableSelectionToolTip.Theme = DemoHelper.Instance.Theme
            chkEnableAppointmentToolTip.Theme = DemoHelper.Instance.Theme
            chkEnableAppointmentDragToolTip.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.OptionsToolTips.ShowSelectionToolTip = True
            ASPxScheduler1.DataBind()
        End Sub

        Protected Sub OnSchedulerBeforeExecuteCallbackCommand(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxScheduler.SchedulerCallbackCommandEventArgs)
            If e.CommandId = "EnableToolTipCallback" Then
                e.Command = New EnableToolTipCallback(ASPxScheduler1)
            End If
        End Sub
    End Class
    Public Class EnableToolTipCallback
        Inherits SchedulerCallbackCommand

        Public Sub New(ByVal control As DevExpress.Web.ASPxScheduler.ASPxScheduler)
            MyBase.New(control)
        End Sub
        Public Overrides Sub Execute(ByVal parameters As String)
            MyBase.Execute(parameters)
            Dim args() As String = parameters.Split(New Char() { "="c })
            If args(0) = "selection" Then
                If args(1) = "false" Then
                    Control.OptionsToolTips.ShowSelectionToolTip = False
                ElseIf args(1) = "true" Then
                    Control.OptionsToolTips.ShowSelectionToolTip = True
                End If
            ElseIf args(0) = "appointment" Then
                If args(1) = "false" Then
                    Control.OptionsToolTips.ShowAppointmentToolTip = False
                ElseIf args(1) = "true" Then
                    Control.OptionsToolTips.ShowAppointmentToolTip = True
                End If
            ElseIf args(0) = "drag" Then
                If args(1) = "false" Then
                    Control.OptionsToolTips.ShowAppointmentDragToolTip = False
                ElseIf args(1) = "true" Then
                    Control.OptionsToolTips.ShowAppointmentDragToolTip = True
                End If
            End If
            Control.ApplyChanges(ASPxSchedulerChangeAction.All)
        End Sub

        Public Overrides ReadOnly Property Id() As String
            Get
                Return "EnableToolTipCallback"
            End Get
        End Property

        Protected Overrides Sub ParseParameters(ByVal parameters As String)
            'do nothing
        End Sub

        Protected Overrides Sub ExecuteCore()
            'do nothing
        End Sub
    End Class
End Namespace
