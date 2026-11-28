<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_MailMerging" Codebehind="MailMerging.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MailMerging">
        <dx:BootstrapRichEdit ID="RichEditMailMerging" runat="server" ShowConfirmOnLosingChanges="false" Height="500px" 
            DataSourceID="DataSourceMailMerging" ActiveTabIndex="5" ViewMergedData="true" ViewStateMode="Enabled">
        </dx:BootstrapRichEdit>
        <ef:EntityDataSource runat="server" ID="DataSourceMailMerging" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees" />
    </demo:BootstrapDemoItem>
</asp:Content>
