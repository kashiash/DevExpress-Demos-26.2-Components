Imports System
Imports System.Collections.Generic
Imports System.ComponentModel.DataAnnotations.Schema
Imports System.Data.Entity
Imports System.Data.Entity.ModelConfiguration
Imports System.Data.Linq
Imports System.IO
Imports System.Linq
Imports DevExpress.Web.Demos

Namespace OfficeApps.Model
    Public Class OfficeAppsDb
        Inherits DbContext

        Shared Sub New()
            Database.SetInitializer(Of OfficeAppsDb)(Nothing)
        End Sub

        Public Sub New()
            Me.New("OfficeDataConnection")
        End Sub
        Public Sub New(ByVal connectionString As String)
            MyBase.New(connectionString)
        End Sub

        Public Property Messages() As DbSet(Of Message)
        Public Property Contacts() As DbSet(Of Contact)
        Public Property Appointments() As DbSet(Of Appointment)
        Public Property Calendars() As DbSet(Of Calendar)
        Public Property Documents() As DbSet(Of DocumentItem)
        Public Property DocumentBinaryContentItems() As DbSet(Of DocumentBinaryContentItem)

        Protected Overrides Sub OnModelCreating(ByVal modelBuilder As DbModelBuilder)
            modelBuilder.Configurations.Add(New DBMessageMap())
            modelBuilder.Configurations.Add(New DBContactMap())
            modelBuilder.Configurations.Add(New DBAppointmentMap())
            modelBuilder.Configurations.Add(New DBCalendarMap())
            modelBuilder.Configurations.Add(New DBDocumentItemMap())
            modelBuilder.Configurations.Add(New DBDocumentBinaryContentMap())
        End Sub

        Public Overrides Function SaveChanges() As Integer
            Dim result = 0
'#pragma warning disable 168
            Try
                result = MyBase.SaveChanges()
            Catch e As ChangeConflictException
            End Try
'#pragma warning restore 168
            Return result
        End Function
    End Class

    Public Class Message
        Public Property ID() As Long
        Public Property GroupKey() As String
        Public Property Subject() As String
        Public Property [From]() As String
        Public Property [To]() As String
        Public Property [Date]() As Date
        Public Property Text() As String
        Public Property Unread() As Boolean
        Public Property IsDraft() As Boolean
        Public Property IsDeleted() As Boolean
    End Class
    Public Class Contact
        Public Property ID() As Long
        Public Property FirstName() As String
        Public Property LastName() As String
        Public Property AddressBook() As String
        Public Property Email() As String
        Public Property PhotoUrl() As String
        Public Property Country() As String
        Public Property City() As String
        Public Property Address() As String
        Public Property Phone() As String
        Public ReadOnly Property FullName() As String
            Get
                Return FirstName & " " & LastName
            End Get
        End Property
    End Class
    Public Class Appointment
        Public Property ID() As Long
        Public Property CalendarId() As Long
        Public Property AttendeeIds() As String
        Public Property Status() As Integer?
        Public Property Subject() As String
        Public Property Location() As String
        Public Property StartDate() As Date
        Public Property EndDate() As Date
        Public Property AllDay() As Boolean
        Public Property Description() As String
        Public Property RecurrenceInfo() As String
        Public Property ReminderInfo() As String
        Public Property EventType() As Integer
    End Class
    Public Class Calendar
        Public Property ID() As Long
        Public Property Name() As String
    End Class
    Public Class DocumentItem
        Public Sub New()
            ChildItems = New List(Of DocumentItem)()
        End Sub
        Public Property ID() As Long
        Public Property Name() As String
        Public Property IsFolder() As Boolean
        Public Property ContentSize() As Long
        Public Property CreationTime() As Date
        Public Property LastWriteTime() As Date
        Public Overridable Property Content() As DocumentBinaryContentItem
        Public Overridable Property ChildItems() As List(Of DocumentItem)
        Public Overridable Property ParentItem() As DocumentItem

        Public ReadOnly Property IsRoot() As Boolean
            Get
                Return ParentItem Is Nothing
            End Get
        End Property
    End Class
    Public Class DocumentBinaryContentItem
        Public Property ID() As Long

        <NotMapped>
        Public Property IsLoaded() As Boolean
        Public Property Data() As Byte()
            Get
                If Not IsLoaded Then
                    WriteData(Me)
                End If
                Return ReadData(Me)
            End Get
            Set(ByVal value As Byte())
                WriteData(Me, value)
            End Set
        End Property

        Private Shared Sub WriteData(ByVal item As DocumentBinaryContentItem)
            Dim dbItem = DBDataProvider.CreateDBContext().DocumentBinaryContentItems.First(Function(i) i.ID = item.ID)
            WriteData(item, dbItem.Data)
        End Sub
        Private Shared Sub WriteData(ByVal item As DocumentBinaryContentItem, ByVal data() As Byte)
            Dim path = GetItemPath(item)
            SyncLock lockObject
                File.WriteAllBytes(path, data)
            End SyncLock
            item.IsLoaded = True
        End Sub
        Private Shared Function ReadData(ByVal item As DocumentBinaryContentItem) As Byte()
            Dim path = GetItemPath(item)
            SyncLock lockObject
                Return File.ReadAllBytes(path)
            End SyncLock
        End Function
        Private Shared ReadOnly lockObject As New Object()
        Private Shared Function GetItemPath(ByVal item As DocumentBinaryContentItem) As String
            Return Path.Combine(SiteModeUtils.BinaryDocumentsFolder, String.Format("{0}.tmp", item.ID))
        End Function
    End Class

    Public Class DBMessageMap
        Inherits EntityTypeConfiguration(Of Message)

        Public Sub New()
            HasKey(Function(t) t.ID)
            ToTable("Messages")
            [Property](Function(t) t.GroupKey).IsRequired()
            [Property](Function(t) t.Date).IsRequired()
            [Property](Function(t) t.Subject).IsRequired().HasMaxLength(128)
            [Property](Function(t) t.From).IsRequired()
            [Property](Function(t) t.To).IsRequired()
        End Sub
    End Class
    Public Class DBContactMap
        Inherits EntityTypeConfiguration(Of Contact)

        Public Sub New()
            HasKey(Function(t) t.ID)
            ToTable("Contacts")
            [Property](Function(t) t.FirstName).IsRequired().HasMaxLength(50)
            [Property](Function(t) t.LastName).IsRequired().HasMaxLength(50)
            [Property](Function(t) t.AddressBook).IsRequired().HasMaxLength(50)
            [Property](Function(t) t.Email).IsRequired()
        End Sub
    End Class
    Public Class DBAppointmentMap
        Inherits EntityTypeConfiguration(Of Appointment)

        Public Sub New()
            HasKey(Function(t) t.ID)
            ToTable("Appointments")
            [Property](Function(t) t.CalendarId).IsRequired()
            [Property](Function(t) t.Subject).IsRequired().HasMaxLength(50)
            [Property](Function(t) t.Location).HasMaxLength(50)
            [Property](Function(t) t.StartDate).IsRequired()
            [Property](Function(t) t.EndDate).IsRequired()
            [Property](Function(t) t.AllDay).IsRequired()
        End Sub
    End Class
    Public Class DBCalendarMap
        Inherits EntityTypeConfiguration(Of Calendar)

        Public Sub New()
            HasKey(Function(t) t.ID)
            ToTable("Calendars")
            [Property](Function(t) t.Name).IsRequired().HasMaxLength(50)
        End Sub
    End Class
    Public Class DBDocumentItemMap
        Inherits EntityTypeConfiguration(Of DocumentItem)

        Public Sub New()
            HasKey(Function(i) i.ID)
            [Property](Function(i) i.Name).IsRequired()
            [Property](Function(i) i.IsFolder).IsRequired()
            HasOptional(Function(i) i.Content)
            HasOptional(Function(i) i.ParentItem).WithMany(Function(pi) pi.ChildItems)
        End Sub
    End Class
    Public Class DBDocumentBinaryContentMap
        Inherits EntityTypeConfiguration(Of DocumentBinaryContentItem)

        Public Sub New()
            HasKey(Function(i) i.ID)
        End Sub
    End Class
End Namespace

