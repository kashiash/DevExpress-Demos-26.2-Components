<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Sparkline_Default" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server" IECompatible="false">
        <div class="row">
            <dx:BootstrapSparkline ID="lineSparkline" runat="server" Height="50px" Type="Line" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json" LineColor="Orange">
                <%--BeginHide--%>
                <CssClasses Control ="offset-lg-3 col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="splineSparkline" runat="server" Height="50px" Type="Spline" PointSymbol="Triangle" ShowMinMax="True" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="steplineSparkline" runat="server" Height="50px" Type="StepLine" ShowMinMax="True" ArgumentField="year" ValueField="gold" DataSourceUrl="~/jsondata/ChartTypes/stepline.json">
                <%--BeginHide--%>
                <CssClasses Control ="offset-lg-3 col-lg-3 col-sm-6 col-12 mt-5 mb-2" />
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="areaSparkline" runat="server" Height="50px" Type="Area" LineColor="#e55253" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="splineareaSparkline" runat="server" Height="50px" Type="SplineArea" LineColor="#7e4452" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
                <%--BeginHide--%>
                <CssClasses Control ="offset-lg-3 col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="stepareaSparkline" runat="server" Height="50px" Type="StepArea" LineColor="#8076bb" ArgumentField="year" ValueField="bronze" DataSourceUrl="~/jsondata/ChartTypes/steparea.json">
                <%--BeginHide--%>
                <CssClasses Control ="col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="barSparkline" runat="server" Height="50px" Type="Bar" BarNegativeColor="OrangeRed" ArgumentField="date" ValueField="profit" DataSourceUrl="~/jsondata/profit.json">
                <%--BeginHide--%>
                <CssClasses Control ="offset-lg-3 col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            <dx:BootstrapSparkline ID="winlossSparkline" runat="server" Height="50px" Type="WinLoss" WinColor="LightGreen" LossColor="Yellow"  WinLossThreshold="3" ArgumentField="date" ValueField="profit" DataSourceUrl="~/jsondata/sales.json">
                <%--BeginHide--%>
                <CssClasses Control ="col-lg-3 col-sm-6 col-12 mt-5 mb-2"/>
                <%--EndHide--%>
            </dx:BootstrapSparkline>
            </div>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
