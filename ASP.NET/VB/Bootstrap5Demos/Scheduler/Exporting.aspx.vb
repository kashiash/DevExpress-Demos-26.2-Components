Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Exporting
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerExport)
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerExport)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerExport, DataSourceExport.AppointmentDataSource)
            DataSourceExport.AttachTo(SchedulerExport)
            SchedulerExport.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerImport)
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerImport)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerImport, DataSourceImport.AppointmentDataSource)
            DataSourceImport.AttachTo(SchedulerImport)
            SchedulerImport.DataBind()
        End Sub
    End Class
End Namespace
