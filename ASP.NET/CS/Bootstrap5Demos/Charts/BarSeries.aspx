<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_BarSeries" Codebehind="BarSeries.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="StandardBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartStandardBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/days.json" TitleSettings-Text="Standard Bar">
            <SettingsCommonSeries ArgumentField="day" />
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ValueField="oranges" Name="oranges" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsLegend Visible="false" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SideBySideBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartSideBySideBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/sidebysidebar.json" TitleSettings-Text="Gross State Product within the Great Lakes Region">
            <SettingsCommonSeries ArgumentField="state">
                <Label Visible="true">
                    <Format Type="fixedPoint" Precision="0" />
                </Label>
            </SettingsCommonSeries>
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ValueField="year2004" Name="2004" />
                <dx:BootstrapChartBarSeries ValueField="year2001" Name="2001" />
                <dx:BootstrapChartBarSeries ValueField="year1998" Name="1998" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" ItemTextPosition="Top" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="StackedBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartStackedBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/stackedbar.json" TitleSettings-Text="Male Age Structure">
            <SettingsCommonSeries ArgumentField="state" />
            <SeriesCollection>
                <dx:BootstrapChartStackedBarSeries ValueField="young" Name="0-14" />
                <dx:BootstrapChartStackedBarSeries ValueField="middle" Name="15-64" />
                <dx:BootstrapChartStackedBarSeries ValueField="older" Name="65 and older" />
            </SeriesCollection>
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <%--BeginCollapse--%>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" ItemTextPosition="Top" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="millions" Position="Right" />
            </ValueAxisCollection>
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FullStackedBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartFullStackedBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/fullstackedbar.json" TitleSettings-Text="Energy Consumption in 2004">
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsCommonSeries ArgumentField="country" />
            <SeriesCollection>
                <dx:BootstrapChartFullStackedBarSeries ValueField="hydro" Name="Hydro-electric" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="oil" Name="Oil" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="gas" Name="Natural gas" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="coal" Name="Coal" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="nuclear" Name="Nuclear" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" ItemTextPosition="Right" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SideBySideStackedBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartSideBySideStackedBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/sidebysidestackedbar.json" TitleSettings-Text="Population: Age Structure">
            <SettingsCommonSeries ArgumentField="state" />
            <SeriesCollection>
                <dx:BootstrapChartStackedBarSeries ValueField="maleyoung" Name="Male: 0-14" Stack="male" />
                <dx:BootstrapChartStackedBarSeries ValueField="malemiddle" Name="Male: 15-64" Stack="male" />
                <dx:BootstrapChartStackedBarSeries ValueField="maleolder" Name="Male: 65 and older" Stack="male" />
                <dx:BootstrapChartStackedBarSeries ValueField="femaleyoung" Name="Female: 0-14" Stack="female" />
                <dx:BootstrapChartStackedBarSeries ValueField="femalemiddle" Name="Female: 15-64" Stack="female" />
                <dx:BootstrapChartStackedBarSeries ValueField="femaleolder" Name="Female: 65 and older" Stack="female" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsLegend HorizontalAlignment="Right" Position="Inside" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="Populations, millions" />
            </ValueAxisCollection>
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SideBySideFullStackedBar" IECompatible="false">
        <dx:BootstrapChart ID="ChartSideBySideFullStackedBar" runat="server" DataSourceUrl="~/jsondata/ChartTypes/sidebysidestackedbar.json" TitleSettings-Text="Population: Age Structure">            
            <SettingsCommonSeries ArgumentField="state" />
            <SeriesCollection>
                <dx:BootstrapChartFullStackedBarSeries ValueField="maleyoung" Name="Male: 0-14" Stack="male" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="malemiddle" Name="Male: 15-64" Stack="male" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="maleolder" Name="Male: 65 and older" Stack="male" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="femaleyoung" Name="Female: 0-14" Stack="female" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="femalemiddle" Name="Female: 15-64" Stack="female" />
                <dx:BootstrapChartFullStackedBarSeries ValueField="femaleolder" Name="Female: 65 and older" Stack="female" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsLegend HorizontalAlignment="Center" VerticalAlignment="Bottom" ItemTextPosition="Bottom" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="Populations, millions" />
            </ValueAxisCollection>
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>
