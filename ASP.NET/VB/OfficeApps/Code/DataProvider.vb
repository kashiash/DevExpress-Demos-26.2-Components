Imports OfficeApps.Model
Imports System
Imports System.Linq

Namespace DevExpress.Web.Demos
    Public MustInherit Class DataProvider
        Implements IDisposable

        Public Sub New()
        End Sub

        Public MustOverride ReadOnly Property Messages() As IQueryable(Of Message)
        Public MustOverride ReadOnly Property Contacts() As IQueryable(Of Contact)
        Public MustOverride ReadOnly Property Appointments() As IQueryable(Of Appointment)
        Public MustOverride ReadOnly Property Calendars() As IQueryable(Of Calendar)
        Public MustOverride ReadOnly Property Documents() As IQueryable(Of DocumentItem)
        Public MustOverride ReadOnly Property DocumentBinaryContentItems() As IQueryable(Of DocumentBinaryContentItem)

        Public MustOverride Sub AddMessage(ByVal message As Message)
        Public MustOverride Sub UpdateMessage(ByVal message As Message)

        Public MustOverride Sub AddContact(ByVal contact As Contact)
        Public MustOverride Sub UpdateContact(ByVal contact As Contact)
        Public MustOverride Sub DeleteContact(ByVal contact As Contact)

        Public MustOverride Sub AddDocumentItem(ByVal documentItem As DocumentItem)
        Public MustOverride Sub DeleteDocumentItem(ByVal documentItem As DocumentItem)
        Public MustOverride Sub UpdateDocumentItem(ByVal documentItem As DocumentItem)

        Public MustOverride Sub AddDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)
        Public MustOverride Sub DeleteDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)

        Public Overridable Function CreateDocumentBinaryContentItem() As DocumentBinaryContentItem
            Return New DocumentBinaryContentItem()
        End Function

        Private Property UpdateLocker() As Integer

        Public Event DataChanged As EventHandler

        Public ReadOnly Property IsUpdateLocked() As Boolean
            Get
                Return UpdateLocker > 0
            End Get
        End Property
        Public Sub BeginUpdate()
            UpdateLocker += 1
        End Sub
        Public Sub EndUpdate()
            UpdateLocker -= 1
            If Not IsUpdateLocked Then
                SaveChanges()
            End If
        End Sub

        Public Overridable Sub SaveChanges()
            If Not IsUpdateLocked Then
                RaiseEvent DataChanged(Me, EventArgs.Empty)
            End If
        End Sub

        Public Overridable Sub Dispose()
        End Sub
        Private Sub IDisposable_Dispose() Implements IDisposable.Dispose
            Dispose()
        End Sub
    End Class

    Public Class DBDataProvider
        Inherits DataProvider

        Public Shared Function CreateDBContext() As OfficeAppsDb
            Return New OfficeAppsDb()
        End Function

        Public Sub New()
            MyBase.New()
            DbContext = CreateDBContext()
        End Sub

        Private privateDbContext As OfficeAppsDb
        Public Property DbContext() As OfficeAppsDb
            Get
                Return privateDbContext
            End Get
            Private Set(ByVal value As OfficeAppsDb)
                privateDbContext = value
            End Set
        End Property

        Public Overrides ReadOnly Property Messages() As IQueryable(Of Message)
            Get
                Return DbContext.Messages
            End Get
        End Property
        Public Overrides ReadOnly Property Contacts() As IQueryable(Of Contact)
            Get
                Return DbContext.Contacts
            End Get
        End Property
        Public Overrides ReadOnly Property Appointments() As IQueryable(Of Appointment)
            Get
                Return DbContext.Appointments
            End Get
        End Property
        Public Overrides ReadOnly Property Calendars() As IQueryable(Of Calendar)
            Get
                Return DbContext.Calendars
            End Get
        End Property
        Public Overrides ReadOnly Property Documents() As IQueryable(Of DocumentItem)
            Get
                Return DbContext.Documents
            End Get
        End Property
        Public Overrides ReadOnly Property DocumentBinaryContentItems() As IQueryable(Of DocumentBinaryContentItem)
            Get
                Return DbContext.DocumentBinaryContentItems
            End Get
        End Property

        Public Overrides Sub SaveChanges()
            If Not IsUpdateLocked Then
                DbContext.SaveChanges()
            End If
            MyBase.SaveChanges()
        End Sub
        Public Overrides Sub Dispose()
            DbContext.Dispose()
        End Sub

        Public Overrides Sub AddMessage(ByVal message As Message)
            DbContext.Messages.Add(message)
            SaveChanges()
        End Sub
        Public Overrides Sub UpdateMessage(ByVal message As Message)
            SaveChanges()
        End Sub

        Public Overrides Sub AddContact(ByVal contact As Contact)
            DbContext.Contacts.Add(contact)
            SaveChanges()
        End Sub
        Public Overrides Sub DeleteContact(ByVal contact As Contact)
            DbContext.Contacts.Remove(contact)
            SaveChanges()
        End Sub
        Public Overrides Sub UpdateContact(ByVal contact As Contact)
            SaveChanges()
        End Sub

        Public Overrides Sub AddDocumentItem(ByVal documentItem As DocumentItem)
            DbContext.Documents.Add(documentItem)
            SaveChanges()
        End Sub
        Public Overrides Sub DeleteDocumentItem(ByVal documentItem As DocumentItem)
            DbContext.Documents.Remove(documentItem)
        End Sub
        Public Overrides Sub UpdateDocumentItem(ByVal documentItem As DocumentItem)
            SaveChanges()
        End Sub
        Public Overrides Sub AddDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)
            DbContext.DocumentBinaryContentItems.Add(binaryContentItem)
        End Sub
        Public Overrides Sub DeleteDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)
            DbContext.DocumentBinaryContentItems.Remove(binaryContentItem)
        End Sub
    End Class
End Namespace
