Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.XtraScheduler

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_WeekView
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ApplyOptions()
            ASPxScheduler1.DataBind()
        End Sub

        Private Sub ApplyOptions()
            ASPxScheduler1.BeginUpdate()
            Try
                Dim weekView As DevExpress.Web.ASPxScheduler.WeekView = ASPxScheduler1.WeekView

                weekView.AppointmentDisplayOptions.StartTimeVisibility = CType(cbStartTimeVisibility.Value, AppointmentTimeVisibility)
                weekView.AppointmentDisplayOptions.EndTimeVisibility = CType(cbEndTimeVisibility.Value, AppointmentTimeVisibility)
                weekView.AppointmentDisplayOptions.ShowRecurrence = cbShowRecurrence.Checked
            Finally
                ASPxScheduler1.EndUpdate()
            End Try
            ApplyCommonOptions()
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged)
        End Sub

        Private Sub ApplyCommonOptions()
            ASPxScheduler1.OptionsView.AppointmentSelectionAppearanceMode = CType(SelectionAppearanceModeComboBox.Value, AppointmentSelectionAppearanceMode)
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = CType(DatesHighlightModeComboBox.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
