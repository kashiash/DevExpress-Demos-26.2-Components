<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" %>
<asp:Content ContentPlaceHolderID="OverviewDemoContentHolder" runat="server">
    <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" UploadMode="Auto" Width="300" ShowProgressPanel="true" ShowUploadButton="true">
        <AdvancedModeSettings EnableMultiSelect="True" EnableFileList="true" EnableDragAndDrop="true" />
        <ValidationSettings MaxFileSize="4194304" AllowedFileExtensions=".jpg,.jpeg,.gif,.png" />
    </dx:ASPxUploadControl>
</asp:Content>
