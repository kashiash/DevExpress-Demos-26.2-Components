<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_RightToLeft" Codebehind="RightToLeft.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" ClientInstanceName="HtmlEditor"
        Height="350px" RightToLeft="True" Width="100%">
        <SettingsDialogs>
            <InsertImageDialog>
                <SettingsImageSelector Enabled="true">
                    <CommonSettings RootFolder="~/Content/FileManager/Images" ThumbnailFolder="~/Content/FileManager/Thumbnails" InitialFolder="Employees" />
                </SettingsImageSelector>
                <SettingsImageUpload UploadFolder="~/UploadFiles/Images/">
                    <ValidationSettings AllowedFileExtensions=".jpe,.jpeg,.jpg,.gif,.png" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsImageUpload>
            </InsertImageDialog>
        </SettingsDialogs>
        <Settings>
            <SettingsHtmlView Mode="Simple" />
        </Settings>
    </dx:ASPxHtmlEditor>
</asp:Content>
