<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Layout_PageControl" MaintainScrollPositionOnPostback="true" Codebehind="PageControl.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultPageControl">
        <dx:BootstrapPageControl ID="PageControlDefault" runat="server">
            <TabPages>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl0" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Products">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl1" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Support">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl2" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
            </TabPages>
        </dx:BootstrapPageControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TabAlignment">
        <dx:BootstrapPageControl ID="PageControlTabAlignment" runat="server" TabAlign="Justify">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl3" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Products">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl4" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Support">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl5" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
            </TabPages>
        </dx:BootstrapPageControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <script type="text/javascript">
            function onTabWithBadgeClick(s, e) {
                if(e.tab.GetBadgeText())
                    e.tab.SetBadgeText("");
            }
        </script>
        <dx:BootstrapPageControl ID="PageControlTabBadges" runat="server">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl6" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Profile">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl7" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
                <dx:BootstrapTabPage Text="Messages">
                    <Badge Text="1" />
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl8" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
            </TabPages>
            <ClientSideEvents TabClick="onTabWithBadgeClick" />
        </dx:BootstrapPageControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadContentOnCallbacks">
        <dx:BootstrapPageControl ID="PageControlCallbacks" runat="server" EnableCallBacks="true" EnableCallbackAnimation="true">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl9" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Products">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl10" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Support">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl11" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
            </TabPages>
        </dx:BootstrapPageControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostBack">
        <dx:BootstrapPageControl ID="PageControlAutoPostBack" runat="server" AutoPostBack="true" OnActiveTabChanged="PageControlAutoPostBack_ActiveTabChanged">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl12" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Products">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl13" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Support">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl14" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
            </TabPages>
        </dx:BootstrapPageControl>
        <script runat="server">
            Protected Sub PageControlAutoPostBack_ActiveTabChanged(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapPageControlEventArgs)
                DemoUtils.ShowToast(AutoPostBack, String.Format("The '{0}' tab has been activated.", e.Tab.Text))
            End Sub
        </script>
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
        <dx:BootstrapPageControl runat="server" ID="PageControlTemplates" ActiveTabIndex="2">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl21" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Profile">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl22" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
                <dx:BootstrapTabPage Name="Messages" Text="Messages">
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
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl23" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
            </TabPages>
            <ClientSideEvents TabClick="onDropdownTabClick" />
        </dx:BootstrapPageControl>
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
        <dx:BootstrapPageControl ID="PageControlClientSideEvents" runat="server">
            <ClientSideEvents 
                Init="onInit"
                TabClick="onTabClick"
                ActiveTabChanging="onActiveTabChanging"
                ActiveTabChanged="onActiveTabChanged" />
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Home">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl18" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Products">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl19" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Support">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl20" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
            </TabPages>
        </dx:BootstrapPageControl>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init TabClick ActiveTabChanging ActiveTabChanged" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideAPI">
        <dx:BootstrapPageControl ID="PageControlClientSideAPI" runat="server" ClientInstanceName="pageControl">
            <TabPages>
                <%--BeginCollapse--%>
                <dx:BootstrapTabPage Text="Tab 1" ActiveTabIconCssClass="fa fa-check">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl15" runat="server" SupportsDisabledAttribute="True">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Tab 2" ActiveTabIconCssClass="fa fa-check">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl16" runat="server" SupportsDisabledAttribute="True">
                            <p>Quisque imperdiet risus quis nisl vulputate, a pharetra tortor ornare. Ut mi lectus, porttitor quis semper eu, lacinia id leo. Sed in nisl a neque consequat ultrices. Aliquam non sagittis nulla, nec tempus nibh. Cras aliquam nulla in elit iaculis accumsan. Ut eu lorem sagittis, volutpat arcu eu, mollis elit. Suspendisse aliquet magna diam, nec tristique mi cursus eu. Donec venenatis cursus ipsum, ut egestas turpis sodales vitae.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <dx:BootstrapTabPage Text="Tab 3" ActiveTabIconCssClass="fa fa-check">
                    <ContentCollection>
                        <dx:ContentControl ID="ContentControl17" runat="server" SupportsDisabledAttribute="True">
                            <p>Aenean gravida tristique velit ac ornare. Maecenas ultricies metus sit amet ligula malesuada, in faucibus nulla cursus. Aenean sit amet vulputate lorem, commodo suscipit nulla. Nunc non vulputate nibh. Nam sapien magna, accumsan id dui sit amet, euismod rhoncus nulla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis feugiat augue. Sed turpis nibh, porta quis congue ut, mattis id purus. Donec auctor felis sit amet orci ornare, aliquet ultrices ipsum lacinia.</p>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapTabPage>
                <%--EndCollapse--%>
            </TabPages>
        </dx:BootstrapPageControl>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>