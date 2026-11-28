<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Layouts/App.master" Inherits="DevExpress.Web.Demos.Apps_Mail_Default" Codebehind="Default.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_App" %>
<%@ Reference Control="~/UserControls/LoadingContainer.ascx" %>
<asp:Content runat="server" ContentPlaceHolderID="AppStylesPlaceHolder">
    <link rel="stylesheet" type="text/css" href='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Mail/Mail.css")) %>' />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppScriptsPlaceHolder">
    <script src='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Mail/mail.js")) %>'></script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppRightPanelContentPlaceholder">
    <dx:ASPxMenu runat="server" ID="MailActionsMobileMenu" ClientInstanceName="mailActionsMobileMenu" Orientation="Vertical"
        DataSourceID="RighPanelMenuDataSource"
        AutoPostBack="false" Width="100%"
        CssClass="categories-menu" SeparatorCssClass="menu-separator">
        <itemstyle cssclass="menu-item">
            <HoverStyle CssClass="menu-item-hover" />
            <SelectedStyle CssClass="menu-item-selected" />
        </itemstyle>
        <clientsideevents itemclick="ControlHandlers.onRightPanelMenuItemClick" />
    </dx:ASPxMenu>
    <asp:XmlDataSource runat="server" ID="RighPanelMenuDataSource" DataFile="~/App_Data/MailViewMenuItems.xml" XPath="/MenuItems/*" />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppLeftPanelContentPlaceholder">
    <dx:ASPxMenu runat="server" ID="MenuFolders" Orientation="Vertical" AllowSelectItem="true"
        ClientInstanceName="menuFolders" CssClass="categories-menu" SeparatorCssClass="menu-separator">
        <clientsideevents itemclick="ControlHandlers.onSelectedFolderChanged" />
        <itemstyle cssclass="menu-item">
            <HoverStyle CssClass="menu-item-hover" />
            <SelectedStyle CssClass="menu-item-selected" />
        </itemstyle>
        <items>
            <dx:MenuItem Text="Incoming" Name="Incoming" Selected="true" ItemStyle-CssClass="incoming" />
            <dx:MenuItem Text="Outgoing" Name="Outgoing" />
            <dx:MenuItem Text="Draft" Name="Draft" />
            <dx:MenuItem Text="Deleted" Name="Deleted" />
        </items>
        <itemtexttemplate>
            <span class="menu-item-text"><%# Eval("Text") %></span>
            <span class="menu-item-count">&nbsp;</span>
        </itemtexttemplate>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentToolbarPlaceholder">
    <dx:ASPxMenu runat="server" ID="MailToolbar" ClientInstanceName="mailToolbar"
        CssClass="content-menu" AutoPostBack="false" SeparatorCssClass="menu-separator">
        <SettingsAdaptivity Enabled="true" />
        <ItemImage Width="20px" Height="20px" />
        <ItemStyle CssClass="item">
            <HoverStyle CssClass="item-hover" />
        </ItemStyle>
        <ClientSideEvents ItemClick="ControlHandlers.onMailToolbarItemClick" />
        <Items>
            <dx:MenuItem Name="newMail" Text="New Mail" Image-Url="../../Content/Icons/mail/new.svg" />
            <dx:MenuItem Name="selectAll" Text="Select All" Image-Url="../../Content/Icons/mail/select_all.svg" />
            <dx:MenuItem Name="delete" Text="Delete" Image-Url="../../Content/Icons/mail/del.svg" ClientVisible="false" />
            <dx:MenuItem Name="restore" Text="Restore" Image-Url="../../Content/Icons/mail/restore.svg" ClientVisible="false" />
            <dx:MenuItem Name="markAs" Text="Mark as" Image-Url="../../Content/Icons/mail/mark.svg" ClientVisible="false">
                <Items>
                    <dx:MenuItem Name="markAsRead" Text="Read" />
                    <dx:MenuItem Name="markAsUnread" Text="Unread" />
                </Items>
            </dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentPlaceholder">
    <dx:ASPxCallbackPanel ID="MasterCallbackPanel" runat="server" ClientInstanceName="masterCallbackPanel" OnCallback="MasterCallbackPanel_Callback">
        <ClientSideEvents EndCallback="ControlHandlers.onMasterCallbackPanelEndCallback" />
        <PanelCollection>
            <dx:PanelContent>
                <div class="mail-container">
                    <div class="mail-list-container">
                        <dx:ASPxGridView ID="MailGridView" ClientInstanceName="mailGridView" runat="server" KeyFieldName="ID" Width="100%" CssClass="mail-grid" KeyboardSupport="true"
                            EnableRowsCache="false" EnableViewState="false"
                            OnHtmlRowCreated="MailGridView_HtmlRowCreated"
                            OnHtmlRowPrepared="MailGridView_HtmlRowPrepared"
                            OnCustomUnboundColumnData="Grid_CustomUnboundColumnData"
                            OnHtmlDataCellPrepared="MailGridView_HtmlDataCellPrepared"
                            OnCustomButtonInitialize="MailGridView_CustomButtonInitialize"
                            OnAfterPerformCallback="MailGridView_AfterPerformCallback"
                            OnCustomJSProperties="MailGridView_CustomJSProperties"
                            OnCustomDataCallback="MailGridView_CustomDataCallback">
                            <SettingsDetail ShowDetailRow="true" ShowDetailButtons="false" />
                            <Settings ShowColumnHeaders="false" VerticalScrollableHeight="500" />
                            <SettingsBehavior AllowFocusedRow="true" AutoExpandAllGroups="true" AllowFixedGroups="true" />
                            <SettingsPager Mode="EndlessPaging" PageSize="25" />
                            <SettingsSearchPanel Visible="true" CustomEditorID="SearchBox" />
                            <Styles
                                DetailRow-CssClass="detail-row"
                                GroupRow-CssClass="group-row"
                                Row-CssClass="row"
                                Cell-CssClass="cell"
                                FocusedRow-CssClass="focused-row"
                                EmptyDataRow-CssClass="empty-data-row" />
                            <StylesEditors>
                                <CheckBox CssClass="check-box" />
                            </StylesEditors>
                            <SettingsSearchPanel Visible="true" />
                            <ClientSideEvents
                                Init="ControlHandlers.onInitMailGrid"
                                RowClick="ControlHandlers.onMailGridRowClick"
                                SelectionChanged="ControlHandlers.onMailGridSelectionChanged"
                                RowFocusing="ControlHandlers.onMailGridRowFocusing"
                                FocusedRowChanged="ControlHandlers.onMailGridFocusedRowChanged"
                                EndCallback="ControlHandlers.onMailGridEndCallback"
                                CustomButtonClick="ControlHandlers.onMailGridCustomButtonClick" />
                            <Columns>
                                <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectCheckBoxPosition="Left" ButtonRenderMode="Image" Width="34">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="ExpandButton">
                                            <Image Url="../../Content/Icons/collapse_chain.svg" Height="12" />
                                            <Styles Style-CssClass="detail-button expand" />
                                        </dx:GridViewCommandColumnCustomButton>
                                        <dx:GridViewCommandColumnCustomButton ID="CollapseButton">
                                            <Image Url="../../Content/Icons/expand_chain.svg" Width="8" />
                                            <Styles Style-CssClass="detail-button collapse" />
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                    <CellStyle CssClass="command-cell" />
                                </dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="Subject" Settings-AllowEllipsisInText="True">
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="From" Settings-AllowEllipsisInText="True">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="MessageText" UnboundType="String" Settings-AllowEllipsisInText="True">
                                                    <CellStyle CssClass="data-cell mail-body" />
                                                    <DataItemTemplate><%# PrepareMessageText(Container) %></DataItemTemplate>
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                            <CellStyle CssClass="data-cell mail-from" />
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                    <CellStyle CssClass="data-cell mail-subject" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataColumn Name="CommandButtonColumn" Width="36">
                                    <CellStyle CssClass="row-menu-cell" />
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataTextColumn FieldName="Date" SortOrder="Descending" GroupIndex="0" Settings-GroupInterval="Date" Visible="false" />
                            </Columns>
                            <Templates>
                                <EmptyDataRow>
                                    <span class="empty-text">We didn't find anything</span>
                                </EmptyDataRow>
                                <GroupRow><%# DevExpress.Web.Demos.Utils.GetDateName(Eval("Date")) %></GroupRow>
                                <DetailRow>
                                    <dx:ASPxGridView runat="server" ID="GridMailChains" KeyFieldName="ID" Width="100%" CssClass="mail-chain-grid" KeyboardSupport="true"
                                        OnBeforePerformDataSelect="GridMailChains_BeforePerformDataSelect"
                                        OnCustomColumnDisplayText="DetailGridView_CustomColumnDisplayText"
                                        OnCustomUnboundColumnData="Grid_CustomUnboundColumnData"
                                        OnCustomJSProperties="GridMailChains_CustomJSProperties">
                                        <Border BorderStyle="None" BorderWidth="0" />
                                        <Settings ShowColumnHeaders="false" VerticalScrollBarMode="Hidden" UseFixedTableLayout="true" />
                                        <SettingsPager PageSizeItemSettings-ShowAllItem="true" />
                                        <SettingsBehavior AllowFocusedRow="true" />
                                        <Styles
                                            FocusedRow-CssClass="focused-row"
                                            Row-CssClass="row"
                                            Cell-CssClass="cell" />
                                        <StylesEditors>
                                            <CheckBox CssClass="check-box" />
                                        </StylesEditors>
                                        <ClientSideEvents
                                            Init="ControlHandlers.onInitMailChainGrid"
                                            RowClick="ControlHandlers.onMailChainsGridRowClick"
                                            SelectionChanged="ControlHandlers.onMailChainGridSelectionChanged"
                                            RowFocusing="ControlHandlers.onMailChainGridRowFocusing"
                                            FocusedRowChanged="ControlHandlers.onMailChainFocusedRowChanged" />
                                        <Columns>
                                            <dx:GridViewCommandColumn ShowSelectCheckbox="true" Width="34">
                                                <CellStyle CssClass="command-cell" />
                                            </dx:GridViewCommandColumn>
                                            <dx:GridViewDataTextColumn FieldName="From" Settings-AllowEllipsisInText="True">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="MessageText" UnboundType="String" Settings-AllowEllipsisInText="True">
                                                        <CellStyle CssClass="data-cell mail-body" />
                                                    </dx:GridViewDataTextColumn>
                                                </Columns>
                                                <CellStyle CssClass="data-cell mail-from" />
                                            </dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </DetailRow>
                            </Templates>
                        </dx:ASPxGridView>
                    </div>
                    <div id="mailContentContainerRight" class="mail-view-container">
                        <dx:ASPxCallbackPanel runat="server" ID="DetailViewCallbackPanel" ClientInstanceName="detailViewCallbackPanel" CssClass="mail-view-panel width-inherit" EnableViewState="false"
                            OnCustomJSProperties="DetailViewCallbackPanel_CustomJSProperties">
                            <ClientSideEvents EndCallback="ControlHandlers.onDetailViewCallbackPanelEndCallback" />
                            <Styles>
                                <LoadingDiv CssClass="loading-div" />
                            </Styles>
                            <PanelCollection>
                                <dx:PanelContent>
                                    <div id="EmptyMailView" class="empty-mail-view-container" runat="server">
                                        <div>
                                            <dx:ASPxImage runat="server" ID="ImageEmptyMailView" ImageUrl="~/Content/Icons/mail/empty-mail.svg" Height="128" />
                                        </div>
                                        <div>
                                            <dx:ASPxLabel runat="server" ID="LabelEmptyMailView" Text="To read the message, select it" CssClass="label" />
                                        </div>
                                    </div>
                                    <div class="mail-caption-container">
                                        <dx:ASPxLabel runat="server" ID="LabelMailSubject" AllowEllipsisInText="true" CssClass="mail-caption" />
                                    </div>
                                    <dx:ASPxNavBar ID="MailViewNavBar" runat="server" ClientInstanceName="mailViewNavBar" EnableViewState="false" EnableCallBacks="true" ShowExpandButtons="false"
                                        Width="100%" EnableAnimation="true" CssClass="mail-view-navbar">
                                        <GroupHeaderTemplate>
                                            <div class="container">
                                                <dx:ASPxLabel runat="server" ID="ASPxLabel7" EncodeHtml="false" Text='<%# Container.EvalDataItem("From") %>' Wrap="False" CssClass="mail-from" />
                                                <div class="buttons">
                                                    <dx:ASPxImage runat="server" ID="MessageReplyButton" CssClass="reply" Width="26" Height="26" ImageUrl="../../Content/Icons/mail/message-reply.svg">
                                                        <ClientSideEvents Click="ControlHandlers.onMessageReplyClick" />
                                                    </dx:ASPxImage>
                                                    <dx:ASPxImage runat="server" ID="MessageRightMenuButton" CssClass="right-menu" Width="26" Height="26" ImageUrl="../../Content/Icons/mail/message-right-menu.svg">
                                                        <ClientSideEvents Click="ControlHandlers.onMessageRightPanelClick" />
                                                    </dx:ASPxImage>
                                                </div>
                                            </div>
                                            <dx:ASPxLabel runat="server" ID="ASPxLabel3" EncodeHtml="false" Text='<%# Container.EvalDataItem("Date") %>' Wrap="False" CssClass="mail-date" />
                                            <dx:ASPxLabel runat="server" ID="labelTo" Text="To:&nbsp;" CssClass="caption" />
                                            <dx:ASPxLabel runat="server" ID="ASPxLabel4" EncodeHtml="false" Text='<%# Container.EvalDataItem("To") %>' Wrap="False" CssClass="mail-to" />
                                        </GroupHeaderTemplate>
                                        <GroupHeaderTemplateCollapsed>
                                            <div class="container">
                                                <dx:ASPxLabel runat="server" ID="ASPxLabel1" EncodeHtml="false" CssClass="mail-from" Wrap="False" Text='<%# Container.EvalDataItem("From") %>' />
                                                <div class="buttons">
                                                    <dx:ASPxImage runat="server" ID="MessageReplyButton" CssClass="reply" Width="26" Height="26" ImageUrl="../../Content/Icons/mail/message-reply.svg">
                                                        <ClientSideEvents Click="ControlHandlers.onMessageReplyClick" />
                                                    </dx:ASPxImage>
                                                    <dx:ASPxImage runat="server" ID="MessageRightMenuButton" CssClass="right-menu" Width="26" Height="26" ImageUrl="../../Content/Icons/mail/message-right-menu.svg">
                                                        <ClientSideEvents Click="ControlHandlers.onMessageRightPanelClick" />
                                                    </dx:ASPxImage>
                                                </div>
                                            </div>
                                            <dx:ASPxLabel runat="server" ID="ASPxLabel2" EncodeHtml="false" AllowEllipsisInText="true" Wrap="False" Width="100%" CssClass="mail-body" Text='<%# DevExpress.Web.Demos.Utils.LimitText(Container.EvalDataItem("Text") as string, 128) %>' />
                                        </GroupHeaderTemplateCollapsed>
                                        <GroupContentTemplate>
                                            <dx:ASPxLabel runat="server" ID="labelBody" EncodeHtml="false" Wrap="True" Width="100%" CssClass="mail-body" Text='<%# Container.EvalDataItem("Text") %>' />
                                        </GroupContentTemplate>
                                        <ClientSideEvents HeaderClick="ControlHandlers.onMailViewNavBarHeaderClick" />
                                    </dx:ASPxNavBar>
                                </dx:PanelContent>
                            </PanelCollection>
                        </dx:ASPxCallbackPanel>
                        <div id="detailEditorCallbackPanelContent" class="editing-container" style="display: none">
                            <div class="mail-editors-container">
                                <div class="editor-container">
                                    <dx:ASPxTokenBox runat="server" ID="TokenBoxTo" ClientInstanceName="tokenBoxTo" DataSourceID="TokenBoxDataSource" ValueField="ID" TextField="FullName" ImageUrlField="PhotoUrl" Caption="To:"
                                        CssClass="mail-editor"
                                        RootStyle-CssClass="mail-editor"
                                        CaptionCellStyle-CssClass="caption token-box-caption"
                                        TokenStyle-CssClass="token"
                                        TokenTextStyle-CssClass="text"
                                        TokenRemoveButtonStyle-CssClass="remove-button"
                                        OnDataBound="MailEditorTokenBox_DataBound"
                                        ShowDropDownOnFocus="Never">
                                        <TokenBoxInputStyle CssClass="token-input" />
                                        <ValidationSettings RequiredField-IsRequired="true" ValidationGroup="mail" ErrorDisplayMode="None" ErrorFrameStyle-CssClass="error-frame" />
                                        <ItemStyle CssClass="contact-item" />
                                        <ClientSideEvents GotFocus="ControlHandlers.onTokenBoxToGotFocus" />
                                    </dx:ASPxTokenBox>
                                    <asp:ObjectDataSource runat="server" ID="TokenBoxDataSource" SelectMethod="GetContacts" TypeName="DevExpress.Web.Demos.DataHelper" />
                                </div>
                                <div class="editor-container">
                                    <dx:ASPxTextBox runat="server" ID="TextBoxTheme" ClientInstanceName="textBoxTheme" Caption="Subject"
                                        CssClass="mail-editor" CaptionCellStyle-CssClass="caption" RootStyle-CssClass="mail-editor root">
                                        <ValidationSettings RequiredField-IsRequired="true" ValidationGroup="mail" ErrorDisplayMode="None" />
                                    </dx:ASPxTextBox>
                                </div>
                            </div>
                            <div id="htmlEditorContainer" class="htmleditor-container">
                                <dx:ASPxHtmlEditor runat="server" ID="MailHtmlEditor" ClientInstanceName="mailHtmlEditor" Width="100%" CssClass="mail-editor html-editor">
                                    <ClientSideEvents BeforePaste="ControlHandlers.onMailHtmlEditorBeforePaste" />
                                    <SettingsAdaptivity Enabled="true" />
                                    <Settings AllowHtmlView="false" AllowPreview="false" />
                                    <SettingsHtmlEditing EnablePasteOptions="True" ResourcePathMode="Absolute" AllowedDocumentType="HTML5" UpdateBoldItalic="false" ProcessRtfContentPastingOnServer="false">
                                    </SettingsHtmlEditing>
                                    <SettingsDialogs>
                                        <InsertImageDialog>
                                            <SettingsImageUpload>
                                                <FileSystemSettings UploadFolder="~/Content/HtmlEditorImages/" />
                                                <ValidationSettings MaxFileSize="307200"></ValidationSettings>
                                            </SettingsImageUpload>
                                            <SettingsImageSelector Enabled="True">
                                                <CommonSettings
                                                    RootFolder="~/Content/HtmlEditorImages/"
                                                    ThumbnailFolder="~/Content/Thumbnails/"
                                                    UseAppRelativePath="false" />
                                                <EditingSettings AllowCopy="True" AllowCreate="True" AllowDelete="True" AllowDownload="True" AllowMove="True" AllowRename="True" />
                                                <UploadSettings Enabled="True" ShowUploadPanel="false" AutoStartUpload="true" />
                                            </SettingsImageSelector>
                                        </InsertImageDialog>
                                    </SettingsDialogs>
                                    <Toolbars>
                                        <dx:HtmlEditorToolbar Name="StandardToolbar1">
                                            <Items>
                                                <dx:ToolbarFontNameEdit AdaptivePriority="2">
                                                    <Items>
                                                        <dx:ToolbarListEditItem Text="Arial" Value="Arial" />
                                                        <dx:ToolbarListEditItem Text="Calibri" Value="Calibri" />
                                                        <dx:ToolbarListEditItem Text="Courier" Value="Courier" />
                                                        <dx:ToolbarListEditItem Text="MS Sans Serif" Value="MS Sans Serif" />
                                                        <dx:ToolbarListEditItem Text="Segoe UI" Value="Segoe UI" />
                                                        <dx:ToolbarListEditItem Text="Tahoma" Value="Tahoma" />
                                                        <dx:ToolbarListEditItem Text="Times New Roman" Value="Times New Roman" />
                                                        <dx:ToolbarListEditItem Text="Verdana" Value="Verdana" />
                                                    </Items>
                                                </dx:ToolbarFontNameEdit>
                                                <dx:ToolbarFontSizeEdit AdaptivePriority="2">
                                                    <Items>
                                                        <dx:ToolbarListEditItem Text="1 (8pt)" Value="1" />
                                                        <dx:ToolbarListEditItem Text="2 (10pt)" Value="2" />
                                                        <dx:ToolbarListEditItem Text="3 (12pt)" Value="3" />
                                                        <dx:ToolbarListEditItem Text="4 (14pt)" Value="4" />
                                                        <dx:ToolbarListEditItem Text="5 (18pt)" Value="5" />
                                                        <dx:ToolbarListEditItem Text="6 (24pt)" Value="6" />
                                                        <dx:ToolbarListEditItem Text="7 (36pt)" Value="7" />
                                                    </Items>
                                                </dx:ToolbarFontSizeEdit>
                                                <dx:ToolbarBoldButton BeginGroup="True" AdaptivePriority="0" />
                                                <dx:ToolbarItalicButton AdaptivePriority="0" />
                                                <dx:ToolbarUnderlineButton AdaptivePriority="0" />
                                                <dx:ToolbarStrikethroughButton AdaptivePriority="2" />
                                                <dx:ToolbarRemoveFormatButton AdaptivePriority="0" />
                                                <dx:ToolbarBackColorButton BeginGroup="True" AdaptivePriority="2" />
                                                <dx:ToolbarFontColorButton AdaptivePriority="2" />
                                                <dx:ToolbarInsertImageDialogButton BeginGroup="True" AdaptivePriority="0" />
                                                <dx:ToolbarInsertLinkDialogButton BeginGroup="True" AdaptivePriority="0" />
                                                <dx:ToolbarUnlinkButton AdaptivePriority="2" />
                                                <dx:ToolbarUndoButton BeginGroup="True" AdaptivePriority="1" />
                                                <dx:ToolbarRedoButton AdaptivePriority="1" />
                                            </Items>
                                        </dx:HtmlEditorToolbar>
                                    </Toolbars>
                                    <CssFiles>
                                        <dx:HtmlEditorCssFile FilePath="~/Apps/Mail/HtmlEditor.css" />
                                    </CssFiles>
                                    <Styles>
                                        <ViewArea CssClass="mail-html-edito-view-area" />
                                    </Styles>
                                </dx:ASPxHtmlEditor>
                            </div>
                            <div class="bottom-toolbar-container">
                                <dx:ASPxButton runat="server" ID="ButtonSend" Text="Send" AutoPostBack="false">
                                    <ClientSideEvents Click="ControlHandlers.onSendMessageClick" />
                                </dx:ASPxButton>
                                <dx:ASPxButton runat="server" ID="ButtonCancel" Text="Cancel" CssClass="button-cancel" AutoPostBack="false">
                                    <ClientSideEvents Click="ControlHandlers.onCancelEditMessageClick" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </div>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <dx:ASPxPopupControl ID="MailGridActionPopup" runat="server" ShowHeader="false" ClientInstanceName="mailGridActionPopup" CssClass="mail-grid-actionPopup"
        PopupHorizontalAlign="OutsideLeft" PopupVerticalAlign="Middle" PopupAnimationType="Slide" ScrollBars="Auto" Height="81"
        PopupHorizontalOffset="36" PopupVerticalOffset="-1" PopupAlignCorrection="Disabled">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxMenu ID="MailGridRowMenu" runat="server" ShowAsToolbar="true" SeparatorColor="Transparent"
                    ClientInstanceName="mailGridRowMenu" Width="100%" HorizontalAlign="Justify" CssClass="mail-grid-row-menu">
                    <SettingsAdaptivity Enabled="false" />
                    <ItemStyle CssClass="item">
                        <HoverStyle CssClass="item-hover" />
                    </ItemStyle>
                    <ClientSideEvents ItemClick="ControlHandlers.onMailGridRowMenuItemClick" />
                    <Items>
                        <dx:MenuItem Name="read" ItemStyle-CssClass="item-read">
                            <Image Url="../../Content/Icons/mail/read.svg" Width="32" />
                        </dx:MenuItem>
                        <dx:MenuItem Name="unread" ItemStyle-CssClass="item-unread">
                            <Image Url="../../Content/Icons/mail/unread.svg" Width="32" />
                        </dx:MenuItem>
                        <dx:MenuItem Name="reply" ItemStyle-CssClass="item-reply">
                            <Image Url="../../Content/Icons/mail/reply.svg" Width="32" />
                        </dx:MenuItem>
                        <dx:MenuItem Name="delete" ItemStyle-CssClass="item-delete">
                            <Image Url="../../Content/Icons/mail/delete.svg" Width="32" />
                        </dx:MenuItem>
                    </Items>
                </dx:ASPxMenu>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <ClientSideEvents PopUp="ControlHandlers.onMailGridActionPopup_PopUp"
            Closing="ControlHandlers.onMailGridActionPopup_Closing" />
    </dx:ASPxPopupControl>
    <dx:ASPxPopupMenu runat="server" ID="MessageActionPopupMenu" ClientInstanceName="messageActionPopupMenu"
        DataSourceID="PopupMenuDataSource"
        AutoPostBack="false" CssClass="categories-menu">
        <ItemStyle CssClass="menu-item">
            <HoverStyle CssClass="menu-item-hover" />
            <SelectedStyle CssClass="menu-item-selected" />
        </ItemStyle>
        <ClientSideEvents ItemClick="ControlHandlers.onMessageMenuItemClick" PopUp="ControlHandlers.onMessageActionPopupMenuPopUp" />
    </dx:ASPxPopupMenu>
    <asp:XmlDataSource runat="server" ID="PopupMenuDataSource" DataFile="~/App_Data/MailViewMenuItems.xml" XPath="/MenuItems/*" />
    <dx:ASPxHiddenField ID="MailPageHiddenField" runat="server" ClientInstanceName="mailGridHiddenField" />
    <script>
        ASPx.PopupUtils.IsInnerAlign = function (align) { return align.indexOf(ASPx.PopupUtils.InnerAlignIndicator) != -1 || align == "Middle"; } // TODO
    </script>
</asp:Content>
