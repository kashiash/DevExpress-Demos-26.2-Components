Imports DevExpress.Web
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.ASPxScheduler.Dialogs
Imports DevExpress.Web.ASPxScheduler.Internal
Imports DevExpress.XtraScheduler
Imports System.Linq
Imports System.Collections.Generic

Namespace DevExpress.Web.Demos
    Public Class CustomAppointmentEditDialogViewModel
        Inherits AppointmentEditDialogViewModel

        Public Sub New(ByVal scheduler As DevExpress.Web.ASPxScheduler.ASPxScheduler)
            MyBase.New()
            Me.Scheduler = scheduler
        End Sub

        <DialogFieldViewSettings(Caption := "Phone")>
        Public Property Phone() As String

        <DialogFieldViewSettings(Caption := "Doctor", EditorType := DialogFieldEditorType.ComboBox)>
        Public Overrides ReadOnly Property ResourceIds() As List(Of Object)
            Get
                Return MyBase.ResourceIds
            End Get
        End Property

        <DialogFieldViewSettings(Caption := "Department", EditorType := DialogFieldEditorType.ComboBox)>
        Public Overrides Property Location() As String
            Get
                Return MyBase.Location
            End Get
            Set(ByVal value As String)
                MyBase.Location = value
            End Set
        End Property

        Private privateScheduler As DevExpress.Web.ASPxScheduler.ASPxScheduler
        Protected Property Scheduler() As DevExpress.Web.ASPxScheduler.ASPxScheduler
            Get
                Return privateScheduler
            End Get
            Private Set(ByVal value As DevExpress.Web.ASPxScheduler.ASPxScheduler)
                privateScheduler = value
            End Set
        End Property

        Public Overrides Sub Load(ByVal appointmentController As AppointmentFormController)
            MyBase.Load(appointmentController)

            SetDataItemsFor(Function(m) m.Location, AddressOf PopulateLocations)

            UpdateResourceRelatedProperties()
            TrackPropertyChangeFor(Function(m As CustomAppointmentEditDialogViewModel) m.ResourceIds, AddressOf UpdateResourceRelatedProperties)
        End Sub
        Private Sub PopulateLocations(ByVal addDataItemDelegate As AddDataItemMethod(Of String))
            addDataItemDelegate("Hospital", "Hospital")
            addDataItemDelegate("Surgery", "Surgery")
            addDataItemDelegate("Urgent Care", "Urgent Care")
            addDataItemDelegate("Pharmacy", "Pharmacy")
        End Sub
        Private Sub UpdateResourceRelatedProperties()
            If ResourceIds.Any() Then
                Dim resource As Resource = Scheduler.Storage.Resources.GetResourceById(ResourceIds.First())
                Phone = TryCast(resource.CustomFields("Phone"), String)
            End If
        End Sub
        Public Overrides Sub SetDialogElementStateConditions()
            MyBase.SetDialogElementStateConditions()
            SetItemVisibilityCondition(Function(m) m.Description, False)
        End Sub
    End Class
End Namespace
