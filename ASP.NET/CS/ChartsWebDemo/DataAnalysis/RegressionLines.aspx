<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.RegressionLines" Codebehind="RegressionLines.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" RenderFormat="Svg">
        <SeriesSerializable>
            <dx:Series Name="Random points" ArgumentScaleType="Numerical" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:PointSeriesView>
                        <Indicators>
                            <dx:RegressionLine></dx:RegressionLine>
                        </Indicators>
                    </dx:PointSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="JustifyAllAroundPoint"  TextPattern="{V:F2}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend AlignmentHorizontal="Right" AlignmentVertical="TopOutside"></Legend>
        <BorderOptions Visibility="False"></BorderOptions>
        <Titles>
            <dx:ChartTitle Text="Random Points Generator"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram LabelsResolveOverlappingMinIndent="1">
                <AxisX Title-Text="Arguments" VisibleInPanesSerializable="-1">
                    <WholeRange Auto="False" MinValueSerializable="0" MaxValueSerializable="100"  ></WholeRange>
                </AxisX>
                <AxisY Title-Text="Values" VisibleInPanesSerializable="-1">
                    <WholeRange AlwaysShowZeroLevel="False"  ></WholeRange>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Indicator Settings">
                <Items>
                     <dx:LayoutItem Caption="Thickness">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxSpinEdit ID="spnThickness" runat="server" MaxValue="10" MinValue="1">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;Thickness&quot;);}" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbColor" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Color&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Dash Style">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDashStyle" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;DashStyle&quot;); }" />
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
            <dx:LayoutItem ShowCaption="False">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <div style="text-align: center;padding:12px 0px;">
                            <dx:ASPxButton ID="btnCreatePoints" runat="server" Text="Create Points" AutoPostBack="False" style="width:auto;">
                                <ClientSideEvents Click="function(s, e) { chart.PerformCallback(&quot;CreatePoints&quot;); }" />
                            </dx:ASPxButton>
                        </div>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
