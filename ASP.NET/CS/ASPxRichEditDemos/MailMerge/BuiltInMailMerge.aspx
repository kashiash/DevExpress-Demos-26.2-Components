<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoBuiltInMailMerge" Codebehind="BuiltInMailMerge.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" DataSourceID="entityDataSource" ActiveTabIndex="5"
        runat="server" Width="100%" Height="500px" ShowConfirmOnLosingChanges="false"
        OnPreRender="DemoRichEdit_PreRender">
    </dx:ASPxRichEdit>
    <ef:EntityDataSource runat="server" ID="entityDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
