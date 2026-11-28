Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports Microsoft.AspNet.EntityDataSource
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_AgendaView
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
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
                ASPxScheduler1.AgendaView.DayCount = CInt((cbDayCount.Value))
                ASPxScheduler1.AgendaView.AllowFixedDayHeaders = cbAllowFixedDayHeaders.Checked
                ASPxScheduler1.AgendaView.DayHeaderOrientation = CType(cbDayHeaderOrientation.Value, AgendaDayHeaderOrientation)

                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowTime = cbShowTime.Checked
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowResource = cbShowResource.Checked
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowLabel = cbShowLabel.Checked
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.ShowRecurrence = cbShowRecurrence.Checked
                ASPxScheduler1.AgendaView.AppointmentDisplayOptions.StatusDisplayType = CType(cbAppointmentStatus.Value, AppointmentStatusDisplayType)
            Finally
                ASPxScheduler1.EndUpdate()
            End Try
            ApplyCommonOptions()
            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged)
        End Sub

        Private Sub ApplyCommonOptions()
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = CType(DatesHighlightModeComboBox.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
