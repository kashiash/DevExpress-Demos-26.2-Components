<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Common_Compliance" Codebehind="Compliance.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .wrapper {
            width: 30%;
            max-width: 300px;
            min-width: 240px;
            float: left;
            vertical-align: top;
            padding-right: 36px;
        }
        main .dxnbLite {
            padding: 0;
        }
        main .dx-acc-r {
            display: block;
            padding: 13px 0;
        }
        main .control-section {
            padding-bottom: 0!important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomTopAreaHolder">
    <dx:SkipRepetitiveNavigationLinksControl ID="SkipRepetitiveNavigationLinksControl1" runat="server" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="control-section-margin-bottom">
        <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="ASPxMenu:"></dx:ASPxLabel>
        <div class="dxAIFE" tabindex="0">main content</div>
        <dx:ASPxMenu ID="menu" runat="server" AccessibilityCompliant="true"
            ShowPopOutImages="true" DataSourceID="XmlDataSource1" />
    </div>
    <div class="control-section-margin-bottom wrapper">
        <dx:ASPxLabel ID="navBarLabel" runat="server" Text="ASPxNavBar:"></dx:ASPxLabel>
        <dx:ASPxNavBar ID="navBar" runat="server" AccessibilityCompliant="true" DataSourceID="XmlDataSource2" />
    </div>
    <div class="control-section-margin-bottom wrapper">
        <dx:ASPxLabel ID="treeViewLabel" runat="server" Text="ASPxTreeView:"></dx:ASPxLabel>
        <dx:ASPxTreeView ID="treeView" runat="server" AccessibilityCompliant="true" AllowCheckNodes="true"
            DataSourceID="XmlDataSource3" />
    </div>
    <div class="control-section-margin-bottom wrapper">
        <dx:ASPxLabel ID="buttonLabel" runat="server" AssociatedControlID="popupMenuButton" Text="ASPxPopupMenu:"></dx:ASPxLabel>
        <dx:ASPxButton ID="popupMenuButton" runat="server" Text="Click to open popup menu" AccessibilityCompliant="true" AutoPostBack="false">
            <ClientSideEvents Click="function(s, e) { popupMenu.Show(); }" />
        </dx:ASPxButton>
    </div>
        <dx:ASPxPopupMenu ID="popupMenu" runat="server" ClientInstanceName="popupMenu" AccessibilityCompliant="true"
            ShowPopOutImages="True" PopupElementID="popupMenuButton" PopupAction="LeftMouseClick"
            PopupHorizontalAlign="OutsideRight" PopupVerticalAlign="TopSides" DataSourceID="XmlDataSource1" />
        <dx:AccessibilityValidatorLink ID="ValidatorLink" runat="server" />
        <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/Menu/SimpleMenu.xml"
            XPath="/mainmenu/item" />
        <asp:XmlDataSource ID="XmlDataSource2" runat="server" DataFile="~/App_Data/NavBar/SimpleNavBar.xml"
            XPath="/groups/group" />
        <asp:XmlDataSource ID="XmlDataSource3" runat="server" DataFile="~/App_Data/TreeView/SimpleTreeView.xml"
            XPath="/nodes/node" />
</asp:Content>
