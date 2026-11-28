<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.NavBar_EnableCallBacks" Codebehind="EnableCallBacks.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function NBChangeExpanded(expand) {
            if(expand)
                ASPxNavBarClientControl.ExpandAll();
            else
                ASPxNavBarClientControl.CollapseAll();
        }
    </script>
    <%--end highlighted block--%>
    <style>
        .custom-nav-bar {
            width: 100%;
            padding: 0;
        }
        .custom-nav-bar .dxnb-content {
            padding: 5px!important;
        }
        .custom-nav-bar .dxnb-content > img {
            float: left;
            width: 50%;
            margin-right: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPopupMenu ID="ASPxPopupMenu1" runat="server" PopupElementID="ASPxNavBar1">
        <ClientSideEvents ItemClick="function(s, e) { NBChangeExpanded(e.item.name == 'expand'); }"></ClientSideEvents>
        <Items>
            <dx:MenuItem Text="Expand All" Name="expand">
            </dx:MenuItem>
            <dx:MenuItem BeginGroup="True" Text="Collapse All" Name="collapse">
            </dx:MenuItem>
        </Items>
    </dx:ASPxPopupMenu>
    <dx:ASPxNavBar ID="ASPxNavBar1" runat="server" CssClass="custom-nav-bar" ClientInstanceName="ASPxNavBarClientControl" DataSourceID="XmlDataSource1" EnableCallBacks="True">
        <GroupHeaderTemplate>
            <%# Container.EvalDataItem("View") %>
        </GroupHeaderTemplate>
        <GroupContentTemplate>
            <img src='<%# ResolveUrl(Container.EvalDataItem("BigImageUrl").ToString()) %>' alt='<%# Container.EvalDataItem("View") %>' />
            <span><%# Container.EvalDataItem("Description") %></span>
        </GroupContentTemplate>
    </dx:ASPxNavBar>
    <p class="Note">
        <strong>Note</strong>: The sample pictures which are used in this demo were created with our
        <a href="https://www.devexpress.com/products/net/controls/winforms/chart/" target="_blank">XtraCharts</a> suite.
    </p>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/Charts.xml" XPath="//Chart" />
</asp:Content>
