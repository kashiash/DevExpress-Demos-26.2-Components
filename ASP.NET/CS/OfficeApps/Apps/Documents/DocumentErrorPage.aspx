<%@ Page Title="Error" Language="C#" MasterPageFile="~/Layouts/Document.master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="DocumentContentPlaceholder" Runat="Server">
    <div style="text-align: center; padding-top: 50px;">
        <dx:ASPxLabel ID="ErrorTextLabel" runat="server" Font-Size="Large" Font-Bold="true"
            Text="Failed to open the document. Click the Back button to return to the Documents page." />
    </div>
</asp:Content>
