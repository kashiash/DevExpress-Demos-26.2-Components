<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Shared_SideBar" Codebehind="SideBar.ascx.cs" %>
<%@ Register TagName="Search" Src="~/Shared/Search.ascx" TagPrefix="demo" %>
<section id="sidebar">
    <div class="sidebar-body">
        <demo:Search runat="server" ID="Search"></demo:Search>
        <dx:BootstrapTreeView runat="server" ID="navTreeView" ClientInstanceName="navTreeView"
            ClientIDMode="Static" Target="_top">
            <ClientSideEvents ExpandedChanging="function(s, e) { dxbsDemo.expandedChanging(s, e); }" NodeClick="function(s, e) { dxbsDemo.onSideBarNodeClick(s, e); }" />
            <CssClasses IconCollapseNode="fa fa-angle-down" IconExpandNode="fa fa-angle-right" />
        </dx:BootstrapTreeView>
    </div>
    <div class="sidebar-footer d-md-none">
        <ul class="nav flex-column" id="bottomNav">
            <li class="nav-item"><a href="<%= DevExpress.Web.Demos.Bootstrap.DemoUtils.TryUrl %>" class="nav-link"><span class="image icon icon-download"></span><span>Free Trial</span></a></li>
            <li class="nav-item"><a href="<%= DevExpress.Web.Demos.Bootstrap.DemoUtils.BuyUrl %>" class="nav-link"><span class="image icon icon-buy"></span><span>Buy</span></a></li>
        </ul>
    </div>
</section>
