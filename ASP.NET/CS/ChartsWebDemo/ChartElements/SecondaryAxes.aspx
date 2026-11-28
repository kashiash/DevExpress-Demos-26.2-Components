<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SecondaryAxes" Codebehind="SecondaryAxes.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="Series 2">
                <Points>
                    <dx:SeriesPoint Values="40" ArgumentSerializable="A"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="30" ArgumentSerializable="B"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="25" ArgumentSerializable="C"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="22.5" ArgumentSerializable="D"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="21.25" ArgumentSerializable="E"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView></dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="JustifyAroundPoint" TextPattern="{A}: {V}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Series 1">
                <Points>
                    <dx:SeriesPoint Values="1700" ArgumentSerializable="A"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="900" ArgumentSerializable="B"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="500" ArgumentSerializable="C"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="300" ArgumentSerializable="D"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="200" ArgumentSerializable="E"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="150" ArgumentSerializable="F"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="125" ArgumentSerializable="G"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView>
                        <LineMarkerOptions Kind="Square"></LineMarkerOptions>
                    </dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="JustifyAroundPoint" TextPattern="{A}: {V}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend Direction="BottomToTop" AlignmentHorizontal="Right">
            <Margins Bottom="10" Left="10" Right="10" Top="10" />
        </Legend>
        <BorderOptions Visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="" Title-Visibility="True" VisibleInPanesSerializable="-1">                    
                    <GridLines Visible="True"></GridLines>
                </AxisX>
                <AxisY Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">                    
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <CrosshairOptions GroupHeaderPattern="{A}"/>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Series View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbChartType" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeChartType&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Series 2 Axis X">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSeriesAxisX" runat="server">                         
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeSeriesTwoAxisX&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Series 2 Axis Y">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSeriesAxisY" runat="server">                        
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ChangeSeriesTwoAxisY&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
