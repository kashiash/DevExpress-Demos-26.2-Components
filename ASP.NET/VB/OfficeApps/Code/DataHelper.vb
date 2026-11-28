Imports OfficeApps.Model
Imports System
Imports System.Collections.Generic
Imports System.Data.Entity
Imports System.IO
Imports System.Linq
Imports System.Web

Namespace DevExpress.Web.Demos
    Public NotInheritable Class DataHelper

        Private Sub New()
        End Sub
        Private Const DataProviderContextKey As String = "FA3D8489-C07E-417E-9F8C-9D5F0ECEC914", AddressBooksContextKey As String = "EE194CB8-9EAB-4A85-BEB6-342030F8E9EF"

        Public Shared ReadOnly Property DataProvider() As DataProvider
            Get
                If Utils.Context.Items(DataProviderContextKey) Is Nothing Then
                    Utils.Context.Items(DataProviderContextKey) = CreateDataProvider()
                End If
                Return DirectCast(Utils.Context.Items(DataProviderContextKey), DataProvider)
            End Get
        End Property
        Private Shared Function CreateDataProvider() As DataProvider
            Dim provider As DataProvider = Nothing
            If Utils.IsSiteMode Then
                provider = New SiteModeDataProvider()
            Else
                provider = New DBDataProvider()
            End If
            AddHandler provider.DataChanged, Sub(s, e) InvalidateCache()
            Return provider
        End Function

        Public Shared Sub InvalidateCache()
        End Sub

        ' Contacts
        Public Shared ReadOnly Property AddressBooks() As List(Of String)
            Get
                If Utils.Context.Items(AddressBooksContextKey) Is Nothing Then
                    Dim list = New List(Of String)() From {"All"}
                    list.AddRange(DataProvider.Contacts.Select(Function(c) c.AddressBook).Distinct())
                    Utils.Context.Items(AddressBooksContextKey) = list
                End If
                Return DirectCast(Utils.Context.Items(AddressBooksContextKey), List(Of String))
            End Get
        End Property
        Public Shared Function FindContact(ByVal id As Integer) As Contact
            Return DataProvider.Contacts.FirstOrDefault(Function(c) c.ID = id)
        End Function
        Public Shared Function FindContacts(ByVal addressBook As String) As List(Of Contact)
            Return FindContactsCore(addressBook).OrderBy(Function(c) c.FirstName).ToList()
        End Function
        Private Shared Function FindContactsCore(ByVal addressBook As String) As List(Of Contact)
            If addressBook = "All" Then
                Return DataProvider.Contacts.ToList()
            End If
            Return DataProvider.Contacts.Where(Function(c) c.AddressBook = addressBook).ToList()
        End Function
        Public Shared Function GetContacts() As List(Of Contact)
            Return DataProvider.Contacts.ToList()
        End Function
        Public Shared Sub DeleteContacts(ByVal ids As List(Of Long))
            Dim contacts = DataProvider.Contacts.Where(Function(c) ids.Contains(c.ID)).ToList()
            DataProvider.BeginUpdate()
            For Each contact In contacts
                DataProvider.DeleteContact(contact)
            Next contact
            DataProvider.EndUpdate()
        End Sub

        ' Messages
        Public Shared Function FindMessage(ByVal id As Long) As Message
            Return DataProvider.Messages.FirstOrDefault(Function(m) m.ID = id)
        End Function

        Public Shared Function GetRootMessages(ByVal folder As MailHelper.Folders) As List(Of Message) ' TODO rename and make it more simple
            Dim query = FindMessages(folder).ToList()
            If folder = MailHelper.Folders.Incoming OrElse folder = MailHelper.Folders.Deleted Then
                query = query.GroupBy(Function(m) m.GroupKey).Select(Function(g) g.OrderBy(Function(m) m.Date).FirstOrDefault()).ToList()
            End If
            Return query.Where(Function(m) m IsNot Nothing).OrderBy(Function(m) m.Date).ToList()
        End Function
        Public Shared Function GetMessageChains(ByVal id As Long, ByVal includeRoot As Boolean, ByVal folder As MailHelper.Folders) As List(Of Message)
            '    if(string.IsNullOrEmpty(folder))
            '        folder = MailHelper.StoredSelectedMailFolder;
            Dim message = FindMessage(id)
            If message Is Nothing Then
                Return New List(Of Message)()
            End If
            Dim query = FindMessages(folder)
            Dim messages = query.Where(Function(m) m.GroupKey = message.GroupKey).ToList()
            If Not includeRoot Then
                messages = messages.Skip(1).ToList()
            End If
            Return messages
        End Function
        Public Shared Sub EvaluateOnMessages(ByVal ids As List(Of Long), ByVal includeChains As Boolean, ByVal folder As MailHelper.Folders, ByVal action As Action(Of Message)) '/ TOODOOO
            Dim messages = FindMessages(folder).ToList().Where(Function(m) ids.Contains(m.ID)).ToList()
            Dim list = New List(Of Message)(messages)
            If includeChains Then
                list.AddRange(messages.SelectMany(Function(m) GetMessageChains(m.ID, True, folder)))
            End If
            EvaluateOnMessages(list.Distinct().ToList(), action)
        End Sub
        Public Shared Sub EvaluateOnMessages(ByVal messages As List(Of Message), ByVal action As Action(Of Message))
            For Each message In messages
                action(message)
            Next message
            DataProvider.SaveChanges()
        End Sub

        Private Shared Function FindMessages(ByVal folder As MailHelper.Folders) As IQueryable(Of Message)
            Dim query = DataProvider.Messages
            Select Case folder
                Case MailHelper.Folders.Incoming
                    Return query.Where(Function(m) (Not m.IsDeleted) AndAlso (Not m.IsDraft) AndAlso m.From <> Utils.JaneEmail)
                Case MailHelper.Folders.Outgoing
                    Return query.Where(Function(m) (Not m.IsDeleted) AndAlso (Not m.IsDraft) AndAlso m.From = Utils.JaneEmail)
                Case MailHelper.Folders.Draft
                    Return query.Where(Function(m) (Not m.IsDeleted) AndAlso m.IsDraft AndAlso m.From = Utils.JaneEmail)
                Case MailHelper.Folders.Deleted
                    Return query.Where(Function(m) m.IsDeleted)
            End Select
            Return Nothing
        End Function

        Public Shared Function GetUnreadMessagesKeys(ByVal folder As MailHelper.Folders) As List(Of Long)
            Return FindMessages(folder).Where(Function(m) m.Unread).Select(Function(m) m.ID).ToList()
        End Function


        Public Shared Function FindDocument(ByVal id As Long) As DocumentItem
            Return DataProvider.Documents.FirstOrDefault(Function(d) d.ID = id)
        End Function

        Public Shared Function AddFilterByExtension(ByVal query As IQueryable(Of DocumentItem), ByVal extensions() As String) As IQueryable(Of DocumentItem)
            If Utils.IsSiteMode Then
                Return query.Where(Function(i) extensions.Contains(Path.GetExtension(i.Name).ToLower()))
            End If
            Return query.Where(Function(i) extensions.Contains(i.Name.Substring(i.Name.Length - DbFunctions.Reverse(i.Name).IndexOf(".") - 1).ToLower()))
        End Function
        Public Shared Sub UpdateDocumentItemBinaryContent(ByVal documentItem As DocumentItem, ByVal data() As Byte)
            documentItem.Content.Data = data
            documentItem.ContentSize = data.Length
            documentItem.LastWriteTime = Date.UtcNow
            DataProvider.UpdateDocumentItem(documentItem)
            DocumentsUtils.ClearDocumentPreviewFilesById(documentItem.ID)
        End Sub
    End Class
End Namespace
