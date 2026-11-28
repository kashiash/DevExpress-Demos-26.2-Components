<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_CustomToolbars" Codebehind="CustomToolbars.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsTopHolder">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbToolbar" runat="server" AutoPostBack="true" Width="150px" 
                SelectedIndex="0" ValueType="System.String" OnValueChanged="cbToolbar_ValueChanged" Caption="Select toolbars">
                <Items>
                    <dx:ListEditItem Text="Custom" Value="Custom" />
                    <dx:ListEditItem Text="Standard" Value="Standard" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" ClientInstanceName="HtmlEditor"
        Height="370px" Width="100%">
        <SettingsDialogs>
            <InsertImageDialog>
                <SettingsImageUpload UploadFolder="~/UploadFiles/Images/">
                    <ValidationSettings AllowedFileExtensions=".jpe,.jpeg,.jpg,.gif,.png" MaxFileSize="500000">
                    </ValidationSettings>
                </SettingsImageUpload>
            </InsertImageDialog>
        </SettingsDialogs>
    </dx:ASPxHtmlEditor>
</asp:Content>
