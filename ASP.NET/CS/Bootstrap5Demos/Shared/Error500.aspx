<%@ Page Language="C#" MasterPageFile="ErrorLayout.master" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="Reason" runat="server">
        500 Internal server error
    </asp:Content>
    <asp:Content ID="ContentHolder" ContentPlaceHolderID="Text" runat="server">
        The server encountered an unexpected condition which prevented it from fulfilling the request. Please try to load the page later.
    </asp:Content>
