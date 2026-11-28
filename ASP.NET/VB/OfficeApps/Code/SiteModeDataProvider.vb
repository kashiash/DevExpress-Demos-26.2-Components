Imports OfficeApps.Model
Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public Class SiteModeDataProvider
        Inherits DataProvider

        Private Const MessagesSessionName As String = "795722A8-6EAE-4540-9DA0-61F9AC1F21B8", ContactsSessionName As String = "985FC980-2135-4A1C-AFCC-AACDC90AB75D", CalendarsSessionName As String = "41110ECB-BC7F-4002-8B3A-53BD5206F3E0", DocumentsSessionName As String = "CDD1F26F-C532-4121-BA1D-D85EF7E22B02", AutoIncrementIndexSessionName As String = "8F6C9A5D-F218-40D0-B46D-336789E9E9D9"

        Private Shared dbMessages_Renamed As List(Of Message)

        Private Shared dbContacts_Renamed As List(Of Contact)

        Private Shared dbCalendars_Renamed As List(Of Calendar)

        Private Shared dbDocuments_Renamed As List(Of DocumentItem)
        Private Shared ReadOnly Property DBMessages() As List(Of Message)
            Get
                If dbMessages_Renamed Is Nothing Then
                    dbMessages_Renamed = CloneMessages(DBDataProvider.CreateDBContext().Messages.ToList())
                End If
                Return dbMessages_Renamed
            End Get
        End Property
        Private Shared ReadOnly Property DBContacts() As List(Of Contact)
            Get
                If dbContacts_Renamed Is Nothing Then
                    dbContacts_Renamed = CloneContacts(DBDataProvider.CreateDBContext().Contacts.ToList(), True)
                End If
                Return dbContacts_Renamed
            End Get
        End Property
        Private Shared ReadOnly Property DBCalendars() As List(Of Calendar)
            Get
                If dbCalendars_Renamed Is Nothing Then
                    dbCalendars_Renamed = CloneCalendars(DBDataProvider.CreateDBContext().Calendars.ToList())
                End If
                Return dbCalendars_Renamed
            End Get
        End Property
        Private Shared ReadOnly Property DBDocuments() As List(Of DocumentItem)
            Get
                If dbDocuments_Renamed Is Nothing Then
                    dbDocuments_Renamed = CloneDocuments(DBDataProvider.CreateDBContext().Documents.ToList())
                End If
                Return dbDocuments_Renamed
            End Get
        End Property

        Public Sub New()
            MyBase.New()
        End Sub

        Protected ReadOnly Property Session() As System.Web.SessionState.HttpSessionState
            Get
                Return Utils.Session
            End Get
        End Property

        Protected ReadOnly Property AutoIncrementIndex() As Integer
            Get
                If Session(AutoIncrementIndexSessionName) Is Nothing Then
                    Session(AutoIncrementIndexSessionName) = 10000
                End If
                Dim result = DirectCast(Session(AutoIncrementIndexSessionName), Integer) + 1
                Session(AutoIncrementIndexSessionName) = result
                Return result
            End Get
        End Property
        Protected ReadOnly Property SiteModeMessages() As List(Of Message)
            Get
                If Session(MessagesSessionName) Is Nothing Then
                    Session(MessagesSessionName) = CloneMessages(DBMessages)
                End If
                Return DirectCast(Session(MessagesSessionName), List(Of Message))
            End Get
        End Property
        Protected ReadOnly Property SiteModeContacts() As List(Of Contact)
            Get
                If Session(ContactsSessionName) Is Nothing Then
                    Session(ContactsSessionName) = CloneContacts(DBContacts, False)
                End If
                Return DirectCast(Session(ContactsSessionName), List(Of Contact))
            End Get
        End Property
        Protected ReadOnly Property SiteModeCalendars() As List(Of Calendar)
            Get
                If Session(CalendarsSessionName) Is Nothing Then
                    Session(CalendarsSessionName) = CloneCalendars(DBCalendars)
                End If
                Return DirectCast(Session(CalendarsSessionName), List(Of Calendar))
            End Get
        End Property
        Protected ReadOnly Property SiteModeDocuments() As List(Of DocumentItem)
            Get
                If Session(DocumentsSessionName) Is Nothing Then
                    Session(DocumentsSessionName) = CloneDocuments(DBDocuments)
                End If
                Return DirectCast(Session(DocumentsSessionName), List(Of DocumentItem))
            End Get
        End Property

        Public Overrides ReadOnly Property Messages() As IQueryable(Of Message)
            Get
                Return SiteModeMessages.AsQueryable().OfType(Of Message)()
            End Get
        End Property
        Public Overrides ReadOnly Property Contacts() As IQueryable(Of Contact)
            Get
                Return SiteModeContacts.AsQueryable().OfType(Of Contact)()
            End Get
        End Property
        Public Overrides ReadOnly Property Calendars() As IQueryable(Of Calendar)
            Get
                Return SiteModeCalendars.AsQueryable().OfType(Of Calendar)()
            End Get
        End Property
        Public Overrides ReadOnly Property Documents() As IQueryable(Of DocumentItem)
            Get
                Return SiteModeDocuments.AsQueryable().OfType(Of DocumentItem)()
            End Get
        End Property
        Public Overrides ReadOnly Property Appointments() As IQueryable(Of Appointment)
            Get
                Throw New NotImplementedException()
            End Get
        End Property
        Public Overrides ReadOnly Property DocumentBinaryContentItems() As IQueryable(Of DocumentBinaryContentItem)
            Get
                Throw New NotImplementedException()
            End Get
        End Property

        Public Overrides Sub AddMessage(ByVal message As Message)
            message.ID = AutoIncrementIndex
            SiteModeMessages.Add(message)
        End Sub
        Public Overrides Sub UpdateMessage(ByVal message As Message)
        End Sub

        Public Overrides Sub AddContact(ByVal contact As Contact)
            contact.ID = AutoIncrementIndex
            SiteModeContacts.Add(contact)
        End Sub
        Public Overrides Sub DeleteContact(ByVal contact As Contact)
            SiteModeContacts.Remove(contact)
        End Sub
        Public Overrides Sub UpdateContact(ByVal contact As Contact)
        End Sub

        Public Overrides Sub AddDocumentItem(ByVal documentItem As DocumentItem)
            documentItem.ID = AutoIncrementIndex
            SiteModeDocuments.Add(documentItem)
        End Sub
        Public Overrides Sub DeleteDocumentItem(ByVal documentItem As DocumentItem)
            If documentItem.ParentItem IsNot Nothing Then
                documentItem.ParentItem.ChildItems.Remove(documentItem)
            End If
            SiteModeDocuments.Remove(documentItem)
        End Sub
        Public Overrides Sub UpdateDocumentItem(ByVal documentItem As DocumentItem)
        End Sub
        Public Overrides Sub AddDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)
        End Sub
        Public Overrides Sub DeleteDocumentBinaryContentItem(ByVal binaryContentItem As DocumentBinaryContentItem)
        End Sub
        Public Overrides Function CreateDocumentBinaryContentItem() As DocumentBinaryContentItem
            Return New DocumentBinaryContentItem() With {.ID = AutoIncrementIndex}
        End Function

        Private Shared Function CloneMessages(ByVal list As List(Of Message)) As List(Of Message)
            Return list.Select(Function(m) New Message() With {.ID = m.ID, .GroupKey = m.GroupKey, .Subject = m.Subject, .From = m.From, .To = m.To, .Date = m.Date, .Text = m.Text, .Unread = m.Unread, .IsDraft = m.IsDraft, .IsDeleted = m.IsDeleted}).ToList()
        End Function
        Private Shared Function CloneContacts(ByVal list As List(Of Contact), ByVal fromDB As Boolean) As List(Of Contact)
            Dim photoUrlPrefix = If(fromDB, ContactsHelper.CONTACTS_PHOTO_URL_PATH & "/", String.Empty)
            Return list.Select(Function(c) New Contact() With {.ID = c.ID, .FirstName = c.FirstName, .LastName = c.LastName, .AddressBook = c.AddressBook, .Email = c.Email, .PhotoUrl = If((Not String.IsNullOrEmpty(c.PhotoUrl)), photoUrlPrefix + c.PhotoUrl, String.Empty), .Country = c.Country, .City = c.City, .Address = c.Address, .Phone = c.Phone}).ToList()
        End Function
        Private Shared Function CloneCalendars(ByVal list As List(Of Calendar)) As List(Of Calendar)
            Return list.Select(Function(c) New Calendar() With {.ID = c.ID, .Name = c.Name}).ToList()
        End Function
        Private Shared Function CloneDocuments(ByVal list As List(Of DocumentItem)) As List(Of DocumentItem)
            Dim result = list.Select(Function(d) New DocumentItem() With {.ID = d.ID, .Name = d.Name, .IsFolder = d.IsFolder, .ContentSize = d.ContentSize, .CreationTime = d.CreationTime, .LastWriteTime = d.LastWriteTime, .Content = If(d.Content IsNot Nothing, New DocumentBinaryContentItem() With {.ID = d.Content.ID}, Nothing)}).ToList()
            For Each sourceItem In list
                Dim cloneItem = result.First(Function(i) i.ID = sourceItem.ID)
                Dim cloneParentItem = If(sourceItem.ParentItem IsNot Nothing, result.First(Function(i) i.ID = sourceItem.ParentItem.ID), Nothing)
                Dim cloneChildItems = sourceItem.ChildItems.Select(Function(i) result.First(Function(c) c.ID = i.ID))
                cloneItem.ParentItem = cloneParentItem
                cloneItem.ChildItems.AddRange(cloneChildItems)
            Next sourceItem
            Return result
        End Function
    End Class

    Public NotInheritable Class SiteModeUtils

        Private Sub New()
        End Sub

        Private Shared siteModeFolderPath As String
        Public Shared ReadOnly Property SiteModeTempFolder() As String
            Get
                If String.IsNullOrEmpty(siteModeFolderPath) Then
                    siteModeFolderPath = Utils.MapPath("~\Content\SiteModeTemp")
                End If
                Return siteModeFolderPath
            End Get
        End Property

        Public Shared ReadOnly Property CurrentUserSiteModeTempFolder() As String
            Get
                Return Path.Combine(SiteModeTempFolder, Utils.Session.SessionID)
            End Get
        End Property
        Public Shared ReadOnly Property DocumentsTempFolder() As String
            Get
                Return Path.Combine(CurrentUserSiteModeTempFolder, "Documents")
            End Get
        End Property
        Public Shared ReadOnly Property ContactsTempFolder() As String
            Get
                Return Path.Combine(CurrentUserSiteModeTempFolder, "Contacts")
            End Get
        End Property

        Public Shared ReadOnly Property ThumbnailsTempFolder() As String
            Get
                Return Path.Combine(DocumentsTempFolder, "Thumbnail")
            End Get
        End Property
        Public Shared ReadOnly Property BinaryDocumentsFolder() As String
            Get
                Return Path.Combine(DocumentsTempFolder, "BinaryDocuments")
            End Get
        End Property
        Public Shared ReadOnly Property ContactsPhotoFolder() As String
            Get
                Return Path.Combine(ContactsTempFolder, "Photo")
            End Get
        End Property
        Public Shared ReadOnly Property ContactsPhotoFolderVirtualPath() As String
            Get
                Return ConvertToVirtualPath(ContactsPhotoFolder)
            End Get
        End Property


        Public Shared Function ConvertToVirtualPath(ByVal path As String) As String
            Return path.Replace(Utils.MapPath("~/"), "~/").Replace("\", "/")
        End Function
        Public Shared Sub EnsureTempFoldersCreated()
            If Not Directory.Exists(CurrentUserSiteModeTempFolder) Then
                CopyDirectory(Path.Combine(SiteModeTempFolder, "etalon"), CurrentUserSiteModeTempFolder)
            End If
        End Sub
        Private Shared Sub CopyDirectory(ByVal source As String, ByVal target As String)
            Dim dir = New DirectoryInfo(source)
            If Not dir.Exists Then
                Return
            End If
            If Not Directory.Exists(target) Then
                Directory.CreateDirectory(target)
            End If
            For Each subDir In dir.GetDirectories()
                CopyDirectory(subDir.FullName, Path.Combine(target, subDir.Name))
            Next subDir
        End Sub

        Public Shared Sub ClearSiteModeTempFolder()
            Dim tempDir = New DirectoryInfo(SiteModeTempFolder)
            Dim userDirectories = tempDir.GetDirectories().Where(Function(d) d.Name <> "etalon").Select(Function(d) d.FullName)
            For Each dirName In userDirectories
                Directory.Delete(dirName, True)
            Next dirName
        End Sub
        Public Shared Sub RemoveCurrentUserTempFiles(ByVal session As HttpSessionState)
            Dim userTempFolder = Path.Combine(SiteModeTempFolder, session.SessionID)
            If Directory.Exists(userTempFolder) Then
                Dim tempFiles = Directory.GetFiles(userTempFolder, "*", SearchOption.AllDirectories)
                For Each file In tempFiles
                    System.IO.File.Delete(file)
                Next file
            End If
        End Sub
    End Class
End Namespace
