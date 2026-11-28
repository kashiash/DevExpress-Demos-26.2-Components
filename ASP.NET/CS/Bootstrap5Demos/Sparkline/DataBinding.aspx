<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Sparkline_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DataSourceUrlJson" Orientation="Horizontal" IECompatible="false">
        <dx:BootstrapSparkline ID="DataSourceIsUrl" runat="server" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataSourceUrlJsonP" Orientation="Horizontal" IECompatible="false">
        <dx:BootstrapSparkline ID="JSONPSparkline" runat="server" ArgumentField="country" ValueField="gold" DataSourceUrl="~/Sparkline/DataBindingJSONP.aspx?callBack=?">
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Control" Orientation="Horizontal" IECompatible="false">
        <dx:BootstrapSparkline ID="DataSourceIsControl" runat="server" ArgumentField="ProductName" ValueField="ProductSales" DataSourceID="SparklineDataSource">
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
        <ef:EntityDataSource runat="server" ID="SparklineDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Meat/Poultry'">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataObject" Orientation="Horizontal" IECompatible="false">
        <dx:BootstrapSparkline ID="BindToObjectSparkline" runat="server" ArgumentField="Argument" ValueField="Value">
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
    </demo:BootstrapDemoItem>
</asp:Content>
