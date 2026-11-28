using System;
using System.Linq;
using System.Web.UI;
using DevExpress.Web;
using System.Collections.Generic;
using DevExpress.Web.ASPxHtmlEditor;
using System.Web;
using DevExpress.Utils;
using OfficeApps.Model;
using DevExpress.Web.Internal;

namespace DevExpress.Web.Demos {
    public partial class Apps_Mail_Default : Page {
        const string EditMailCallbackParam = "cbEditMail";
        const string SendMailCallbackParam = "cbSendMail";
        const string DraftMailCallbackParam = "cbDraftMail";
        const string UpdateMailCallbackParam = "cbUpdateMail";
        const string MarkMailCallbackParam = "cbMarkAs";
        const string SelectFolderCallbackParam = "cbSelFolder";
        const string DeleteMailCallbackParam = "cbDelSelMsg";
        const string RestoreMailCallbackParam = "cbRestore";

        protected int FocusedMailID { get { return (int)MailPageHiddenField["focusedMailID"]; } set { MailPageHiddenField["focusedMailID"] = value; } }
        protected string SelectedFolder { get { return MailPageHiddenField["selectedFolder"].ToString(); } set { MailPageHiddenField["selectedFolder"] = value; } }

        protected void Page_Init(object sender, EventArgs e) {
            InitMasterPageControls();
            if(!IsPostBack) {
                SelectedFolder = MailHelper.Folders.Incoming.ToString();
                FocusedMailID = MailHelper.EmptyMailID;
            }
            MailHelper.StoredSelectedMailFolder = SelectedFolder;

            UpdateMailGrid();
            InitHtmlEditor();
        }

        protected void Page_Load(object sender, EventArgs e) {
            UpdateMailDetailPanel();
        }

        protected void UpdateMailGrid() {
            MailGridView.DataSource = DataHelper.GetRootMessages(MailHelper.GetFolderType(SelectedFolder));// TODO use enum value
            MailGridView.DataBind();
        }
        protected void UpdateMailDetailPanel() { // TODO
            if(FocusedMailID != MailHelper.EmptyMailID) {
                var message = DataHelper.FindMessage(FocusedMailID);
                LabelMailSubject.Text = message != null ? message.Subject : string.Empty;
                PopulateMailViewNavBar();
            }
            LabelMailSubject.Visible = FocusedMailID != MailHelper.EmptyMailID;
            MailViewNavBar.Visible = FocusedMailID != MailHelper.EmptyMailID;
            EmptyMailView.Visible = FocusedMailID == MailHelper.EmptyMailID;
        }
        protected void PopulateMailViewNavBar() {
            var folder = MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder);
            var messages = DataHelper.GetMessageChains(FocusedMailID, true, folder);
            MailViewNavBar.Groups.Clear();
            foreach(var message in messages) {
                var group = MailViewNavBar.Groups.Add();
                if(message.Unread)
                    group.HeaderStyle.CssClass += " unread";
                group.DataItem = message;
                group.Name = "group_" + message.ID;
                group.Expanded = false;
            }
            if(MailViewNavBar.Groups.Count > 0)
                MailViewNavBar.Groups[0].Expanded = true;
        }


        protected void MailGridView_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e) {
            if(e.RowType == GridViewRowType.Detail && GetMessageChains((long)e.KeyValue, false).Count() == 0)
                e.Row.CssClass += " demo-empty-detail";
        }

        protected void DetailViewCallbackPanel_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            e.Properties["cpMailID"] = FocusedMailID;
        }

        protected void Grid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e) {
            if(e.Column.FieldName == "MessageText")
                e.Value = RemoveHtmlTags((string)e.GetListSourceFieldValue("Text"));
        }

        protected void DetailGridView_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e) {
            if(e.Column.FieldName == "MessageText") {
                var text = e.Value.ToString();
                e.DisplayText = text.Length > 128 ? text.Substring(0, 128) : text;
            }
        }

        protected void MailGridView_HtmlRowCreated(object sender, ASPxGridViewTableRowEventArgs e) {
            if(e.RowType == GridViewRowType.Group && MailGridView.FocusedRowIndex == e.VisibleIndex)
                MailGridView.FocusedRowIndex = -1;
        }

        protected string PrepareMessageText(GridViewDataItemTemplateContainer container) {
            var text = container.Text;
            var highlightedText = container.GetTextWithHighlightedSearchFilterResult(128);
            return highlightedText == text && text.Length > 128 ? text.Substring(0, 128) : highlightedText;
        }

        protected void GridMailChains_BeforePerformDataSelect(object sender, EventArgs e) {
            var gridMailChains = (ASPxGridView)sender;
            gridMailChains.FocusedRowIndex = -1;
            gridMailChains.DataSource = GetMessageChains((long)gridMailChains.GetMasterRowKeyValue(), false);
        }

        protected void UpdateMessage(string[] args) {
            if(args.Length >= 2) {
                var mailID = -1;
                var isDraft = args.Length == 3 && args[2] == "true";
                var folder = isDraft ? MailHelper.Folders.Draft : MailHelper.Folders.Outgoing;
                if(int.TryParse(args[1], out mailID)) {
                    var message = DataHelper.FindMessage(mailID);
                    if(message != null) {
                        LoadMessageInfoFromPage(message, folder);
                        DataHelper.DataProvider.UpdateMessage(message);
                    }
                }
            }
        }

        List<long> GetSelectedRowKeysByCallbackArgs(string[] callbackArgs, int startIndex) { // TODO
            var selectedRowKeys = new List<long>();
            for(var i = startIndex; i < callbackArgs.Length; ++i) {
                long messageID = -1;
                if(long.TryParse(callbackArgs[i], out messageID)) {
                    selectedRowKeys.Add(messageID);
                    if(!IsMessageContainsChain(messageID) && MailGridView.DetailRows.VisibleCount != 0)
                        MailGridView.DetailRows.CollapseRowByKey(messageID);
                }
            }
            return selectedRowKeys;
        }

        protected void MailEditorTokenBox_DataBound(object sender, EventArgs e) {
            var tokenBox = (ASPxTokenBox)sender;
            for(var i = 0; i < tokenBox.Items.Count; ++i) {
                var imageUrl = tokenBox.Items[i].ImageUrl;
                tokenBox.Items[i].ImageUrl = ContactsHelper.GetContactPhotoUrl(imageUrl);
            }
        }

        protected string RemoveHtmlTags(string htmlString) {
            var settings = new HtmlEditorHtmlEditingSettings();
            settings.ContentElementFiltering.TagFilterMode = HtmlEditorFilterMode.WhiteList;
            var innerText = ASPxHtmlEditor.ASPxHtmlEditor.CorrectHtml(htmlString, settings);
            if(!string.IsNullOrEmpty(innerText))
                innerText = innerText.Trim();
            return HttpUtility.HtmlDecode(innerText);
        }

        protected void MailGridView_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e) {
            if(e.DataColumn.Name == "CommandButtonColumn") {
                e.Cell.Attributes["mailGridRowVisibleIndex"] = e.VisibleIndex.ToString();
                e.Cell.Attributes["onclick"] = "event.cancelBubble = true";
            }
        }

        protected void MailGridView_CustomButtonInitialize(object sender, ASPxGridViewCustomButtonEventArgs e) {
            var mailID = (long)MailGridView.GetRowValues(e.VisibleIndex, MailGridView.KeyFieldName);
            if(IsMessageContainsChain(mailID)) {
                var isExpandButton = e.ButtonID == "ExpandButton";
                var detailRowExpanded = MailGridView.DetailRows.IsVisible(e.VisibleIndex);
                e.Visible = detailRowExpanded ^ isExpandButton ? DefaultBoolean.True : DefaultBoolean.False;
            } else
                e.Visible = DefaultBoolean.False;
        }

        protected void GridMailChains_CustomJSProperties(object sender, ASPxGridViewClientJSPropertiesEventArgs e) {
            var detailGrid = (ASPxGridView)sender;
            var container = (GridViewDetailRowTemplateContainer)detailGrid.NamingContainer;
            e.Properties["cpMasterGridVisibleIndex"] = container.VisibleIndex;
        }

        public static void EvaluateOnMessages(List<long> ids, bool includeChains, Action<Message> action) {
            DataHelper.EvaluateOnMessages(ids, includeChains, MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder), action); // TODO extract folder
        }

        public bool IsMessageContainsChain(long id) {
            return GetMessageChains(id, false).Count > 0;
        }
        protected List<Message> GetMessageChains(long id, bool includeRoot) { // TODO
            return DataHelper.GetMessageChains(id, includeRoot, MailHelper.GetFolderType(MailHelper.StoredSelectedMailFolder)); // TODO
        }



        protected void MailGridView_AfterPerformCallback(object sender, ASPxGridViewAfterPerformCallbackEventArgs e) {
            if(e.CallbackName == "APPLYSEARCHPANELFILTER")
                MailGridView.Selection.UnselectAll();
        }

        protected void MailGridView_CustomJSProperties(object sender, ASPxGridViewClientJSPropertiesEventArgs e) {
            e.Properties["cpUnreadIncomingMessages"] = DataHelper.GetUnreadMessagesKeys(MailHelper.Folders.Incoming).Select(k => k.ToString());
        }

        protected void MailGridView_CustomDataCallback(object sender, ASPxGridViewCustomDataCallbackEventArgs e) {
            var args = e.Parameters.Split(',');
            string command = args.FirstOrDefault();

            if(command == "cbSaveDraft")
                UpdateMessage(args[1], MailHelper.Folders.Draft);

            if(command == MarkMailCallbackParam) {
                var rowIDs = GetSelectedRowKeysByCallbackArgs(args, 2);
                var isRead = args[1] == "read";
                EvaluateOnMessages(rowIDs, false, m => m.Unread = !isRead);
            }
            if(command == EditMailCallbackParam) {
                var mailID = -1;
                if(int.TryParse(args[1], out mailID)) {
                    var message = DataHelper.FindMessage(mailID);
                    //e.Result = new { To = message.From, Subject = message.Subject, Text = message.Text, };
                    MailHtmlEditor.Html = message.Text;
                    e.Result = new string[] { message.From, message.Subject, MailHtmlEditor.Html };
                }
            }
        }

        protected void MasterCallbackPanel_Callback(object sender, CallbackEventArgsBase e) {
            var args = e.Parameter.Split(',');
            string command = args.FirstOrDefault();
            if(command == "cbSendMail")
                UpdateMessage(args[1], MailHelper.Folders.Outgoing);

            if(command == "cbDelete" || command == "cbRestore") {
                var selectedRowKeys = GetSelectedRowKeysByCallbackArgs(args, 1);
                var isDeleted = command == "cbDelete";
                EvaluateOnMessages(selectedRowKeys, true, m => m.IsDeleted = isDeleted);
            }

            UpdateMasterView(command == "cbFolderChanged");
        }

        protected void UpdateMessage(string mailIDString, MailHelper.Folders folder) {
            var mailID = -1;
            var isNewMessage = string.IsNullOrEmpty(mailIDString) || !int.TryParse(mailIDString, out mailID);
            var message = isNewMessage ? new Message() : DataHelper.FindMessage(mailID);

            LoadMessageInfoFromPage(message, folder);
            if(isNewMessage)
                DataHelper.DataProvider.AddMessage(message);
            else
                DataHelper.DataProvider.UpdateMessage(message);
        }

        protected void UpdateMasterView(bool isFolderChanged) {
            UpdateMailGrid();

            if(isFolderChanged) {
                MailGridView.Selection.UnselectAll();
                MailGridView.SearchPanelFilter = string.Empty;
            }
            MailGridView.ExpandAll();


            var focusedRowIndex = MailGridView.FindVisibleIndexByKeyValue(FocusedMailID);//TODO

            if(isFolderChanged || focusedRowIndex < 0) {
                FocusedMailID = MailHelper.EmptyMailID;
            }

            MailGridView.FocusedRowIndex = focusedRowIndex; // TODO check grid EndlessPaging

            UpdateMailDetailPanel();
        }

        protected void LoadMessageInfoFromPage(Message message, MailHelper.Folders folder) {
            message.Subject = TextBoxTheme.Text;
            message.From = Utils.JaneEmail;
            message.To = TokenBoxTo.Text;
            message.Text = MailHtmlEditor.Html;
            message.IsDraft = folder == MailHelper.Folders.Draft;
            message.Date = DateTime.Now;
            message.GroupKey = message.Date.Ticks.ToString(); // TODO generate unique groupkey or load it from parent mail // MailHelper.GetGroupMessageKey(date, subject);
        }

        protected void InitMasterPageControls() {
            Title = Utils.GetPageTitle("Mail");
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText = "Search in Mail";
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/bar-mail-selected.svg";
            loadingContainer.Title = "Mail";
        }

        protected void InitHtmlEditor() {
            if(RenderUtils.Browser.Platform.IsMobileUI)
                MailHtmlEditor.Settings.AllowContextMenu = DefaultBoolean.Default;
            bool allowUploading = !Utils.IsSiteMode;
            MailHtmlEditor.Settings.AllowSaveBinaryImageToServer = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.ShowFileUploadSection = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCopy = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCreate = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDelete = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDownload = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowRename = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled = allowUploading;
            MailHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.ShowUploadPanel = false;
        }

    }
}
