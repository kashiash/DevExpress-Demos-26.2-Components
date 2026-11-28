<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Sparkline_Customization" Codebehind="Customization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoContainerItem runat="server">        
        <demo:BootstrapDemoItem runat="server" ID="LineColor" IECompatible="false">
            <dx:BootstrapSparkline ID="lineColorSparkline" runat="server"  ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                LineColor="Orange">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="PointColor" IECompatible="false">
            <dx:BootstrapSparkline ID="pointColorSparkline" runat="server" PointSize="10" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointColor="YellowGreen"
                MinColor="Blue"
                MaxColor="Red"
                ShowMinMax="true">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="WinLossColor" IECompatible="false">
            <dx:BootstrapSparkline ID="LossColorSparkline" runat="server" Type="WinLoss" ArgumentField="date" ValueField="profit" DataSourceUrl="~/jsondata/sales.json"
                LossColor="Red" 
                WinColor="Green"
                WinLossThreshold="5" >
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="PointSizeAndSymbol" IECompatible="false">
            <dx:BootstrapSparkline ID="circe" runat="server" PointSize="10" ShowMinMax="true" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointSymbol="Circle" >
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="cross" runat="server" PointSize="10" ShowMinMax="true" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointSymbol="Cross">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="polygon" runat="server" PointSize="10" ShowMinMax="true" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointSymbol="Polygon" >
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="square" runat="server" PointSize="10" ShowMinMax="true" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointSymbol="Square">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="Triangle" runat="server" PointSize="10" ShowMinMax="true" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json"
                PointSymbol="Triangle">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="BarColor" IECompatible="false">
            <dx:BootstrapSparkline ID="barColorSparkline" runat="server" Type="Bar" BarNegativeColor="LightBlue" BarPositiveColor="OrangeRed" ArgumentField="date" ValueField="profit" DataSourceUrl="~/jsondata/profit.json">
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="TooltipFont" IECompatible="false">
            <dx:BootstrapSparkline ID="tooltipFontSparkline" runat="server" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <SettingsToolTip>
                    <Font Color="GrayText" Opacity="0.8" Size="12" Weight="500"></Font>
                </SettingsToolTip>
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
        <demo:BootstrapDemoItem runat="server" ID="TooltipCustomization" IECompatible="false">
            <script>
                function customizeTooltip(args) {
                    return {
                        html: "<b>This is a custom tooltip content</b></br>"
                        + "<i>Start value: </i>" + args.firstValue + "</br>"
                        + "<i>End value: </i>" + args.lastValue + "</br>"
                        + "<i style='color:green'>Max value: " + args.maxValue + "</i></br>"
                        + "<i style='color:red'>Min value: " + args.minValue + "</i></br>"
                    };
                }
            </script>
            <dx:BootstrapSparkline ID="TooltipCustomizationSparkline" runat="server" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <SettingsToolTip OnClientCustomizeTooltip="customizeTooltip"></SettingsToolTip>
                <%--BeginHide--%>
                <CssClasses Control ="sparkline-demo"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
        </demo:BootstrapDemoItem>
    </demo:BootstrapDemoContainerItem>
</asp:Content>
