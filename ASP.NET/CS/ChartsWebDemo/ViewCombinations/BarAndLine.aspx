<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarAndLine" Codebehind="BarAndLine.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        CrosshairEnabled="True" SideBySideEqualBarWidth="True" RenderFormat="Svg">
        <SeriesSerializable>
            <dx:Series Name="Annual">
                <Points>
                    <dx:SeriesPoint Values="69.943" ArgumentSerializable="12/12/2011"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="73.723" ArgumentSerializable="12/12/2012"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="77.849" ArgumentSerializable="12/12/2013"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="86.833" ArgumentSerializable="12/12/2014"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="93.58" ArgumentSerializable="12/12/2015"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:SideBySideBarSeriesLabel TextPattern="{V:F2}">
                    </dx:SideBySideBarSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Summary">
                <Points>
                    <dx:SeriesPoint Values="69.943" ArgumentSerializable="12/12/2011"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="143.666" ArgumentSerializable="12/12/2012"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="221.515" ArgumentSerializable="12/12/2013"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="308.348" ArgumentSerializable="12/12/2014"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="401.928" ArgumentSerializable="12/12/2015"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView>
                        <LineMarkerOptions Size="20"></LineMarkerOptions>
                    </dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel Angle="70" LineLength="30" TextPattern="{V:F2}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Microsoft Corp. Annual Revenue"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.microsoft.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <BorderOptions Visibility="False"></BorderOptions>
        <Legend AlignmentHorizontal="Left" AlignmentVertical="Top"></Legend>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Years" VisibleInPanesSerializable="-1">
                    <Label TextPattern="{A:yyyy}">
                    </Label>                     
                    <GridLines Visible="True"></GridLines>
                    <DateTimeScaleOptions GridAlignment="Year" MeasureUnit="Year"></DateTimeScaleOptions>
                </AxisX>
                <AxisY Title-Text="Millions of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">                     
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <CrosshairOptions GroupHeaderPattern="{A:yyyy}"/>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
