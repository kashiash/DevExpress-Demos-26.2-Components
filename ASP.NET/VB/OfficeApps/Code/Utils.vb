Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Drawing
Imports System.IO
Imports System.Linq
Imports System.Text.RegularExpressions
Imports System.Web
Imports System.Web.SessionState
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Internal
Imports OfficeApps.Model

Namespace DevExpress.Web.Demos
    Public NotInheritable Class Utils

        Private Sub New()
        End Sub


        Private Shared isSiteMode_Renamed? As Boolean
        Public Const DemoTitle As String = "Office Apps"
        Public Const JaneEmail As String = "janed@dx-email.com"

        Public Shared ReadOnly Property Context() As HttpContext
            Get
                Return HttpContext.Current
            End Get
        End Property
        Public Shared ReadOnly Property Session() As HttpSessionState
            Get
                Return Context.Session
            End Get
        End Property
        Public Shared Function MapPath(ByVal path As String) As String
            Return Context.Server.MapPath(path)
        End Function

        Public Shared ReadOnly Property IsSiteMode() As Boolean
            Get
                If Not isSiteMode_Renamed.HasValue Then
                    Dim siteModeSetting = ConfigurationManager.AppSettings("SiteMode")
                    isSiteMode_Renamed = If(siteModeSetting IsNot Nothing, siteModeSetting.Equals("true", StringComparison.InvariantCultureIgnoreCase), False)
                End If
                Return isSiteMode_Renamed.Value
            End Get
        End Property

        Public Shared Function LimitText(ByVal text As String, ByVal limit As Integer) As String
            text = Regex.Replace(text, "<[^>]*>", "")
            Dim result = If(text.Length > limit, text.Substring(0, limit), text)
            Dim match = Regex.Match(result, ".*" & ControlChars.Lf)
            If match.Success Then
                Return match.Groups(0).Value
            End If
            Return result
        End Function

        Public Shared Function GetDateName(ByVal dateObject As Object) As String
            If dateObject Is Nothing Then
                Return String.Empty
            End If
            Dim [date] = DirectCast(dateObject, Date)
            Dim daysDiff = CInt(((Date.Now - [date]).TotalDays))
            If daysDiff < 1 Then
                Return "Today"
            End If
            If daysDiff < 2 Then
                Return "Yesterday"
            End If
            Return [date].ToShortDateString()
        End Function

        Public Shared Function GetAppNames() As IEnumerable(Of String)
            Return (New System.IO.DirectoryInfo(MapPath("~/Apps"))).GetDirectories().Select(Function(directoryInfo) directoryInfo.Name)
        End Function

        Public Shared Function GetPageTitle(ByVal moduleTitle As String) As String
            Dim ret As String = DemoTitle & " Demo | ASP.NET Controls by DevExpress"
            If Not String.IsNullOrEmpty(moduleTitle) Then
                Return moduleTitle & " - " & ret
            End If
            Return ret
        End Function

        Public Shared Function GetVerfionSuffix() As String
            Return AssemblyInfo.Version.Replace(".", "_")
        End Function

        Public Shared Function GetResourceWithVersionSuffix(ByVal resourceUrl As String) As String
            Return resourceUrl & "?v=" & GetVerfionSuffix()
        End Function
    End Class

    Public NotInheritable Class MailHelper ' TODO move to Utils class

        Private Sub New()
        End Sub

        Public Enum Folders ' TODO rename
            Incoming
            Outgoing
            Draft
            Deleted
        End Enum
        Public Const EmptyMailID As Integer = -1

        Public Shared Property StoredSelectedMailFolder() As String
            Get
                Dim httpContext = System.Web.HttpContext.Current
                If httpContext Is Nothing OrElse httpContext.Session Is Nothing Then
                    Return String.Empty
                End If
                If httpContext.Session("SelectedMailFolder") Is Nothing Then
                    httpContext.Session("SelectedMailFolder") = String.Empty
                End If
                Return DirectCast(httpContext.Session("SelectedMailFolder"), String)
            End Get
            Set(ByVal value As String)
                Dim httpContext = System.Web.HttpContext.Current
                If httpContext IsNot Nothing AndAlso httpContext.Session IsNot Nothing Then
                    httpContext.Session("SelectedMailFolder") = value
                End If
            End Set
        End Property
        Public Shared Function GetFolderType(ByVal folderName As String) As Folders
            If String.IsNullOrEmpty(folderName) Then
                Return Folders.Incoming
            End If
            Return DirectCast(System.Enum.Parse(GetType(Folders), folderName), Folders)
        End Function
        Public Shared Function GetStoredFolderType() As Folders
            Return DirectCast(System.Enum.Parse(GetType(Folders), StoredSelectedMailFolder), Folders)
        End Function
        Public Shared Function GetSelectedMailFolder() As String
            Dim httpContext = System.Web.HttpContext.Current
            Return If(httpContext IsNot Nothing AndAlso httpContext.Session IsNot Nothing, DirectCast(httpContext.Session("SelectedMailFolder"), String), String.Empty)
        End Function
        Public Shared Function GetGroupMessageKey(ByVal [date] As Date, ByVal subject As String) As String ' TODO is subject hashcode required?
            Return String.Format("{0}_{1}", subject.GetHashCode(), [date].ToShortDateString().GetHashCode())
        End Function
    End Class

    Public NotInheritable Class ContactsHelper ' TODO move to Utils class

        Private Sub New()
        End Sub

        Public Const CONTACTS_PHOTO_URL_PATH As String = "~/Content/Photo"
        Public Const EMPTY_AVATAR_NAME As String = "User.png"

        Public Shared Function GetSelectedCardKeysByCallbackArgs(ByVal callbackArgs() As String, ByVal startIndex As Integer) As List(Of Long)
            Dim selectedKeys = New List(Of Long)()
            For i = startIndex To callbackArgs.Length - 1
                Dim messageID As Long = -1
                If Long.TryParse(callbackArgs(i), messageID) Then
                    selectedKeys.Add(messageID)
                End If
            Next i
            Return selectedKeys
        End Function

        Public Shared Function SavePhoto(ByVal contact As Contact, ByVal photo() As Byte) As String
            Dim photoUrl = contact.PhotoUrl
            If String.IsNullOrEmpty(photoUrl) Then
                photoUrl = String.Format("{0}{1}.jpg", contact.FirstName, contact.LastName)
            End If
            Return SavePhoto(photoUrl, photo)
        End Function
        Private Shared Function SavePhoto(ByVal photoUrl As String, ByVal photo() As Byte) As String
            Dim folder = Utils.MapPath(ContactsPhotoFolder)
            Dim fileName = String.Format("{0}_{1}{2}", Path.GetFileNameWithoutExtension(photoUrl), Guid.NewGuid(), Path.GetExtension(photoUrl))
            Dim photoPath = Path.Combine(folder, fileName)
            File.WriteAllBytes(photoPath, photo)

            If Utils.IsSiteMode Then
                Return SiteModeUtils.ConvertToVirtualPath(photoPath)
            End If
            Return fileName
        End Function

        Public Shared Function GetContactPhotoUrl(ByVal photoUrl As String) As String
            If String.IsNullOrEmpty(photoUrl) Then
                photoUrl = EMPTY_AVATAR_NAME
                If Utils.IsSiteMode Then
                    photoUrl = CONTACTS_PHOTO_URL_PATH & "/" & photoUrl
                End If
            End If
            If Utils.IsSiteMode Then
                Return photoUrl
            End If
            Return ContactsPhotoFolder & "/" & photoUrl
        End Function

        Private Shared ReadOnly Property ContactsPhotoFolder() As String
            Get
                Return If(Utils.IsSiteMode, SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ContactsPhotoFolder), CONTACTS_PHOTO_URL_PATH)
            End Get
        End Property
    End Class

    Public Class DocumentsUtils
        Private Shared ReadOnly SizeSuffixes() As String = { "B", "KB", "MB", "GB", "TB", "PB" }

        Public Shared ReadOnly RtfDocType As String = "Rtf"
        Public Shared ReadOnly SheetDocType As String = "Sheet"

        Public Shared ReadOnly PreviewsFolder As String = "~\Content\DocumentPreviews"

        Public Shared Function GetRichEditDocumentFormatByExtension(ByVal fileName As String) As DevExpress.XtraRichEdit.DocumentFormat
            Dim ext As String = Path.GetExtension(fileName).ToLower()
            Select Case ext
                Case ".rtf"
                    Return DevExpress.XtraRichEdit.DocumentFormat.Rtf
                Case ".doc"
                    Return DevExpress.XtraRichEdit.DocumentFormat.Doc
                Case ".docx"
                    Return DevExpress.XtraRichEdit.DocumentFormat.OpenXml
                Case ".txt"
                    Return DevExpress.XtraRichEdit.DocumentFormat.PlainText
                Case Else
                    Return DevExpress.XtraRichEdit.DocumentFormat.Undefined
            End Select
        End Function

        Public Shared Function GetSpreadsheetDocumentFormatByExtension(ByVal fileName As String) As DevExpress.Spreadsheet.DocumentFormat
            Dim ext As String = Path.GetExtension(fileName).ToLower()
            Select Case ext
                Case ".xls"
                    Return DevExpress.Spreadsheet.DocumentFormat.Xls
                Case ".xlsx"
                    Return DevExpress.Spreadsheet.DocumentFormat.Xlsx
                Case Else
                    Return DevExpress.Spreadsheet.DocumentFormat.Undefined
            End Select
        End Function

        Public Shared Function CreateDocumentsFileSystemProvider() As FileSystemProviderBase
            Dim config = New DocumentsProviderConfiguration(DataHelper.DataProvider)
            Return New DatabaseFileSystemProvider(Of DocumentItem)(config)
        End Function

        Public Shared Function GetThumbnailUrl(ByVal fileExtension As String, Optional ByVal isLarge As Boolean = False) As String
'#pragma warning disable DX0025
            Dim fileName As String = String.Empty
            Dim iconFolder = "~/Content/Icons/documents/"
            Select Case fileExtension
                Case ".txt", ".rtf", ".odt", ".doc", ".docx"
                    fileName = If(isLarge, "word-large.svg", "word.svg")
                    Return iconFolder & fileName
                Case ".xls", ".xlsx", ".ods"
                    fileName = If(isLarge, "excel-large.svg", "excel.svg")
                    Return iconFolder & fileName
                Case ".pdf"
                    fileName = If(isLarge, "pdf-large.svg", "pdf.svg")
                    Return iconFolder & fileName
            End Select
            Return Nothing
'#pragma warning restore DX0025
        End Function

        Public Shared Function GetModificationDateString(ByVal [date] As Date) As String
            If [date].Date = Date.Today Then
                Return [date].ToShortTimeString()
            Else
                Return [date].ToShortDateString()
            End If
        End Function

        Public Shared Function GetSizeString(ByVal size As Long) As String
            If size = 0 Then
                Return "0 B"
            End If

            Dim maxRank As Integer = SizeSuffixes.Length - 1
            Dim rank As Integer = CInt((Math.Log(size, 1024)))
            If rank > maxRank Then
                rank = maxRank
            End If
            Dim adjustedSize As Decimal = CDec(size) / (1L << (rank * 10))

            Return String.Format("{0:n0} {1}", adjustedSize, SizeSuffixes(rank))
        End Function

        Public Shared Sub FileManagerFormatDisplayTextEvent(ByVal source As Object, ByVal e As FileManagerCustomFileInfoDisplayTextEventArgs)
            If e.FileInfoType = FileInfoType.Size Then
                If TypeOf e.Item Is FileManagerFile Then
                    e.DisplayText = DocumentsUtils.GetSizeString(CType(e.Item, FileManagerFile).Length)
                Else
                    e.DisplayText = String.Empty
                End If
            ElseIf e.FileInfoType = FileInfoType.LastWriteTime Then
                e.DisplayText = DocumentsUtils.GetModificationDateString(e.Item.LastWriteTime)
            End If
        End Sub


        Public Shared Function GetDocumentTypeById(ByVal id As Long) As String
            Dim item = DataHelper.DataProvider.Documents.FirstOrDefault(Function(i) i.ID = id)
            If item IsNot Nothing Then
                If Not DocumentsUtils.GetRichEditDocumentFormatByExtension(item.Name).Equals(DevExpress.XtraRichEdit.DocumentFormat.Undefined) Then
                    Return DocumentsUtils.RtfDocType
                End If
                If Not DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name).Equals(DevExpress.Spreadsheet.DocumentFormat.Undefined) Then
                    Return DocumentsUtils.SheetDocType
                End If
            End If
            Return String.Empty
        End Function
        Public Shared Function CreateNewDocument(ByVal parentId? As Long, ByVal docType As String) As Long
            Dim item = New DocumentItem()
            item.CreationTime = Date.UtcNow
            item.LastWriteTime = Date.UtcNow
            item.Content = DataHelper.DataProvider.CreateDocumentBinaryContentItem()
            If docType = DocumentsUtils.RtfDocType Then
                item.Content.Data = File.ReadAllBytes(HttpContext.Current.Server.MapPath("~/App_Data/Documents/Templates/template.rtf"))
                item.Name = String.Format("New Document_{0}.rtf", item.CreationTime.ToString("yyyy-MM-dd_HH_mm_ss.FFFFFFF"))
            ElseIf docType = DocumentsUtils.SheetDocType Then
                item.Content.Data = File.ReadAllBytes(HttpContext.Current.Server.MapPath("~/App_Data/Documents/Templates/template.xlsx"))
                item.Name = String.Format("New Sheet_{0}.xlsx", item.CreationTime.ToString("yyyy-MM-dd_HH_mm_ss.FFFFFFF"))
            End If
            If parentId.HasValue Then
                item.ParentItem = DataHelper.DataProvider.Documents.First(Function(i) i.ID = parentId)
            Else
                item.ParentItem = DataHelper.DataProvider.Documents.First(Function(i) i.ParentItem Is Nothing)
            End If
            DataHelper.DataProvider.AddDocumentItem(item)

            Return item.ID
        End Function
        Public Shared Function CreateNewRtf(ByVal parentId? As Long) As Long
            Return CreateNewDocument(parentId, DocumentsUtils.RtfDocType)
        End Function
        Public Shared Function CreateNewSheet(ByVal parentId? As Long) As Long
            Return CreateNewDocument(parentId, DocumentsUtils.SheetDocType)
        End Function
        Public Shared Sub DownloadDocumentById(ByVal page As System.Web.UI.Page, ByVal id As Long)
            Dim item = DataHelper.DataProvider.Documents.FirstOrDefault(Function(i) i.ID = id)
            If item IsNot Nothing Then
                Dim stream = New MemoryStream(item.Content.Data.ToArray())
                Dim fileName As String = Path.GetFileNameWithoutExtension(item.Name)
                Dim fileExt As String = Path.GetExtension(item.Name)
                fileExt = fileExt.Remove(0, 1)
                HttpUtils.WriteFileToResponse(page, stream, fileName, True, fileExt, HttpUtils.GetContentType(fileExt), True)
            Else
                page.Response.Redirect("DocumentErrorPage.aspx")
            End If
        End Sub

        Public Shared Function GetDocumentPreviewFilesFolderById(ByVal id As Long) As String
            Return Utils.MapPath(PreviewsFolder & "\" & id.ToString())
        End Function
        Public Shared Sub ClearDocumentPreviewFilesById(ByVal id As Long)
            Dim directory As String = GetDocumentPreviewFilesFolderById(id)
            Try
                For Each file In (New DirectoryInfo(directory)).GetFiles()
                    Try
                        file.Delete()
                    Catch
                    End Try
                Next file
            Catch
            End Try
        End Sub
        Public Shared Sub ClearDocumentPreviews()
            Try
                For Each directoryInfo In (New DirectoryInfo(Utils.MapPath(PreviewsFolder))).GetDirectories()
                    directoryInfo.Delete(True)
                Next directoryInfo
            Catch
            End Try
        End Sub
    End Class

    Public NotInheritable Class SchedulerHelper

        Private Sub New()
        End Sub
        Public Shared ReadOnly CalendarColors As New List(Of Color)() From {Color.FromArgb(92, 107, 192), Color.FromArgb(58, 159, 254), Color.FromArgb(75, 194, 80), Color.FromArgb(255, 89, 50), Color.FromArgb(249, 167, 179), Color.FromArgb(246, 183, 218), Color.FromArgb(219, 187, 164), Color.FromArgb(219, 187, 164), Color.FromArgb(193, 233, 254), Color.FromArgb(215, 215, 215)} ' TODO remove unused colors

        Public Shared Sub SetupLabels(ByVal scheduler As ASPxScheduler.ASPxScheduler)
            Dim labels = scheduler.Storage.Appointments.Labels
            labels.Clear()

            Dim calendars = DataHelper.DataProvider.Calendars.ToList()
            For i As Integer = 0 To calendars.Count - 1
                Dim calendar = calendars(i)
                labels.Add(calendar.ID, calendar.Name, calendar.Name, CalendarColors(i))
            Next i
        End Sub
    End Class

    Public Class PageBase
        Inherits Page

        Public Overridable ReadOnly Property UseResourceManager() As Boolean
            Get
                Return True
            End Get
        End Property
    End Class
End Namespace
