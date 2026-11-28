<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Adaptivity_Toolbar" Codebehind="Toolbar_AdaptivitySettings.ascx.cs" %>
<%--EndHide--%>
<div class="card m-3">
    <div class="card-header p-0">
        <dx:BootstrapToolbar runat="server" ID="toolbar1">
            <SettingsBootstrap RemoveItemBackgrounds="true" />
            <SettingsAdaptivity Enabled="true" Title="New article" EnableCollapseRootItemsToIcons="true" MinRootItemsCount="4" />
            <Items>
                <dx:BootstrapToolbarItem Name="Paste" Text="Paste" IconCssClass="fa fa-paste" />
                <dx:BootstrapToolbarItem Name="Cut" Text="Cut" IconCssClass="fa fa-cut" />
                <dx:BootstrapToolbarItem Name="Copy" Text="Copy" IconCssClass="fa fa-copy" />
                <dx:BootstrapToolbarItem BeginGroup="true" Name="Undo" IconCssClass="fa fa-undo" />
                <dx:BootstrapToolbarItem Name="Redo" IconCssClass="fa fa-redo" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="font-bold" BeginGroup="true" Name="Bold" IconCssClass="fa fa-bold" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="font-italic" Name="Italic" IconCssClass="fa fa-italic" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="font-underline" Name="Underline" IconCssClass="fa fa-underline" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="font-strikethrough" Name="Strikethough" IconCssClass="fa fa-strikethrough" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" BeginGroup="true" GroupName="align" IconCssClass="fa fa-align-left" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="align" IconCssClass="fa fa-align-center" />
                <dx:BootstrapToolbarItem AdaptivePriority="1" GroupName="align" IconCssClass="fa fa-align-right" />
                <dx:BootstrapToolbarItem BeginGroup="true" Name="InsertImage" AdaptiveText="Insert Image" IconCssClass="fa fa-image" />
                <dx:BootstrapToolbarItem Name="InsertLink" AdaptiveText="Insert Hyperlink" IconCssClass="fa fa-link"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem AdaptivePriority="1" BeginGroup="true" AdaptiveText="Help" IconCssClass="fa fa-question-circle" />
            </Items>
        </dx:BootstrapToolbar>
    </div>
<%--BeginHide--%>
    <div class="card-body p-3">
        <p class="bg-light p3 m-3"><br /></p>
        <p class="bg-light p3 m-3"><br /></p>
        <p class="bg-light p3 m-3"><br /></p>
    </div>
<%--EndHide--%>
</div>
