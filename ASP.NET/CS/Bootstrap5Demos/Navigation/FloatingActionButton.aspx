<%@ Page Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_FloatingActionButton" Codebehind="FloatingActionButton.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultFloatingActionButton">
        <script type="text/javascript">
            function onDefaulFloatingActionButtonActiontInit(s, e) {
                $("#default-fab > .card").mCustomScrollbar({
                    theme: "minimal-dark",
                    scrollInertia: 300
                });
            }
            function onDefaultFloatingActionButtonActionItemClick(s, e) {
                dxbsDemo.showToast("The button has been clicked.");
            }
        </script>
        <%--BeginCollapse--%>
        <div class="row justify-content-start">
            <div class="col" style="max-width: 420px;" id="default-fab">
                <div class="card dx-fab-demo-container-height" style="height: 230px;">
                    <div class="card-body p-3" style="overflow:hidden">
                        <div class="row align-items-center">
                            <div class="col dx-fab-demo-image"></div>
                            <div class="col">
                                <div class="dx-fab-demo-caption" style="max-width: 140px;"></div>
                                <div class="dx-fab-demo-content" style="max-width: 180px;"></div>
                            </div>
                        </div>
                        <div class="row align-items-center">
                            <div class="col dx-fab-demo-image"></div>
                            <div class="col">
                                <div class="dx-fab-demo-caption" style="max-width: 80px;"></div>
                                <div class="dx-fab-demo-content" style="max-width: 120px;"></div>
                            </div>
                        </div>
                        <div class="row align-items-center">
                            <div class="col dx-fab-demo-image"></div>
                            <div class="col">
                                <div class="dx-fab-demo-caption" style="max-width: 160px;"></div>
                                <div class="dx-fab-demo-content" style="max-width: 190px;"></div>
                            </div>
                        </div>
                        <div class="row align-items-center">
                            <div class="col dx-fab-demo-image"></div>
                            <div class="col">
                                <div class="dx-fab-demo-caption" style="max-width: 190px;"></div>
                                <div class="dx-fab-demo-content"></div>
                            </div>
                        </div>
                        <div class="row align-items-center">
                            <div class="col dx-fab-demo-image"></div>
                            <div class="col">
                                <div class="dx-fab-demo-caption" style="max-width: 150px;"></div>
                                <div class="dx-fab-demo-content" style="max-width: 230px;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABDefault" runat="server" ContainerCssSelector="#default-fab" InitialActionContext="c1" HorizontalMargin="35">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
            <ClientSideEvents Init="onDefaulFloatingActionButtonActiontInit" ActionItemClick="onDefaultFloatingActionButtonActionItemClick" />
        </dx:BootstrapFloatingActionButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ActionGroup">
        <script type="text/javascript">
            function onFloatingActionButtonActionItemClick(s, e) {
                dxbsDemo.showToast("The '" + e.actionName + "' action item has been clicked.");
            }
            function onActionGroupInit(s, e) {
                s.SetActionContext("c1", true);
            }
        </script>
        <%--BeginCollapse--%>
        <div class="dx-fab-demo-container-height"></div>
        <div class="card border-0">
            <div class="card-body p-0" style="max-width: 230px;" id="action-group"></div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABActionGroup" runat="server" ContainerCssSelector="#action-group">
            <ClientSideEvents Init="onActionGroupInit" />
            <Items>
                <dx:BootstrapFABActionGroup ContextName="c1" ExpandIconCssClass="far fa-comments">
                    <Items>
                        <dx:BootstrapFABActionItem ActionName="comment" Text="Comment" IconCssClass="far fa-comment"></dx:BootstrapFABActionItem>
                        <dx:BootstrapFABActionItem ActionName="like" Text="Like" IconCssClass="far fa-thumbs-up"></dx:BootstrapFABActionItem>
                    </Items>
                </dx:BootstrapFABActionGroup>
            </Items>
            <ClientSideEvents ActionItemClick="onFloatingActionButtonActionItemClick"  />
        </dx:BootstrapFloatingActionButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TextVisibilityMode">
        <%--BeginCollapse--%>
        <div class="row">
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        TextVisibilityMode = "Hidden"
                    </div>
                    <div class="card-body" id="hidden-mode"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        TextVisibilityMode = "OnHover"
                    </div>
                    <div class="card-body" id="on-hover-mode"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        TextVisibilityMode = "Always"
                    </div>
                    <div class="card-body" id="always-mode"></div>
                </div>
            </div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABTextVisibilityModeHidden" runat="server" ContainerCssSelector="#hidden-mode" InitialActionContext="c1" TextVisibilityMode="Hidden">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1" Text="Create Item"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--BeginCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABTextVisibilityModeOnHover" runat="server" ContainerCssSelector="#on-hover-mode" InitialActionContext="c1" TextVisibilityMode="OnHover">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1" Text="Create Item"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <dx:BootstrapFloatingActionButton ID="FABTextVisibilityModeAlways" runat="server" ContainerCssSelector="#always-mode" InitialActionContext="c1" TextVisibilityMode="Always">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1" Text="Create Item"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--EndCollapse--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HorizontalPosition">
        <%--BeginCollapse--%>
        <div class="row">
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                         HorizontalPosition = "LeftEdge"
                    </div>
                    <div class="card-body" id="left-edge-position"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                         HorizontalPosition = "Left"
                    </div>
                    <div class="card-body" id="left-position"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        HorizontalPosition = "Center"
                    </div>
                    <div class="card-body" id="center-position"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        HorizontalPosition = "Right"
                    </div>
                    <div class="card-body" id="right-position"></div>
                </div>
            </div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABHorizontalPositionLeftEdge" runat="server" ContainerCssSelector="#left-edge-position" InitialActionContext="c1" HorizontalPosition="LeftEdge">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--BeginCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABHorizontalPositionLeft" runat="server" ContainerCssSelector="#left-position" InitialActionContext="c1" HorizontalPosition="Left" HorizontalMargin="0">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <dx:BootstrapFloatingActionButton ID="FABHorizontalPositionCenter" runat="server" ContainerCssSelector="#center-position" InitialActionContext="c1" HorizontalPosition="Center">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <dx:BootstrapFloatingActionButton ID="FABHorizontalPositionRight" runat="server" ContainerCssSelector="#right-position" InitialActionContext="c1" HorizontalPosition="Right">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--EndCollapse--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="VerticalPosition">
        <%--BeginCollapse--%>
        <div class="row">
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        VerticalPosition = "Bottom"
                    </div>
                    <div class="card-body" id="bottom-position"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        VerticalPosition = "Top"
                    </div>
                    <div class="card-body" id="top-position"></div>
                </div>
            </div>
            <div class="col">
                <div class="card dx-fab-demo-container-height">
                    <div class="card-header">
                        VerticalPosition = "TopEdge"
                    </div>
                    <div class="card-body" id="top-edge-position"></div>
                </div>
            </div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABVerticalPositionBottom" runat="server" ContainerCssSelector="#bottom-position" InitialActionContext="c1" VerticalPosition="Bottom">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--BeginCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABVerticalPositionTop" runat="server" ContainerCssSelector="#top-position" InitialActionContext="c1" VerticalPosition="Top">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <dx:BootstrapFloatingActionButton ID="FABVerticalPositionTopEdge" runat="server" ContainerCssSelector="#top-edge-position" InitialActionContext="c1" VerticalPosition="TopEdge">
            <Items>
                <dx:BootstrapFABAction ActionName="a1" ContextName="c1"></dx:BootstrapFABAction>
            </Items>
        </dx:BootstrapFloatingActionButton>
        <%--EndCollapse--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RenderOption">
        <%--BeginCollapse--%>
        <script>
            function onApplyLayout(index) {
                fab.SetActionContext(index);
            }
        </script>
        <div class="form-inline">
            <dx:BootstrapComboBox runat="server" ID="cbFields" ValueType="System.String" SelectedIndex="6" Caption="RenderOption">
                <Items>
                    <dx:BootstrapListEditItem Text="Danger" Value="cDanger" />
                    <dx:BootstrapListEditItem Text="Dark" Value="cDark" />
                    <dx:BootstrapListEditItem Text="Info" Value="cInfo" />
                    <dx:BootstrapListEditItem Text="Light" Value="cLight" />
                    <dx:BootstrapListEditItem Text="Primary" Value="cPrimary" />
                    <dx:BootstrapListEditItem Text="Secondary" Value="cSecondary" />
                    <dx:BootstrapListEditItem Text="Success" Value="cSuccess" />
                    <dx:BootstrapListEditItem Text="Warning" Value="cWarning" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s) { onApplyLayout(s.GetValue()); }" />
            </dx:BootstrapComboBox>
        </div>
        <div style="height: 55px;"></div>
        <div class="card border-0">
            <div class="card-body" id="render-option"></div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="FABRenderOption" ClientInstanceName="fab" runat="server" ContainerCssSelector="#render-option" InitialActionContext="cSuccess"
            HorizontalPosition="Left" HorizontalMargin="0">
            <Items>
                <dx:BootstrapFABAction ActionName="action" ContextName="cDanger">
                    <SettingsBootstrap RenderOption="Danger" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cDark">
                    <SettingsBootstrap RenderOption="Dark" />
                </dx:BootstrapFABAction>
                <%--BeginCollapse--%>
                <dx:BootstrapFABAction ActionName="action" ContextName="cInfo">
                    <SettingsBootstrap RenderOption="Info" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cLight">
                    <SettingsBootstrap RenderOption="Light" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cPrimary">
                    <SettingsBootstrap RenderOption="Primary" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cSecondary">
                    <SettingsBootstrap RenderOption="Secondary" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cSuccess">
                    <SettingsBootstrap RenderOption="Success" />
                </dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="action" ContextName="cWarning">
                    <SettingsBootstrap RenderOption="Warning" />
                </dx:BootstrapFABAction>
                 <%--EndCollapse--%>
            </Items>
        </dx:BootstrapFloatingActionButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badge">
        <script>
            function onInit(s, e) {
                s.SetActionContext("messages", true);
            }
        </script>
        <%--BeginCollapse--%>
        <div class="dx-fab-demo-container-height"></div>
        <div class="card border-0">
            <div class="card-body" style="max-width: 240px;" id="fab-badge"></div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapFloatingActionButton ID="BootstrapFloatingActionButton1" runat="server" ContainerCssSelector="#fab-badge" TextVisibilityMode="Always">
            <ClientSideEvents Init="onInit" />
            <Items>
                <dx:BootstrapFABActionGroup ContextName="messages" Text="Messages">
                    <Badge Text="19" CssClass="bg-light text-dark" />
                    <Items>
                        <dx:BootstrapFABActionItem ActionName="telegram" Text="Telegram" IconCssClass="fab fa-telegram">
                            <Badge Text="14" CssClass="bg-danger" />
                        </dx:BootstrapFABActionItem>
                        <dx:BootstrapFABActionItem ActionName="skype" Text="Skype" IconCssClass="fab fa-skype">
                            <Badge Text="5" CssClass="bg-danger" />
                        </dx:BootstrapFABActionItem>
                        <dx:BootstrapFABActionItem ActionName="facebook" Text="Facebook" IconCssClass="fab fa-facebook">
                        </dx:BootstrapFABActionItem>
                    </Items>
                </dx:BootstrapFABActionGroup>
            </Items>
        </dx:BootstrapFloatingActionButton>
    </demo:BootstrapDemoItem>
</asp:Content>
