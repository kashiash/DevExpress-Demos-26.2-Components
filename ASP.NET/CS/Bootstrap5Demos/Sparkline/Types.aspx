<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Sparkline_Types" Codebehind="Types.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoContainerItem runat="server">
        <demo:BootstrapDemoItem runat="server" ID="line" IECompatible="false">
            <dx:BootstrapSparkline ID="lineSparkline" runat="server" Height="50px" Type="Line" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="spline" IECompatible="false">
            <dx:BootstrapSparkline ID="splineSparkline" runat="server" Height="50px" Type="Spline" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="stepline" IECompatible="false">
            <dx:BootstrapSparkline ID="steplineSparkline" runat="server" Height="50px" Type="StepLine" ArgumentField="year" ValueField="gold" DataSourceUrl="~/jsondata/ChartTypes/stepline.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="area" IECompatible="false">
            <dx:BootstrapSparkline ID="areaSparkline" runat="server" Height="50px" Type="Area" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="splinearea" IECompatible="false">
            <dx:BootstrapSparkline ID="splineareaSparkline" runat="server" Height="50px" Type="SplineArea" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="steparea" IECompatible="false">
            <dx:BootstrapSparkline ID="stepareaSparkline" runat="server" Height="50px" Type="StepArea" ArgumentField="year" ValueField="bronze" DataSourceUrl="~/jsondata/ChartTypes/steparea.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="bar" IECompatible="false">
            <dx:BootstrapSparkline ID="barSparkline" runat="server" Height="50px" Type="Bar" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="winloss" IECompatible="false">
            <dx:BootstrapSparkline ID="winlossSparkline" runat="server" Height="50px" Type="WinLoss" WinLossThreshold="3" ArgumentField="date" ValueField="profit" DataSourceUrl="~/jsondata/sales.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
    </demo:BootstrapDemoContainerItem>
</asp:Content>
