Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_TimelineView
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
                Dim timelineView As DevExpress.Web.ASPxScheduler.TimelineView = ASPxScheduler1.TimelineView
                Dim aptOptions As AppointmentDisplayOptions = timelineView.AppointmentDisplayOptions
                aptOptions.SnapToCellsMode = CType(cbSnapToCellsMode.Value, AppointmentSnapToCellsMode)
                aptOptions.AppointmentAutoHeight = chkAutoHeight.Checked
                aptOptions.AppointmentHeight = CInt((cbAppointmentHeight.Value))
                timelineView.IntervalCount = CInt((cbIntervalCount.Value))
                timelineView.DisplayedIntervalCount = CInt((cbVisibleIntervalCount.Value))
                timelineView.TimeIndicatorDisplayOptions.Visibility = CType(cbTimeIndicatorVisibility.Value, TimeIndicatorVisibility)
            Finally
                ASPxScheduler1.EndUpdate()
            End Try
            ApplyCommonOptions()
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged Or ASPxSchedulerChangeAction.RenderAppointments)
        End Sub

        Private Sub ApplyCommonOptions()
            ASPxScheduler1.OptionsView.AppointmentSelectionAppearanceMode = CType(SelectionAppearanceModeComboBox.Value, AppointmentSelectionAppearanceMode)
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = CType(DatesHighlightModeComboBox.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
