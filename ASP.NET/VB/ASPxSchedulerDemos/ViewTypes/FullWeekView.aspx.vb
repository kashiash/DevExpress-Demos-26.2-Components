Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports DevExpress.XtraScheduler
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_FullWeekView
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
                Dim fullWeekView As DevExpress.Web.ASPxScheduler.FullWeekView = ASPxScheduler1.FullWeekView

                fullWeekView.ShowWorkTimeOnly = chkShowWorkTimeOnly.Checked
                fullWeekView.ShowAllDayArea = chkShowAllDayArea.Checked
                fullWeekView.ShowDayHeaders = chkShowDayHeaders.Checked

                fullWeekView.AppointmentDisplayOptions.SnapToCellsMode = CType(cbSnapToCellsMode.Value, AppointmentSnapToCellsMode)
                fullWeekView.AppointmentDisplayOptions.StartTimeVisibility = CType(cbStartTimeVisibility.Value, AppointmentTimeVisibility)
                fullWeekView.AppointmentDisplayOptions.EndTimeVisibility = CType(cbEndTimeVisibility.Value, AppointmentTimeVisibility)
                fullWeekView.AppointmentDisplayOptions.ShowRecurrence = cbShowRecurrence.Checked

            Finally
                ASPxScheduler1.EndUpdate()
            End Try
            ApplyCommonOptions()
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged)
        End Sub

        Private Sub ApplyCommonOptions()
            ASPxScheduler1.OptionsBehavior.HighlightSelectionHeaders = HighlightSelectionCheckBox.Checked
            ASPxScheduler1.OptionsView.AppointmentSelectionAppearanceMode = CType(SelectionAppearanceModeComboBox.Value, AppointmentSelectionAppearanceMode)
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = CType(DatesHighlightModeComboBox.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
