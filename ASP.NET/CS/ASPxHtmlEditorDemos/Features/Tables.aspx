<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_SpellChecking" Codebehind="Tables.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsTopHolder">
    <div class="options">
        <div class="options-item">
                <dx:ASPxRadioButton ID="rbTableToolbar" runat="server" Text="Show Table toolbar"
                    Checked="true" GroupName="table" AutoPostBack="true" OnCheckedChanged="rbTable_CheckedChanged">
                </dx:ASPxRadioButton>
        </div>
        <div class="options-item">
                <dx:ASPxRadioButton ID="rbTableOperationsBtn" runat="server" Text="Show TableOperations button"
                    GroupName="table" AutoPostBack="true" OnCheckedChanged="rbTable_CheckedChanged">
                </dx:ASPxRadioButton>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" ClientInstanceName="HtmlEditor" Width="100%"
        Height="500px">
        <SettingsDialogs>
            <InsertImageDialog>
                <SettingsImageUpload UploadFolder="~/UploadFiles/Images/">
                    <ValidationSettings AllowedFileExtensions=".jpe,.jpeg,.jpg,.gif,.png" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsImageUpload>
            </InsertImageDialog>
        </SettingsDialogs>
        <CssFiles>
            <dx:HtmlEditorCssFile FilePath="~/Content/Demo/Css/TableSupport.css" />
        </CssFiles>
    </dx:ASPxHtmlEditor>
</asp:Content>
