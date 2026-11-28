<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.PointSeries" Codebehind="PointSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart" ToolTipEnabled="False" RenderFormat="Svg"
        OnCustomCallback="WebChartControl1_CustomCallback" EnableClientSideAPI="True">
        <SeriesSerializable>
            <dx:Series Name="Population 1" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel DXFont="Tahoma, 6pt"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Population 2" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel DXFont="Tahoma, 6pt"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Population 3" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:PointSeriesView></dx:PointSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel DXFont="Tahoma, 6pt"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Random Points Generator"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1" alignment="Center">
                    <Label TextPattern="{A:0.#}"/>
                    <GridLines Visible="True" MinorVisible="True"></GridLines>
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1" MinorCount="4" alignment="Center">
                     <Label TextPattern="{V:0.#}"/>
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <CrosshairOptions CrosshairLabelMode="ShowForNearestSeries"/>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Marker Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbMarkerSize" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerSize&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerKind" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerKind&quot;); }" />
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
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                        var enableLabelAngle = chbShowLabels.GetChecked() && cmbLabelPosition.GetCurrentValue() == 'Outside';
                                        cmbLabelAngle.SetEnabled(enableLabelAngle);
                                        cmbLabelPosition.SetEnabled(chbShowLabels.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ValueType="System.String" SelectedIndex="1" ClientInstanceName="cmbLabelPosition">
                                    <Items>
                                        <dx:ListEditItem Text="Center" Value="Center" />
                                        <dx:ListEditItem Text="Outside" Value="Outside" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                            chart.PerformCallback(&quot;LabelPosition&quot;);
                                            var enableLabelAngle = chbShowLabels.GetChecked() && cmbLabelPosition.GetCurrentValue() == 'Outside';
                                            cmbLabelAngle.SetEnabled(enableLabelAngle);
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Angle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelAngle" runat="server" ValueType="System.String" ClientInstanceName="cmbLabelAngle">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelAngle&quot;); }" />
                                </dx:ASPxComboBox>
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