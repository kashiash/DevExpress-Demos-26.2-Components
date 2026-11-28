<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Pager" MaintainScrollPositionOnPostback="true" Codebehind="Pager.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <asp:ScriptManager runat="server" ID="ScriptManager"></asp:ScriptManager>
    <demo:BootstrapDemoItem runat="server" ID="DefaultPager">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerDefault" runat="server" NumericButtonCount="5" ItemCount="1000">
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WithPageSizeItem">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerPageSizeItem" runat="server" ItemCount="1000" NumericButtonCount="4">
                    <PageSizeItemSettings Visible="True"></PageSizeItemSettings>
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WithFirstAndLastButtons">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerFirstLastButtons" runat="server" ItemCount="1000" NumericButtonCount="4">
                    <FirstPageButton Visible="true"></FirstPageButton>
                    <LastPageButton Visible="true"></LastPageButton>
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WithoutSummary">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerWithoutSummary" runat="server" ItemCount="1000" NumericButtonCount="5">
                    <Summary Visible="false" />
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WithoutNumericButtons">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerWithoutNumericButtons" runat="server" ItemCount="1000" ShowNumericButtons="false">
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HideDisabledButtons">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerHideDisabledButtons" runat="server" ItemCount="1000" NumericButtonCount="5" ShowDisabledButtons="false">
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EllipsisMode">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapPager ID="PagerEllipsisMode" runat="server" ItemCount="1000" EllipsisMode="OutsideNumeric" NumericButtonCount="5" PageIndex="5">
                    <%--BeginHide--%>
                    <CssClasses PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" />
                    <%--EndHide--%>
                </dx:BootstrapPager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
