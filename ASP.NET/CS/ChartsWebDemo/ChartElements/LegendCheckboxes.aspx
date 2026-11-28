<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.LegendCheckboxesDemo" Codebehind="LegendCheckboxes.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl
        ID="WebChartControl1"
        runat="server"
        Height="400px"
        Width="700px"
        ClientInstanceName="chart"
        RenderFormat="Svg"
        CrosshairEnabled="True" OnCustomCallback="WebChartControl1_CustomCallback">
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Interlaced="True" Title-Text="" 
                    VisibleInPanesSerializable="-1">
                    <Label/>
                    <GridLines Visible="True"></GridLines>
                    <DatetimeScaleOptions GridAlignment="Month" MeasureUnit="Month"></DatetimeScaleOptions>
                </AxisX>
                <AxisY MinorCount="4" Title-Text="" Title-Visibility="True" 
                    VisibleInPanesSerializable="-1">
                    <GridLines Visible="False"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend MarkerMode="CheckBoxAndMarker"></Legend>
        <Titles>
            <dx:ChartTitle Text="Goods Sales by Years"></dx:ChartTitle>
        </Titles>
        <BorderOptions Visibility="False" />
        <SeriesSerializable>
            <dx:Series Name="Beverages">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="2011" Values="46900"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2012" Values="43658"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2013" Values="42658"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2014" Values="41235"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2015" Values="42568"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2016" Values="41888"></dx:SeriesPoint>
                </Points>
            </dx:Series>
            <dx:Series Name="Dairy Products">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="2011" Values="68953"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2012" Values="67456"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2013" Values="67986"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2014" Values="65326"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2015" Values="63255"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2016" Values="60223"></dx:SeriesPoint>
                </Points>
            </dx:Series>
            <dx:Series Name="Ice Cream">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="2011" Values="10569"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2012" Values="15786"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2013" Values="19300"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2014" Values="18756"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2015" Values="18749"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2016" Values="20112"></dx:SeriesPoint>
                </Points>
            </dx:Series>
            <dx:Series Name="Refrigerated Meat">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="2011" Values="65897"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2012" Values="62102"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2013" Values="61325"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2014" Values="55400"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2015" Values="62359"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2016" Values="65212"></dx:SeriesPoint>
                </Points>
            </dx:Series>
            <dx:Series Name="Sausage">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="2011" Values="45356"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2012" Values="46893"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2013" Values="50326"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2014" Values="43268"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2015" Values="43265"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="2016" Values="63262"></dx:SeriesPoint>
                </Points>
            </dx:Series>
        </SeriesSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Legend Settings">
                <Items>
                    <dx:LayoutItem Caption="Marker Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerMode" ClientInstanceName="cbMarkerMode" runat="server" SelectedIndex="2" ValueType="System.Int32" DropDownStyle="DropDownList">
                                    <ClientSideEvents ValueChanged="function(s, e) { 
                                        var chbCheckableIndicatorsEnabled = cbMarkerMode.GetSelectedItem().text == 'Check Box' || cbMarkerMode.GetSelectedItem().text == 'Check Box and Marker' || cbMarkerMode.GetSelectedItem().text == 'Marker and Check Box';
                                        chbCheckableIndicators.SetEnabled(chbCheckableIndicatorsEnabled);
                                        chart.PerformCallback(&quot;ChangeMarkerMode&quot;); 
                                    }" />
                                    <Items>
                                        <dx:ListEditItem Text="Marker" Value="0" />
                                        <dx:ListEditItem Text="Check Box" Value="1" />
                                        <dx:ListEditItem Text="Check Box and Marker" Value="2" />
                                        <dx:ListEditItem Text="Marker and Check Box" Value="3" />
                                        <dx:ListEditItem Text="None" Value="4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Indicators Settings">
                <Items>
                    <dx:LayoutItem Caption="Checkable in Legend">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbCheckableIndicators" runat="server" CheckState="Checked" ClientInstanceName="chbCheckableIndicators" >
                                    <ClientSideEvents CheckedChanged="function(s, e) {chart.PerformCallback(&quot;ChangeCheckableInLegendForIndicators&quot;);}" />
                                </dx:ASPxCheckBox>              
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
