Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Linq
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler

Namespace DevExpress.Web.Demos
    Public Class DataSourceControlRowInsertionProvider
        Private lastInsertedIdList As New List(Of Object)()

        Public Sub ProvideRowInsertion(ByVal control As ASPxScheduler.ASPxScheduler, ByVal dataSource As DevExpress.Web.DemoUtils.SchedulerDemoDataSource)
            AddHandler control.AppointmentRowInserting, AddressOf ControlOnAppointmentRowInserting
            AddHandler control.AppointmentRowInserted, AddressOf ControlOnAppointmentRowInserted
            AddHandler control.AppointmentsInserted, AddressOf control_AppointmentsInserted
            AddHandler control.AppointmentCollectionCleared, AddressOf control_AppointmentCollectionCleared
        End Sub

        Private Sub control_AppointmentCollectionCleared(ByVal sender As Object, ByVal e As EventArgs)
            Me.lastInsertedIdList.Clear()
        End Sub
        Private Sub ControlOnAppointmentRowInserting(ByVal sender As Object, ByVal e As ASPxSchedulerDataInsertingEventArgs)
            Me.lastInsertedIdList.Add(e.GetHashCode())
        End Sub
        Private Sub ControlOnAppointmentRowInserted(ByVal sender As Object, ByVal e As ASPxSchedulerDataInsertedEventArgs)
            e.KeyFieldValue = Me.lastInsertedIdList(Me.lastInsertedIdList.Count - 1)
        End Sub
        Private Sub control_AppointmentsInserted(ByVal sender As Object, ByVal e As PersistentObjectsEventArgs)
            Dim storage As ASPxSchedulerStorage = DirectCast(sender, ASPxSchedulerStorage)
            Dim count As Integer = e.Objects.Count
            System.Diagnostics.Debug.Assert(count = Me.lastInsertedIdList.Count)
            For i As Integer = 0 To count - 1
                Dim apt As Appointment = CType(e.Objects(i), Appointment)
                storage.SetAppointmentId(apt, Me.lastInsertedIdList(i))
            Next i
            Me.lastInsertedIdList.Clear()
        End Sub
    End Class
End Namespace
