<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Tabs" MaintainScrollPositionOnPostback="true" Codebehind="Tabs.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultTabControl">
        <dx:BootstrapTabControl ID="TabControlDefault" runat="server">
            <Tabs>
                <dx:BootstrapTab Text="Home">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Products">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Support">
                </dx:BootstrapTab>
            </Tabs>
        </dx:BootstrapTabControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TabAlignment">
        <dx:BootstrapTabControl ID="TabControlAlignment" runat="server" TabAlign="Justify">
            <Tabs>
                <dx:BootstrapTab Text="Home">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Products">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Support">
                </dx:BootstrapTab>
            </Tabs>
        </dx:BootstrapTabControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <script type="text/javascript">
            function onTabWithBadgeClick(s, e) {
                if (e.tab.GetBadgeText())
                    e.tab.SetBadgeText("");
            }
        </script>
        <dx:BootstrapTabControl ID="TabControlBadges" runat="server">
            <Tabs>
                <dx:BootstrapTab Text="Home" />
                <dx:BootstrapTab Text="Profile" />
                <dx:BootstrapTab Text="Messages">
                    <Badge Text="1" />
                </dx:BootstrapTab>
            </Tabs>
            <ClientSideEvents TabClick="onTabWithBadgeClick" />
        </dx:BootstrapTabControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostBack">
        <dx:BootstrapTabControl ID="TabControlAutoPostBack" runat="server" AutoPostBack="true" OnActiveTabChanged="TabControlAutoPostBack_ActiveTabChanged">
            <Tabs>
                <dx:BootstrapTab Text="Home">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Products">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Support">
                </dx:BootstrapTab>
            </Tabs>
        </dx:BootstrapTabControl>
        <script runat="server">
            Protected Sub TabControlAutoPostBack_ActiveTabChanged(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapTabControlEventArgs)
                DemoUtils.ShowToast(AutoPostBack, String.Format("The '{0}' tab has been activated.", e.Tab.Text))
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapTabControl ID="TabControlDataBinding" runat="server" DataSourceID="TabControlDataSource"
            NavigateUrlField="id" NavigateUrlFormatString="~/Navigation/Tabs.aspx?id={0}#Data_Binding">
        </dx:BootstrapTabControl>
        <asp:XmlDataSource ID="TabControlDataSource" runat="server" DataFile="~/App_Data/Platforms.xml"
            XPath="//product"></asp:XmlDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Templates">
        <script type="text/javascript">
            function onDropdownTabClick(s, e) {
                if(e.tab.name == "Messages" && s.GetActiveTab() != e.tab) {
                    $(".nav-link.dropdown-toggle").dropdown("toggle");
                    e.htmlEvent.stopPropagation();
                }
            }
        </script>
        <dx:BootstrapTabControl runat="server" ID="TabControlTemplates" ActiveTabIndex="2">
            <Tabs>
                <dx:BootstrapTab Name="Home" Text="Home" />
                <dx:BootstrapTab Name="Profile" Text="Profile" />
                <dx:BootstrapTab Name="Messages" Text="Messages">
                    <ActiveTabTemplate>
                        <div class="dropdown">
                            <a href="#" class="nav-link active dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Messages</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="#">Inbox</a>
                                <a class="dropdown-item" href="#">Sent Items</a>
                                <a class="dropdown-item" href="#">Drafts</a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item" href="#">Spam</a>
                            </div>
                        </div>
                    </ActiveTabTemplate>
                </dx:BootstrapTab>
            </Tabs>
            <ClientSideEvents TabClick="onDropdownTabClick" />
        </dx:BootstrapTabControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onTabClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'TabClick');
            }
            function onActiveTabChanging(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ActiveTabChanging');
            }
            function onActiveTabChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ActiveTabChanged');
            }
        </script>
        <dx:BootstrapTabControl ID="TabControlClientSideEvents" runat="server">
            <ClientSideEvents
                Init="onInit"
                TabClick="onTabClick"
                ActiveTabChanging="onActiveTabChanging"
                ActiveTabChanged="onActiveTabChanged" />
            <Tabs>
                <dx:BootstrapTab Text="Home">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Products">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Support">
                </dx:BootstrapTab>
            </Tabs>
        </dx:BootstrapTabControl>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init TabClick ActiveTabChanging ActiveTabChanged" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideAPI">
        <dx:BootstrapTabControl ID="TabControlClientSideAPI" runat="server" ClientInstanceName="tabControl">
            <Tabs>
                <dx:BootstrapTab Text="Tab 1" ActiveTabIconCssClass="fa fa-check">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Tab 2" ActiveTabIconCssClass="fa fa-check">
                </dx:BootstrapTab>
                <dx:BootstrapTab Text="Tab 3" ActiveTabIconCssClass="fa fa-check">
                </dx:BootstrapTab>
            </Tabs>
        </dx:BootstrapTabControl>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>