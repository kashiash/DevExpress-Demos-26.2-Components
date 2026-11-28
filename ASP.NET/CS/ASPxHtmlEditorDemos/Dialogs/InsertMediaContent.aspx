<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_MediaSelector" Codebehind="InsertMediaContent.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">    
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server" ShowItemCaptionColon="False" AlignItemCaptionsInAllGroups="true">
        <Items>
            <dx:LayoutGroup Caption="Content Filtering" GroupBoxDecoration="HeadingLine">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer3" runat="server">
                                <dx:ASPxCheckBox ID="cbAllowHTML5MediaElements" runat="server" AutoPostBack="True" Text="AllowHTML5MediaElements"  OnCheckedChanged="cbAllowHTML5MediaElements_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer4" runat="server">
                                <dx:ASPxCheckBox ID="cbAllowObjectAndEmbedElements" runat="server" AutoPostBack="True" Text="AllowObjectAndEmbedElements"  OnCheckedChanged="cbAllowObjectAndEmbedElements_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer5" runat="server">
                                <dx:ASPxCheckBox ID="cbAllowYouTubeVideoIFrames" runat="server" AutoPostBack="True" Text="AllowYouTubeVideoIFrames"  OnCheckedChanged="cbAllowYouTubeVideoIFrames_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%" Height="360px">
        <SettingsHtmlEditing AllowHTML5MediaElements="true" AllowObjectAndEmbedElements="true" AllowYouTubeVideoIFrames="true" AllowedDocumentType="Both" />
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
                    <dx:ToolbarInsertFlashDialogButton BeginGroup="true">
                    </dx:ToolbarInsertFlashDialogButton>
                    <dx:ToolbarInsertVideoDialogButton>
                    </dx:ToolbarInsertVideoDialogButton>
                    <dx:ToolbarInsertAudioDialogButton>
                    </dx:ToolbarInsertAudioDialogButton>
                    <dx:ToolbarInsertYouTubeVideoDialogButton>
                    </dx:ToolbarInsertYouTubeVideoDialogButton>
                    <dx:ToolbarFullscreenButton BeginGroup="true">
                    </dx:ToolbarFullscreenButton>
                </Items>
            </dx:HtmlEditorToolbar>
        </Toolbars>
        <SettingsDialogs>
            <InsertFlashDialog>
                <SettingsFlashUpload UploadFolder="~/UploadFiles/FlashFiles">
                    <ValidationSettings AllowedFileExtensions=".swf" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsFlashUpload>
                <SettingsFlashSelector Enabled="True">
                    <CommonSettings RootFolder="~/Content/FileManager/FlashFiles" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                        InitialFolder="" />
                </SettingsFlashSelector>
            </InsertFlashDialog>
            <InsertVideoDialog>
                <SettingsVideoUpload UploadFolder="~/UploadFiles/VideoFiles">
                    <ValidationSettings AllowedFileExtensions=".mp4, .ogg" MaxFileSize="1000000">
                    </ValidationSettings>
                </SettingsVideoUpload>
                <SettingsVideoSelector Enabled="True">
                    <CommonSettings RootFolder="~/Content/FileManager/VideoFiles" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                        InitialFolder="" />
                </SettingsVideoSelector>
            </InsertVideoDialog>
            <InsertAudioDialog>
                <SettingsAudioUpload UploadFolder="~/UploadFiles/AudioFiles">
                    <ValidationSettings AllowedFileExtensions=".mp3, .ogg" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsAudioUpload>
                <SettingsAudioSelector Enabled="True">
                    <CommonSettings RootFolder="~/Content/FileManager/AudioFiles" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                        InitialFolder="" />
                </SettingsAudioSelector>
            </InsertAudioDialog>
        </SettingsDialogs>
    </dx:ASPxHtmlEditor>
</asp:Content>
