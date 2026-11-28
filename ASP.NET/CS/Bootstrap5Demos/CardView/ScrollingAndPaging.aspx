<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_ScrollingAndPaging" Codebehind="ScrollingAndPaging.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="VerticalScrolling">
        <dx:BootstrapCardView ID="CardViewVerticalScrolling" runat="server" Width="100%"
            DataSourceID="ProductsDataSource">
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="ProductName" />
                <dx:BootstrapCardViewTextColumn FieldName="Category.CategoryName" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapCardViewCheckColumn FieldName="Discontinued" />
            </Columns>
            <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="368" />
            <SettingsPager NumericButtonCount="6" ItemsPerPage="4"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EndlessPaging">
        <dx:BootstrapCardView ID="CardViewEndlessPaging" runat="server" Width="100%"
            DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="ProductName" />
                <dx:BootstrapCardViewTextColumn FieldName="Category.CategoryName" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapCardViewCheckColumn FieldName="Discontinued" />
            </Columns>
            <SettingsPager ItemsPerPage="2" Mode="EndlessPaging" />
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EndlessPagingOnPageScroll">
        <dx:BootstrapCardView ID="CardViewEndlessPagingOnPageScroll" runat="server" Width="100%"
            DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="ProductName" />
                <dx:BootstrapCardViewTextColumn FieldName="Category.CategoryName" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapCardViewCheckColumn FieldName="Discontinued" />
            </Columns>
            <SettingsPager ItemsPerPage="2" Mode="EndlessPaging" EndlessPagingMode="OnScroll" />
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" Include="Category" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Products" />
</asp:Content>
