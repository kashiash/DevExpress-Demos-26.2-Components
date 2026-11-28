<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.AxisFeatures" Codebehind="AxisFeatures.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MultipleValueAxis" IECompatible="false">
        <dx:BootstrapChart ID="MultipleValueAxisChart" runat="server" DataSourceUrl="~/jsondata/engine.json" TitleSettings-Text="Engine Power">
            <SettingsCommonSeries ArgumentField="rpm" />
            <SeriesCollection>
                <dx:BootstrapChartLineSeries ValueField="power" Axis="power" Name="Power"/>
                <dx:BootstrapChartLineSeries ValueField="torque" Axis="torque" Name="Torque"/>
            </SeriesCollection>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis Name="power" TitleSettings-Text ="kW"></dx:BootstrapChartValueAxis>
                <dx:BootstrapChartValueAxis  Name="torque" Position ="Right" TitleSettings-Text ="kN"></dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <ArgumentAxis>
                <Label>
                    <Format Type="Decimal"/>
                </Label>
            </ArgumentAxis>            
            <SettingsLegend HorizontalAlignment="Center" VerticalAlignment="Bottom" />
            <SettingsToolTip Enabled="True"></SettingsToolTip>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AxisBreaks" IECompatible="false">
        <dx:BootstrapChart ID="AxisBreaksChart" runat="server" DataSourceUrl="~/jsondata/dataWithGap.json" TitleSettings-Text="Axis Breaks">
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ValueField="value"  ArgumentField="argument"  Name="value" />
            </SeriesCollection>
            <ArgumentAxis>
                <Breaks>
                    <dx:BootstrapChartAxisBreak StartValue="16000" EndValue="25000"></dx:BootstrapChartAxisBreak>
                    <dx:BootstrapChartAxisBreak StartValue="2000" EndValue="6000"></dx:BootstrapChartAxisBreak>
                </Breaks>
                <BreakStyle Color="OrangeRed" Width="10" />
            </ArgumentAxis>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis >
                    <Breaks>
                        <dx:BootstrapChartAxisBreak StartValue="100" EndValue="1100" />
                    </Breaks>
                    <BreakStyle Color="YellowGreen" LineType="Straight" />
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>            
            <SettingsLegend Visible="false" />
            <SettingsToolTip Enabled="True"></SettingsToolTip>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart chart-axis-breaks" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoAxisBreaks" IECompatible="false">
        <dx:BootstrapChart ID="AutoAxisBreaksChart" runat="server" DataSourceUrl="~/jsondata/dataWithGap.json" TitleSettings-Text="Axis Breaks">
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ValueField="value" ArgumentField="argument" Name="value" />
            </SeriesCollection>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis EnableAutoBreaks="true">
                    <BreakStyle Color="YellowGreen" />
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>            
            <SettingsLegend Visible="false" />
            <SettingsToolTip Enabled="True"></SettingsToolTip>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart chart-axis-breaks" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ConstantLines" IECompatible="false">
        <dx:BootstrapChart ID="ConstantLinesChart" runat="server" DataSourceUrl="~/jsondata/engine.json" TitleSettings-Text="Engine Power">
            <SettingsCommonSeries ArgumentField="rpm" />
            <SeriesCollection>
                <dx:BootstrapChartLineSeries ValueField="power" Axis="power" Name="Power"/>
            </SeriesCollection>
             <SettingsCommonAxis>
                 <ConstantLineStyle Color="Black" DashStyle="LongDash"></ConstantLineStyle>
             </SettingsCommonAxis>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis Name="power" TitleSettings-Text ="kW">
                    <ConstantLineStyle Color="Violet" Width="4" DashStyle="Dot"></ConstantLineStyle>
                    <ConstantLineCollection>
                        <dx:BootstrapChartConstantLine Value="90" Color="YellowGreen"></dx:BootstrapChartConstantLine>
                        <dx:BootstrapChartConstantLine Value="45"></dx:BootstrapChartConstantLine>
                    </ConstantLineCollection>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <ArgumentAxis>
                <Label>
                    <Format Type="Decimal"/>
                </Label>
                <ConstantLineCollection>
                    <dx:BootstrapChartConstantLine Value="2000" Color="#8c8cff"></dx:BootstrapChartConstantLine>
                    <dx:BootstrapChartConstantLine Value="5500" Color="#8c8cff"></dx:BootstrapChartConstantLine>
                </ConstantLineCollection>
            </ArgumentAxis>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
            <SettingsLegend HorizontalAlignment="Center" VerticalAlignment="Bottom" />
            <SettingsToolTip Enabled="True"></SettingsToolTip>            
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AxisPositions" IECompatible="false">
        <dx:BootstrapChart ID="AxisPositionsChart" runat="server" TitleSettings-Text="Custom Axis Positions">
            <SettingsCommonSeries Type="Scatter">
            </SettingsCommonSeries>
            <SeriesCollection>
                <dx:BootstrapChartScatterSeries ArgumentField="x1" ValueField="y1">
                </dx:BootstrapChartScatterSeries>
                <dx:BootstrapChartScatterSeries ArgumentField="x2" ValueField="y2">
                    <Point Symbol="TriangleDown" />
                </dx:BootstrapChartScatterSeries>
            </SeriesCollection>
            <ArgumentAxis CustomPosition="0">
                <VisualRangeSettings>
                    <NumericAxis StartValue="-20" EndValue="20" />
                </VisualRangeSettings>
            </ArgumentAxis>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis EndOnTick="false" CustomPosition="0">
                    <VisualRangeSettings>
                        <NumericAxis StartValue="-20" EndValue="20" />
                    </VisualRangeSettings>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>            
            <SettingsLegend Visible="false" />
            <SettingsToolTip Enabled="True"></SettingsToolTip>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                AxisPositionsChart.DataSource = GetDataForCustomPosition()
                AxisPositionsChart.DataBind()
            End Sub
            Public Shared Function GetDataForCustomPosition() As IEnumerable(Of Object)
                Dim rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default
                Dim x1? As Integer = Nothing
                Dim x2? As Integer = Nothing
                Dim y1? As Integer = Nothing
                Dim y2? As Integer = Nothing
                Dim i As Integer
                Dim ds As New List(Of Object)()
                For i = 0 To 19
                    x1 = rnd.Next(5, 15)
                    y1 = rnd.Next(5, 15)
                    ds.Add(New With {Key .x1 = x1, Key .y1 = y1, Key .x2 = x2, Key .y2 = y2})
                Next i
                For i = 0 To 19
                    x2 = rnd.Next(5, 15)
                    y2 = rnd.Next(-15, -5)
                    ds.Add(New With {Key .x1 = x1, Key .y1 = y1, Key .x2 = x2, Key .y2 = y2})
                Next i
                For i = 0 To 19
                    x2 = rnd.Next(-15, -5)
                    y2 = rnd.Next(5, 15)
                    ds.Add(New With {Key .x1 = x1, Key .y1 = y1, Key .x2 = x2, Key .y2 = y2})
                Next i
                For i = 0 To 19
                    x1 = rnd.Next(-15, -5)
                    y1 = rnd.Next(-15, -5)
                    ds.Add(New With {Key .x1 = x1, Key .y1 = y1, Key .x2 = x2, Key .y2 = y2})
                Next i
                Return ds.ToArray()
            End Function
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>