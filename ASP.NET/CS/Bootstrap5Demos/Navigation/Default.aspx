<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Overview" Codebehind="Default.aspx.cs" %>
<%@ Register Src="~/Editors/LoginForm.ascx" TagPrefix="demo" TagName="LoginForm" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <asp:ScriptManager runat="server" ID="ScriptManager"></asp:ScriptManager>
        <div class="overview-panel">
            <div class="o-header row">
                <div class="col-10">
                    <dx:BootstrapMenu ID="OverviewMenu" runat="server" ShowPopOutImages="true">
                        <Items>
                            <dx:BootstrapMenuItem Text="Home">
                            </dx:BootstrapMenuItem>
                            <dx:BootstrapMenuItem Text="Products" Selected="true">
                                <Items>
                                    <dx:BootstrapMenuItem Text="WinForms">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="ASP.NET" Selected="true">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="ASP.NET MVC">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="Bootstrap">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="WPF">
                                    </dx:BootstrapMenuItem>
                                </Items>
                            </dx:BootstrapMenuItem>
                            <dx:BootstrapMenuItem Text="Support">
                                <Items>
                                    <dx:BootstrapMenuItem Text="Knowledge Base">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="Documentation">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="Support Center">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="Newsgroups">
                                    </dx:BootstrapMenuItem>
                                    <dx:BootstrapMenuItem Text="Best Practicies">
                                    </dx:BootstrapMenuItem>
                                </Items>
                            </dx:BootstrapMenuItem>
                        </Items>
                    </dx:BootstrapMenu>
                </div>
                <div class="col text-right">
                    <dx:BootstrapButton runat="server" ID="btnLogin" ClientIDMode="Static" Text="Login" AutoPostBack="false">
                        <SettingsBootstrap RenderOption="Link" />
                    </dx:BootstrapButton>
                </div>
            </div>
            <div class="o-body clearfix">
                <div>
                    <dx:BootstrapTreeView ID="OverviewTreeView" runat="server">
                        <Nodes>
                            <dx:BootstrapTreeViewNode Text="Office Inspired" Expanded="true">
                                <Nodes>
                                    <dx:BootstrapTreeViewNode Text="Grid View">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Spreadsheet">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Rich Text Editor">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Scheduler">
                                    </dx:BootstrapTreeViewNode>
                                </Nodes>
                            </dx:BootstrapTreeViewNode>
                            <dx:BootstrapTreeViewNode Text="Analitics">
                                <Nodes>
                                    <dx:BootstrapTreeViewNode Text="Charting">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Gauges">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="PivotGrid">
                                    </dx:BootstrapTreeViewNode>
                                </Nodes>
                            </dx:BootstrapTreeViewNode>
                            <dx:BootstrapTreeViewNode Text="Navigation">
                                <Nodes>
                                    <dx:BootstrapTreeViewNode Text="Menu">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Navigation Bar">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="Tab Control">
                                    </dx:BootstrapTreeViewNode>
                                    <dx:BootstrapTreeViewNode Text="TreeView">
                                    </dx:BootstrapTreeViewNode>
                                </Nodes>
                            </dx:BootstrapTreeViewNode>
                        </Nodes>
                    </dx:BootstrapTreeView>
                </div>
                <asp:UpdatePanel runat="server" class="container-fluid d-none d-md-block">
                    <ContentTemplate>
                        <div class="row">
                            <asp:Repeater runat="server" ID="fvNews" DataSourceID="NewsDataSource">
                                <ItemTemplate>
                                    <div class="col-lg-6 text-muted small">
                                        <h5><%# XPath("@Title") %></h5>
                                        <p><%# XPath("Description") %></p>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                        <dx:BootstrapPager ID="OverviewPager" runat="server" NumericButtonCount="5" ItemCount="10" ItemsPerPage="2" OnPageIndexChanged="Pager1_PageIndexChanged">
                            <CssClasses PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Control="float-right" />
                        </dx:BootstrapPager>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <div class="o-footer">
            </div>
        </div>
        <dx:BootstrapPopupControl runat="server" ID="LoginPopup" Modal="true" PopupElementCssSelector="#btnLogin" Width="500px"
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Welcome to DevExpress">
            <HeaderContentTemplate>
                <h3 class="modal-title pull-left"><%# Eval("HeaderText") %></h3>
            </HeaderContentTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <demo:LoginForm runat="server" ID="LoginForm" />
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <asp:XmlDataSource runat="server" ID="NewsDataSource" DataFile="~\App_Data\News.xml" XPath="/News/*"></asp:XmlDataSource>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
