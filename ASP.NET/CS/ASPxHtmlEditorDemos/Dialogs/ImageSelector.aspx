<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Dialogs_ImageSelector" Codebehind="ImageSelector.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
     <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server" ShowItemCaptionColon="False" AlignItemCaptionsInAllGroups="true">
        <Items>
            <dx:LayoutGroup Caption="Settings Image Selector" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="enableEditingLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbEnableEditing" runat="server" AutoPostBack="True" OnCheckedChanged="cbEnableEditing_CheckedChanged"
                                    Checked="True" Text="Enable Editing" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="enableUploadLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbEnableUpload" runat="server" AutoPostBack="True" OnCheckedChanged="cbEnableUpload_CheckedChanged"
                                    Checked="True" Text="Enable Upload" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="showToolbarLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbShowToolbar" runat="server" AutoPostBack="True" OnCheckedChanged="cbShowToolbar_CheckedChanged"
                                    Checked="True" Text="Show Toolbar" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="showFoldersAreaLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbShowFoldersArea" runat="server" AutoPostBack="True" OnCheckedChanged="cbShowFoldersArea_CheckedChanged"
                                    Checked="True" Text="Show Folders Area" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="showBreadcrumbsLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbShowBreadcrumbs" runat="server" AutoPostBack="True" OnCheckedChanged="cbShowBreadcrumbs_CheckedChanged"
                                    Checked="True" Text="Show Breadcrumbs" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="File List View:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="fileListViewLayoutItem" runat="server">
                                <dx:ASPxComboBox ID="cbFileListView" runat="server" AutoPostBack="True" Width="120px" ValueType="System.Int32" OnValueChanged="cbFileListView_ValueChanged">
                                    <Items>
                                        <dx:ListEditItem Text="Thumbnails" Value="0" />
                                        <dx:ListEditItem Text="Details" Value="1" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Settings Image Dialog" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="moreOptionsLayoutItem" runat="server">
                                <dx:ASPxCheckBox ID="cbMoreOptions" runat="server" AutoPostBack="True" OnCheckedChanged="cbMoreOptions_CheckedChanged"
                                    Checked="True" Text="Show More Options" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                        <CaptionSettings Location="Right" VerticalAlign="Middle" />
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%" Height="390px">
        <Toolbars>
            <dx:HtmlEditorToolbar Name="Toolbar">
                <Items>
                    <dx:ToolbarUndoButton>
                    </dx:ToolbarUndoButton>
                    <dx:ToolbarRedoButton>
                    </dx:ToolbarRedoButton>
                    <dx:ToolbarBoldButton BeginGroup="True">
                    </dx:ToolbarBoldButton>
                    <dx:ToolbarItalicButton>
                    </dx:ToolbarItalicButton>
                    <dx:ToolbarUnderlineButton>
                    </dx:ToolbarUnderlineButton>
                    <dx:ToolbarStrikethroughButton>
                    </dx:ToolbarStrikethroughButton>
                    <dx:ToolbarInsertImageDialogButton BeginGroup="True">
                    </dx:ToolbarInsertImageDialogButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
        <SettingsDialogs>
            <InsertImageDialog ShowStyleSettingsSection="true">
                <SettingsImageSelector Enabled="True">
                    <CommonSettings RootFolder="~/Content/FileManager/Images" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                        InitialFolder="Employees" />
                    <PermissionSettings>
                        <AccessRules>
                            <dx:FileManagerFolderAccessRule Role="" Upload="Deny" />
                            <dx:FileManagerFolderAccessRule Role="" Path="Upload" Upload="Allow" />
                        </AccessRules>
                    </PermissionSettings>
                </SettingsImageSelector>
                <SettingsImageUpload UploadFolder="~/UploadFiles/Images/">
                    <ValidationSettings AllowedFileExtensions=".jpe,.jpeg,.jpg,.gif,.png" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsImageUpload>
                <CssClassItems>
                    <dx:InsertImageCssClassItem Text="With border" CssClass="WithBorder" />
                    <dx:InsertImageCssClassItem Text="With paddings" CssClass="WithPaddings" />
                    <dx:InsertImageCssClassItem Text="Semi-transparent" CssClass="SemiTransparent" />
                </CssClassItems>
            </InsertImageDialog>
        </SettingsDialogs>
        <CssFiles>
            <dx:HtmlEditorCssFile FilePath="~/Content/Demo/Css/CustomCss.css"></dx:HtmlEditorCssFile>
        </CssFiles>
    </dx:ASPxHtmlEditor>
   
</asp:Content>
