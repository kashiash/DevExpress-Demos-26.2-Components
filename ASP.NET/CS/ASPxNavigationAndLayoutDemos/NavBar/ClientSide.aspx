<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.NavBar_ClientSide" Codebehind="ClientSide.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .custom-nav-bar {
            padding: 0;
            margin-bottom: 20px;
            width: 100%;
            max-width: 450px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxNavBar ID="ASPxNavBar1" runat="server" AllowSelectItem="True" EnableViewState="False" CssClass="custom-nav-bar">
        <GroupHeaderStyle HorizontalAlign="Left" />
        <ItemStyle HorizontalAlign="Left" />
        <ClientSideEvents ExpandedChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'ExpandedChanged') }"
            ExpandedChanging="function(s, e) { DXEventMonitor.Trace(s, e, 'ExpandedChanging') }"
            HeaderClick="function(s, e) { DXEventMonitor.Trace(s, e, 'HeaderClick') }" Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init') }"
            ItemClick="function(s, e) { DXEventMonitor.Trace(s, e, 'ItemClick') }" />
        <Groups>
            <dx:NavBarGroup Text="Products">
                <Items>
                    <dx:NavBarItem Text="Subscriptions / Packs" Name="packs" Selected="True">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text=".NET Windows Forms Components" Name="net">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text="Reporting / Printing Suites" Name="report">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text="VCL Components and Tools" Name="vcl">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text="ASP.NET Components" Name="asp">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
        </Groups>
    </dx:ASPxNavBar>
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ItemClick HeaderClick ExpandedChanging ExpandedChanged" EventLogWidth="540" />
</asp:Content>
