<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GettingStarted" Codebehind="GettingStarted.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <asp:Repeater runat="server" ID="GettingStartedSections">
        <ItemTemplate>
            <h2 id="<%# Eval("Key") %>"><a class="alink icon icon-link" href="<%# ResolveUrl(BootstrapUtils.GenerateGettingStartedSectionUrl((GettingStartedSectionModel)Container.DataItem)) %>" target="_top"></a><%# Eval("Title") %></h2>
            <%# GetProcessedDescription(GetDataItem()) %>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
