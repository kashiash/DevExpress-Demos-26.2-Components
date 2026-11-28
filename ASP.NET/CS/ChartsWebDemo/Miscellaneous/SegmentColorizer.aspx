<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SegmentColorizer" Codebehind="SegmentColorizer.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="640px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True">
        <SeriesSerializable>
            <dx:Series ArgumentDataMember="Date" ValueDataMembersSerializable="Temperature" ColorDataMember="Date">
                
                <ViewSerializable>
                    <dx:LineSeriesView MarkerVisibility="False">
                        <linemarkeroptions size="5">
                        </linemarkeroptions>
                    </dx:LineSeriesView>
                </ViewSerializable>
                <colorizerserializable>
                    <dx:KeyColorColorizer PaletteName="Palette 1">
                        <keysserializable>
                            <dx:ObjectSerializable Type="System.String" Value="January" />
                            <dx:ObjectSerializable Type="System.String" Value="February" />
                            <dx:ObjectSerializable Type="System.String" Value="March" />
                            <dx:ObjectSerializable Type="System.String" Value="April" />
                            <dx:ObjectSerializable Type="System.String" Value="May" />
                            <dx:ObjectSerializable Type="System.String" Value="June" />
                            <dx:ObjectSerializable Type="System.String" Value="July" />
                            <dx:ObjectSerializable Type="System.String" Value="August" />
                            <dx:ObjectSerializable Type="System.String" Value="September" />
                            <dx:ObjectSerializable Type="System.String" Value="October" />
                            <dx:ObjectSerializable Type="System.String" Value="November" />
                            <dx:ObjectSerializable Type="System.String" Value="December" />
                        </keysserializable>
                    </dx:KeyColorColorizer>
                </colorizerserializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
        <Legend Direction="BottomToTop"/>
        <Titles>
            <dx:ChartTitle Text="Mean Daily Temperature"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX>                     
                    <GridLines Visible="True"></GridLines>
                </AxisX>
                <AxisY Title-Text="Temperature" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <Label TextPattern="{V:F1}°C"/>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <palettewrappers>
            <dx:PaletteWrapper Name="Palette 1" ScaleMode="Repeat">
                <palette>
                    <dx:PaletteEntry Color="21, 40, 151" Color2="21, 40, 151" />
                    <dx:PaletteEntry Color="64, 120, 176" Color2="64, 120, 176" />
                    <dx:PaletteEntry Color="157, 202, 222" Color2="157, 202, 222" />
                    <dx:PaletteEntry Color="185, 222, 194" Color2="185, 222, 194" />
                    <dx:PaletteEntry Color="236, 246, 53" Color2="236, 246, 53" />
                    <dx:PaletteEntry Color="255, 183, 0" Color2="255, 183, 0" />
                    <dx:PaletteEntry Color="250, 121, 5" Color2="250, 121, 5" />
                    <dx:PaletteEntry Color="255, 183, 0" Color2="255, 183, 0" />
                    <dx:PaletteEntry Color="236, 246, 53" Color2="236, 246, 53" />
                    <dx:PaletteEntry Color="185, 222, 194" Color2="185, 222, 194" />
                    <dx:PaletteEntry Color="157, 202, 222" Color2="157, 202, 222" />
                    <dx:PaletteEntry Color="64, 120, 176" Color2="64, 120, 176" />
                    <dx:PaletteEntry Color="21, 40, 151" Color2="21, 40, 151" />
                </palette>
            </dx:PaletteWrapper>
        </palettewrappers>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="View Settings">
                <Items>
                     <dx:LayoutItem Caption="Segment Colorizer">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbColorizer" runat="server" ClientInstanceName="cbColorizer" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback('Colorizer'); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbView" runat="server" ClientInstanceName="cbView" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback('View'); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
