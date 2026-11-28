<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Menu" MaintainScrollPositionOnPostback="true" Codebehind="Menu.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultMenu">
        <dx:BootstrapMenu ID="MenuDefault" runat="server" ShowPopOutImages="true">
            <Items>
                <dx:BootstrapMenuItem Text="Home" IconCssClass="fa fa-home">
                    <Items>
                        <dx:BootstrapMenuItem Text="News">
                            <Items>
                                <dx:BootstrapMenuItem Text="For Developers">
                                </dx:BootstrapMenuItem>
                                <dx:BootstrapMenuItem Text="Website news">
                                </dx:BootstrapMenuItem>
                            </Items>
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Mission" BeginGroup="true">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Customers">
                        </dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Products">
                    <Items>
                        <dx:BootstrapMenuItem Text="Subscriptions / Packs">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text=".NET Windows Forms Components">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Reporting / Printing Suites">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="VCL Components and Tools">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="ASP.NET Components">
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
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="VerticalOrientation">
        <dx:BootstrapMenu ID="MenuVertical" runat="server" Orientation="Vertical">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-xs" />
            <%--EndHide--%>
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Home" IconCssClass="fa fa-home">
                    <Items>
                        <dx:BootstrapMenuItem Text="News">
                            <Items>
                                <dx:BootstrapMenuItem Text="For Developers">
                                </dx:BootstrapMenuItem>
                                <dx:BootstrapMenuItem Text="Website news">
                                </dx:BootstrapMenuItem>
                            </Items>
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Mission" BeginGroup="true">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Customers">
                        </dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Products">
                    <Items>
                        <dx:BootstrapMenuItem Text="Subscriptions / Packs">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text=".NET Windows Forms Components">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Reporting / Printing Suites">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="VCL Components and Tools">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="ASP.NET Components">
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
                <%--EndCollapse--%>
            </Items>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemAutoWidth">
        <dx:BootstrapMenu ID="MenuItemAutoWidth" runat="server" ItemAutoWidth="true" ShowPopOutImages="true">
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Home" IconCssClass="fa fa-home">
                    <Items>
                        <dx:BootstrapMenuItem Text="News">
                            <Items>
                                <dx:BootstrapMenuItem Text="For Developers">
                                </dx:BootstrapMenuItem>
                                <dx:BootstrapMenuItem Text="Website news">
                                </dx:BootstrapMenuItem>
                            </Items>
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Mission" BeginGroup="true">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Customers">
                        </dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Products">
                    <Items>
                        <dx:BootstrapMenuItem Text="Subscriptions / Packs">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text=".NET Windows Forms Components">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Reporting / Printing Suites">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="VCL Components and Tools">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="ASP.NET Components">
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
                <%--EndCollapse--%>
            </Items>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemSelection">
        <dx:BootstrapMenu ID="MenuSelection" runat="server" AllowSelectItem="true">
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Item 1" Selected="true"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 2"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 3"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 4">
                    <Items>
                        <dx:BootstrapMenuItem Text="Sub Item 1">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Sub Item 2">
                        </dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <%--EndCollapse--%>
            </Items>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemChecking">
        <dx:BootstrapMenu ID="MenuChecking" runat="server">
            <Items>
                <dx:BootstrapMenuItem Text="Item 1" GroupName="Group1"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item With Subitems">
                    <Items>
                        <dx:BootstrapMenuItem Text="Sub Item 1" GroupName="SubItemGroup1" Checked="true">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Sub Item 2" GroupName="SubItemGroup2">
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Sub Item 3" GroupName="SubItemGroup3">
                        </dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 3" GroupName="Group3" Checked="true"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 4" GroupName="Group4"></dx:BootstrapMenuItem>
            </Items>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="PopupMenu">
        <div id="default-popup-menu" class="popup-target popup-target-sm menu"></div>
        <dx:BootstrapPopupMenu ID="PopupMenu1" runat="server" PopupElementCssSelector="#default-popup-menu">
            <Items>
                <dx:BootstrapMenuItem Text="Copy" IconCssClass="fa fa-copy">
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Cut" IconCssClass="fa fa-cut">
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Paste" IconCssClass="fa fa-paste">
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Select All" BeginGroup="true">
                </dx:BootstrapMenuItem>
            </Items>
        </dx:BootstrapPopupMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NavBarMode">
        <demo:IFrameViewer runat="server" DemoUrl="~/Navigation/Menu_NavBarMode.ascx" Large="true" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <script type="text/javascript">
            function onItemWithBadgeClick(s, e) {
                if(e.item.GetBadgeText())
                    e.item.SetBadgeText("");
            }
        </script>
        <dx:BootstrapMenu runat="server" ID="MenuBadges">
            <Items>
                <dx:BootstrapMenuItem Text="Inbox">
                    <Badge Text="10" />
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Sent Items" />
                <dx:BootstrapMenuItem Text="Drafts">
                    <Badge Text="1" />
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Spam">
                    <Badge Text="3" />
                </dx:BootstrapMenuItem>
            </Items>
            <ClientSideEvents ItemClick="onItemWithBadgeClick" />
        </dx:BootstrapMenu> 
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostback">
        <script runat="server">
            Protected Sub MenuAutoPostBack_ItemClick(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapMenuItemEventArgs)
                DemoUtils.ShowToast(AutoPostback, String.Format("The '{0}' item has been clicked.", e.Item.Text))
            End Sub
        </script>
        <dx:BootstrapMenu ID="MenuAutoPostback" runat="server" AutoPostBack="true" OnItemClick="MenuAutoPostBack_ItemClick">
            <%--BeginCollapse--%>
            <Items>
                <dx:BootstrapMenuItem Text="Item 1"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 2"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 3"></dx:BootstrapMenuItem>
            </Items>
            <%--EndCollapse--%>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapMenu ID="MenuDataBinding" runat="server" DataSourceID="MenuDataSource" TextField="Title" Orientation="Vertical">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
        </dx:BootstrapMenu>
        <asp:XmlDataSource ID="MenuDataSource" runat="server" DataFile="~/App_Data/HelpNav.xml" XPath="/namespace/*"></asp:XmlDataSource>
    </demo:BootstrapDemoItem>

    <demo:BootstrapDemoItem ID="Templates" runat="server">
        <dx:BootstrapMenu runat="server" ID="MenuTemplates">
            <%--BeginHide--%>
            <CssClasses Control="nav-templated" />
            <%--EndHide--%>
            <ItemTextTemplate>
                <span class="badge pull-right">1</span>
            </ItemTextTemplate>
            <SubMenuTemplate>
                <h4 class="mt-0"><%#Container.Item.Text%></h4>
                <hr />
                <div class="p-3 d-flex">
                    <div class="me-3">
                        <span class="fa fa-bell text-info"></span>
                    </div>
                    <div>
                        <p class="text-justify text-info">
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus.
                        </p>
                    </div>
                </div>
            </SubMenuTemplate>
            <Items>
                <dx:BootstrapMenuItem Text="My Blog" IconCssClass="fa fa-3x fa-home" />
                <dx:BootstrapMenuItem Text="Posts" IconCssClass="fa fa-3x fa-pencil-alt" />
                <dx:BootstrapMenuItem Text="Comments" IconCssClass="fa fa-3x fa-comments" />
            </Items>
        </dx:BootstrapMenu>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onPopUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PopUp');
            }
            function onCloseUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'CloseUp');
            }
            function onItemMouseOver(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemMouseOver');
            }
            function onItemMouseOut(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemMouseOut');
            }
            function onItemClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemClick');
            }
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
        </script>
        <dx:BootstrapMenu ID="MenuClientSideEvents" runat="server">
            <ClientSideEvents 
                PopUp="onPopUp"
                CloseUp="onCloseUp"
                ItemMouseOver="onItemMouseOver"
                ItemMouseOut="onItemMouseOut"
                ItemClick="onItemClick" 
                Init="onInit" />
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Item 1">
                    <Items>
                        <dx:BootstrapMenuItem Text="SubItem 1">
                            <Items>
                                <dx:BootstrapMenuItem Text="SubItem 4"></dx:BootstrapMenuItem>
                            </Items>
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="SubItem 2"></dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="SubItem 3"></dx:BootstrapMenuItem>
                    </Items>
                </dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 2"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 3"></dx:BootstrapMenuItem>
                <%--EndCollapse--%>
            </Items>
        </dx:BootstrapMenu>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ItemClick ItemMouseOver ItemMouseOut PopUp CloseUp" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="ClientSideAPI" runat="server">
        <dx:BootstrapMenu ID="MenuClientSideAPI" ClientInstanceName="menu" AllowSelectItem="true" runat="server">
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Item 1"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 2"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 3" IconCssClass="fa fa-cogs"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 4"></dx:BootstrapMenuItem>
                <dx:BootstrapMenuItem Text="Item 5"></dx:BootstrapMenuItem>
                <%--EndCollapse--%>
            </Items>
        </dx:BootstrapMenu>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>