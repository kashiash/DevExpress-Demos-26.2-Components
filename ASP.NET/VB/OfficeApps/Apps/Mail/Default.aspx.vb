Imports System
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.Web
Imports System.Collections.Generic
Imports DevExpress.Web.ASPxHtmlEditor
Imports System.Web
Imports DevExpress.Utils
Imports OfficeApps.Model
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Mail_Default
        Inherits Page

        Private Const EditMailCallbackParam As String = "cbEditMail"
        Private Const SendMailCallbackParam As String = "cbSendMail"
        Private Const DraftMailCallbackParam As String = "cbDraftMail"
        Private Const UpdateMailCallbackParam As String = "cbUpdateMail"
        Private Const MarkMailCallbackParam As String = "cbMarkAs"
        Private Const SelectFolderCallbackParam As String = "cbSelFolder"
        Private Const DeleteMailCallbackParam As String = "cbDelSelMsg"
        Private Const RestoreMailCallbackParam As String = "cbRestore"

        Protected Property FocusedMailID() As Integer
            Get
                Return CInt((MailPageHiddenField("focusedMailID")))
            End Get
            Set(ByVal value As Integer)
                MailPageHiddenField("focusedMailID") = value
            End Set
        End Property
        Protected Property SelectedFolder() As String
            Get
                Return MailPageHiddenField("selectedFolder").ToString()
            End Get
            Set(ByVal value As String)
                MailPageHiddenField("selectedFolder") = value
            End Set
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            InitMasterPageControls()
            If Not IsPostBack Then
                SelectedFolder = MailHelper.Folders.Incoming.ToString()
                FocusedMailID = MailHelper.EmptyMailID
            End If
            MailHelper.StoredSelectedMailFolder = SelectedFolder

            UpdateMailGrid()
            InitHtmlEditor()
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            UpdateMailDetailPanel()
        End Sub

        Protected Sub UpdateMailGrid()
            MailGridView.DataSource = DataHelper.GetRootMessages(MailHelper.GetFolderType(SelectedFolder)) ' TODO use enum value
            MailGridView.DataBind()
        End Sub
        Protected Sub UpdateMailDetailPanel() ' TODO
            If FocusedMailID <> MailHelper.EmptyMailID Then
                Dim message = DataHelper.FindMessage(FocusedMailID)
                LabelMailSubject.Text = If(message IsNot Nothing, message.Subject, String.Empty)
                PopulateMailViewNavBar()
            End If
            LabelMailSubject.Visible = FocusedMailID <> MailHelper.EmptyMailID
            MailViewNavBar.Visible = FocusedMailID <> MailHelper.EmptyMailID
            EmptyMailView.Visible = FocusedMailID = MailHelper.EmptyMailID
        End Sub
        Protected Sub PopulateMailViewNavBar()
            Dim folder = MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder)
            Dim messages = DataHelper.GetMessageChains(FocusedMailID, True, folder)
            MailViewNavBar.Groups.Clear()
            For Each message In messages
                Dim group = MailViewNavBar.Groups.Add()
                If message.Unread Then
                    group.HeaderStyle.CssClass &= " unread"
                End If
                group.DataItem = message
                group.Name = "group_" & message.ID
                group.Expanded = False
            Next message
            If MailViewNavBar.Groups.Count > 0 Then
                MailViewNavBar.Groups(0).Expanded = True
            End If
        End Sub


        Protected Sub MailGridView_HtmlRowPrepared(ByVal sender As Object, ByVal e As ASPxGridViewTableRowEventArgs)
            If e.RowType = GridViewRowType.Detail AndAlso GetMessageChains(CLng((e.KeyValue)), False).Count() = 0 Then
                e.Row.CssClass &= " demo-empty-detail"
            End If
        End Sub

        Protected Sub DetailViewCallbackPanel_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            e.Properties("cpMailID") = FocusedMailID
        End Sub

        Protected Sub Grid_CustomUnboundColumnData(ByVal sender As Object, ByVal e As ASPxGridViewColumnDataEventArgs)
            If e.Column.FieldName = "MessageText" Then
                e.Value = RemoveHtmlTags(CStr(e.GetListSourceFieldValue("Text")))
            End If
        End Sub

        Protected Sub DetailGridView_CustomColumnDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewColumnDisplayTextEventArgs)
            If e.Column.FieldName = "MessageText" Then
                Dim text = e.Value.ToString()
                e.DisplayText = If(text.Length > 128, text.Substring(0, 128), text)
            End If
        End Sub

        Protected Sub MailGridView_HtmlRowCreated(ByVal sender As Object, ByVal e As ASPxGridViewTableRowEventArgs)
            If e.RowType = GridViewRowType.Group AndAlso MailGridView.FocusedRowIndex = e.VisibleIndex Then
                MailGridView.FocusedRowIndex = -1
            End If
        End Sub

        Protected Function PrepareMessageText(ByVal container As GridViewDataItemTemplateContainer) As String
            Dim text = container.Text
            Dim highlightedText = container.GetTextWithHighlightedSearchFilterResult(128)
            Return If(highlightedText Is text AndAlso text.Length > 128, text.Substring(0, 128), highlightedText)
        End Function

        Protected Sub GridMailChains_BeforePerformDataSelect(ByVal sender As Object, ByVal e As EventArgs)
            Dim gridMailChains = DirectCast(sender, ASPxGridView)
            gridMailChains.FocusedRowIndex = -1
            gridMailChains.DataSource = GetMessageChains(CLng((gridMailChains.GetMasterRowKeyValue())), False)
        End Sub

        Protected Sub UpdateMessage(ByVal args() As String)
            If args.Length >= 2 Then
                Dim mailID = -1
                Dim isDraft = args.Length = 3 AndAlso args(2) = "true"
                Dim folder = If(isDraft, MailHelper.Folders.Draft, MailHelper.Folders.Outgoing)
                If Integer.TryParse(args(1), mailID) Then
                    Dim message = DataHelper.FindMessage(mailID)
                    If message IsNot Nothing Then
                        LoadMessageInfoFromPage(message, folder)
                        DataHelper.DataProvider.UpdateMessage(message)
                    End If
                End If
            End If
        End Sub

        Private Function GetSelectedRowKeysByCallbackArgs(ByVal callbackArgs() As String, ByVal startIndex As Integer) As List(Of Long) ' TODO
            Dim selectedRowKeys = New List(Of Long)()
            For i = startIndex To callbackArgs.Length - 1
                Dim messageID As Long = -1
                If Long.TryParse(callbackArgs(i), messageID) Then
                    selectedRowKeys.Add(messageID)
                    If (Not IsMessageContainsChain(messageID)) AndAlso MailGridView.DetailRows.VisibleCount <> 0 Then
                        MailGridView.DetailRows.CollapseRowByKey(messageID)
                    End If
                End If
            Next i
            Return selectedRowKeys
        End Function

        Protected Sub MailEditorTokenBox_DataBound(ByVal sender As Object, ByVal e As EventArgs)
            Dim tokenBox = DirectCast(sender, ASPxTokenBox)
            For i = 0 To tokenBox.Items.Count - 1
                Dim imageUrl = tokenBox.Items(i).ImageUrl
                tokenBox.Items(i).ImageUrl = ContactsHelper.GetContactPhotoUrl(imageUrl)
            Next i
        End Sub

        Protected Function RemoveHtmlTags(ByVal htmlString As String) As String
            Dim settings = New HtmlEditorHtmlEditingSettings()
            settings.ContentElementFiltering.TagFilterMode = HtmlEditorFilterMode.WhiteList
            Dim innerText = ASPxHtmlEditor.ASPxHtmlEditor.CorrectHtml(htmlString, settings)
            If Not String.IsNullOrEmpty(innerText) Then
                innerText = innerText.Trim()
            End If
            Return HttpUtility.HtmlDecode(innerText)
        End Function

        Protected Sub MailGridView_HtmlDataCellPrepared(ByVal sender As Object, ByVal e As ASPxGridViewTableDataCellEventArgs)
            If e.DataColumn.Name = "CommandButtonColumn" Then
                e.Cell.Attributes("mailGridRowVisibleIndex") = e.VisibleIndex.ToString()
                e.Cell.Attributes("onclick") = "event.cancelBubble = true"
            End If
        End Sub

        Protected Sub MailGridView_CustomButtonInitialize(ByVal sender As Object, ByVal e As ASPxGridViewCustomButtonEventArgs)
            Dim mailID = CLng((MailGridView.GetRowValues(e.VisibleIndex, MailGridView.KeyFieldName)))
            If IsMessageContainsChain(mailID) Then
                Dim isExpandButton = e.ButtonID = "ExpandButton"
                Dim detailRowExpanded = MailGridView.DetailRows.IsVisible(e.VisibleIndex)
                e.Visible = If(detailRowExpanded Xor isExpandButton, DefaultBoolean.True, DefaultBoolean.False)
            Else
                e.Visible = DefaultBoolean.False
            End If
        End Sub

        Protected Sub GridMailChains_CustomJSProperties(ByVal sender As Object, ByVal e As ASPxGridViewClientJSPropertiesEventArgs)
            Dim detailGrid = DirectCast(sender, ASPxGridView)
            Dim container = CType(detailGrid.NamingContainer, GridViewDetailRowTemplateContainer)
            e.Properties("cpMasterGridVisibleIndex") = container.VisibleIndex
        End Sub

        Public Shared Sub EvaluateOnMessages(ByVal ids As List(Of Long), ByVal includeChains As Boolean, ByVal action As Action(Of Message))
            DataHelper.EvaluateOnMessages(ids, includeChains, MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder), action) ' TODO extract folder
        End Sub

        Public Function IsMessageContainsChain(ByVal id As Long) As Boolean
            Return GetMessageChains(id, False).Count > 0
        End Function
        Protected Function GetMessageChains(ByVal id As Long, ByVal includeRoot As Boolean) As List(Of Message) ' TODO
            Return DataHelper.GetMessageChains(id, includeRoot, MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder)) ' TODO
        End Function



        Protected Sub MailGridView_AfterPerformCallback(ByVal sender As Object, ByVal e As ASPxGridViewAfterPerformCallbackEventArgs)
            If e.CallbackName = "APPLYSEARCHPANELFILTER" Then
                MailGridView.Selection.UnselectAll()
            End If
        End Sub

        Protected Sub MailGridView_CustomJSProperties(ByVal sender As Object, ByVal e As ASPxGridViewClientJSPropertiesEventArgs)
            e.Properties("cpUnreadIncomingMessages") = DataHelper.GetUnreadMessagesKeys(MailHelper.Folders.Incoming).Select(Function(k) k.ToString())
        End Sub

        Protected Sub MailGridView_CustomDataCallback(ByVal sender As Object, ByVal e As ASPxGridViewCustomDataCallbackEventArgs)
            Dim args = e.Parameters.Split(","c)
            Dim command As String = args.FirstOrDefault()

            If command = "cbSaveDraft" Then
                UpdateMessage(args(1), MailHelper.Folders.Draft)
            End If

            If command = MarkMailCallbackParam Then
                Dim rowIDs = GetSelectedRowKeysByCallbackArgs(args, 2)
                Dim isRead = args(1) = "read"
                EvaluateOnMessages(rowIDs, False, Sub(m) m.Unread = (Not isRead))
            End If
            If command = EditMailCallbackParam Then
                Dim mailID = -1
                If Integer.TryParse(args(1), mailID) Then
                    Dim message = DataHelper.FindMessage(mailID)
                    'e.Result = new { To = message.From, Subject = message.Subject, Text = message.Text, };
                    MailHtmlEditor.Html = message.Text
                    e.Result = New String() { message.From, message.Subject, MailHtmlEditor.Html }
                End If
            End If
        End Sub

        Protected Sub MasterCallbackPanel_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim args = e.Parameter.Split(","c)
            Dim command As String = args.FirstOrDefault()
            If command = "cbSendMail" Then
                UpdateMessage(args(1), MailHelper.Folders.Outgoing)
            End If

            If command = "cbDelete" OrElse command = "cbRestore" Then
                Dim selectedRowKeys = GetSelectedRowKeysByCallbackArgs(args, 1)
                Dim isDeleted = command = "cbDelete"
                EvaluateOnMessages(selectedRowKeys, True, Sub(m) m.IsDeleted = isDeleted)
            End If

            UpdateMasterView(command = "cbFolderChanged")
        End Sub

        Protected Sub UpdateMessage(ByVal mailIDString As String, ByVal folder As MailHelper.Folders)
            Dim mailID = -1
            Dim isNewMessage = String.IsNullOrEmpty(mailIDString) OrElse Not Integer.TryParse(mailIDString, mailID)
            Dim message = If(isNewMessage, New Message(), DataHelper.FindMessage(mailID))

            LoadMessageInfoFromPage(message, folder)
            If isNewMessage Then
                DataHelper.DataProvider.AddMessage(message)
            Else
                DataHelper.DataProvider.UpdateMessage(message)
            End If
        End Sub

        Protected Sub UpdateMasterView(ByVal isFolderChanged As Boolean)
            UpdateMailGrid()

            If isFolderChanged Then
                MailGridView.Selection.UnselectAll()
                MailGridView.SearchPanelFilter = String.Empty
            End If
            MailGridView.ExpandAll()


            Dim focusedRowIndex = MailGridView.FindVisibleIndexByKeyValue(FocusedMailID) 'TODO

            If isFolderChanged OrElse focusedRowIndex < 0 Then
                FocusedMailID = MailHelper.EmptyMailID
            End If

            MailGridView.FocusedRowIndex = focusedRowIndex ' TODO check grid EndlessPaging

            UpdateMailDetailPanel()
        End Sub

        Protected Sub LoadMessageInfoFromPage(ByVal message As Message, ByVal folder As MailHelper.Folders)
            message.Subject = TextBoxTheme.Text
            message.From = Utils.JaneEmail
            message.To = TokenBoxTo.Text
            message.Text = MailHtmlEditor.Html
            message.IsDraft = folder = MailHelper.Folders.Draft
            message.Date = Date.Now
            message.GroupKey = message.Date.Ticks.ToString() ' TODO generate unique groupkey or load it from parent mail // MailHelper.GetGroupMessageKey(date, subject);
        End Sub

        Protected Sub InitMasterPageControls()
            Title = Utils.GetPageTitle("Mail")
            Master.GetMobileSearchBox().NullText = "Search in Mail"
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/bar-mail-selected.svg"
            loadingContainer.Title = "Mail"
        End Sub

        Protected Sub InitHtmlEditor()
            If RenderUtils.Browser.Platform.IsMobileUI Then
                MailHtmlEditor.Settings.AllowContextMenu = DefaultBoolean.Default
            End If
            Dim allowUploading As Boolean = Not Utils.IsSiteMode
            MailHtmlEditor.Settings.AllowSaveBinaryImageToServer = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.ShowFileUploadSection = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCopy = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCreate = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDelete = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDownload = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowRename = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled = allowUploading
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.ShowUploadPanel = False
        End Sub

    End Class
End Namespace
