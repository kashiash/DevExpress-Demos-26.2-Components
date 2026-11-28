<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.NavBar_Templates" Codebehind="Templates.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .group-title {
            margin: 2px 0px;
            font-weight: bold;
        }
        .dxnbLite .dxnb-header,
        .dxnbLite .dxnb-headerCollapsed {
            background-color: #f1f1f1;
            border: none;
        }
        .dxrpCW,
        .dxnbLite {
            padding: 0 !important;
        }
        .dxnb-header {
            background-color: rgb(199, 222, 247) !important;
        }
        .dxnb-gr {
            margin-bottom: 1px!important;
        }
        .dxnb-content {
            background-color: #ebf4fc;
            border: none !important;
        }
        .group-title a {
            display: inline-block;
        }
        .group-title a > img {
            width: 71px;
            height: 21px;
        }
        .group-title img {
            width: 21px;
            height: 21px;
        }
        .group-title .text {
            float: left;
            color: gray;
        }
        .group-title.expanded .text {
            color: black;
        }
        .group-title .button {
            float: right;
        }
        .content {
            margin: 5px;
            color: #818180;
        }
        .content-image {
            float: left;
            margin: 5px;
        }
        .dxnbLite .dxnb-header,
        .dxnbLite .dxnb-headerCollapsed {
            white-space: initial!important;
        }
    </style>
    <script>
        window.addEventListener('load', function() {
            var elements = document.querySelectorAll('.clickable')
            for(var i = 0, element = null; element = elements[i]; i++)
                element.addEventListener('click', function(e) { DXDemo.ShowScreenshotWindow(e, e.currentTarget ? e.currentTarget : e.srcElement) });
        })
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel runat="server" HeaderText="ASPxGrid Interactive Lessons">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxNavBar ID="ASPxNavBar1" runat="server" Width="100%" EnableTheming="false" EnableViewState="false" ShowExpandButtons="false" AutoCollapse="True" DataSourceID="XmlDataSource1">
                    <GroupContentTemplate>
                        <div class="content-image">
                            <a href='<%# Page.ResolveUrl(Eval("NavigateUrl").ToString()) %>' target="_blank" class="clickable">
                                <img src='<%# Page.ResolveUrl(Container.EvalDataItem("ImageUrl").ToString()) %>' alt="" />
                            </a>
                        </div>
                        <div class="right-content">
                            <%# GetText(Container.DataItem) %>
                        </div>
                    </GroupContentTemplate>
                    <GroupHeaderTemplate>
                        <div class="group-title expanded">
                            <span class="text">
                                <%# Eval("Text") %>
                            </span>
                            <span class="button">
                                <a href='<%# Page.ResolveUrl(Eval("NavigateUrl").ToString()) %>' target="_blank" class="clickable">
                                    <img src="Images/Lessons/bWatchCollapsed.gif" alt="" />
                                </a>
                                <img src="Images/Lessons/bExpand.gif" alt="Show details" />
                            </span>
                        </div>
                    </GroupHeaderTemplate>
                    <GroupHeaderTemplateCollapsed>
                        <div class="group-title">
                            <span class="text">
                                <%# Eval("Text") %>
                            </span>
                            <span class="button">
                                <a href='<%# Page.ResolveUrl(Eval("NavigateUrl").ToString()) %>' target="_blank" class="clickable">
                                    <img src="Images/Lessons/bWatchCollapsed.gif" alt="" />
                                </a>
                                <img src="Images/Lessons/bCollapse.gif" alt="" />
                            </span>
                        </div>
                    </GroupHeaderTemplateCollapsed>
                </dx:ASPxNavBar>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/NavBar/Lessons.xml" XPath="//LessonGroup"></asp:XmlDataSource>
</asp:Content>
