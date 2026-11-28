Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Grouping
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerGroupByDate)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerGroupByDate)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerGroupByDate)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerGroupByDate, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerGroupByDate)
            SchedulerDataHelper.SetupLabels(SchedulerGroupByDate)
            If Not IsPostBack Then
                SchedulerGroupByDate.DayView.FirstVisibleResourceIndex = 2
            End If
            SchedulerGroupByDate.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerGroupByResource)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerGroupByResource)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerGroupByResource)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerGroupByResource, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerGroupByResource)
            SchedulerDataHelper.SetupLabels(SchedulerGroupByResource)
            If Not IsPostBack Then
                SchedulerGroupByResource.DayView.FirstVisibleResourceIndex = 2
                SchedulerGroupByResource.WorkWeekView.FirstVisibleResourceIndex = 2
            End If
            SchedulerGroupByResource.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerNoGrouping)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerNoGrouping)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerNoGrouping)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerNoGrouping, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerNoGrouping)
            SchedulerDataHelper.SetupLabels(SchedulerNoGrouping)
            SchedulerNoGrouping.DataBind()
        End Sub
    End Class
End Namespace
