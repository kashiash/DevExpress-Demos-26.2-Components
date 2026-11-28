<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.Features_TagInspector" Codebehind="TagInspector.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%" Height="490px">
        <Settings ShowTagInspector="true" />
        <CssFiles>
            <dx:HtmlEditorCssFile FilePath="~/Content/Demo/Css/TableSupport.css" />
        </CssFiles>
    </dx:ASPxHtmlEditor>
</asp:Content>
