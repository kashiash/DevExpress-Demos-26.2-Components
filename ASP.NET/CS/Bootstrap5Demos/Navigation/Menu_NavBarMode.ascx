<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Menu_NavBarMode" Codebehind="Menu_NavBarMode.ascx.cs" %>
<%--EndHide--%>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary text-white">
    <a class="navbar-brand" href="#" >Menu Demo</a>
    <button class="navbar-toggler navbar-toggler-right" type="button" data-bs-toggle="collapse" data-bs-target=".menuContainer">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse menuContainer">
        <dx:BootstrapMenu ID="MenuNavBarMode" runat="server" ShowPopOutImages="True">
            <CssClasses Control="ms-auto" />
            <SettingsBootstrap NavbarMode="true" ></SettingsBootstrap>
            <Items>
                <%--BeginCollapse--%>
                <dx:BootstrapMenuItem Text="Home">
                    <Items>
                        <dx:BootstrapMenuItem Text="News">
                            <Items>
                                <dx:BootstrapMenuItem Text="For Developers">
                                </dx:BootstrapMenuItem>
                                <dx:BootstrapMenuItem Text="Website news">
                                </dx:BootstrapMenuItem>
                            </Items>
                        </dx:BootstrapMenuItem>
                        <dx:BootstrapMenuItem Text="Our Mission">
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
    </div>
</nav>
<%--BeginHide--%>
<div class="text-muted position-absolute" style="top: 50%; left:calc(50% - 3em)">Demo Content</div>
<%--EndHide--%>
