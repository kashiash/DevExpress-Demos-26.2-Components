<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxListBox_MultiSelect" Codebehind="MultiSelect.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .container {
            display: table;
        }
        
        .leftEditor {
            padding: 0 0 30px 0;
        }
        @media (min-width:620px) {
            .content {  
                width:310px;              
                display: table-cell;
            }
            .leftEditor {                
                padding:0 2% 0 0; 
            }           
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="container">
        <div class="leftEditor content">
            <dx:ASPxListBox ID="lbFeatures" runat="server" SelectionMode="CheckColumn" EnableSelectAll="true" Width="285" Height="210"
                DataSourceID="Features" ValueField="ID" ValueType="System.String" TextField="Name" Caption="Phone features">
                <CaptionSettings Position="Top" />
                <ClientSideEvents SelectedIndexChanged="function(s, e) {lbModels.PerformCallback('1');}" />
            </dx:ASPxListBox>
        </div>
        <div class="content">
            <dx:ASPxListBox ID="lbModels" runat="server" SelectionMode="CheckColumn" EnableSelectAll="true" Width="285" Height="210px"
                ClientInstanceName="lbModels" DataSourceID="PhoneModels" ValueField="ID"
                ValueType="System.String" OnCallback="lbModels_Callback" Caption="Accepted models">
                <CaptionSettings Position="Top" />
                <Columns>
                    <dx:ListBoxColumn FieldName="Name" Caption="Model" Width="100%" />
                    <dx:ListBoxColumn FieldName="Price" Width="50px" />
                </Columns>
            </dx:ASPxListBox>
        </div>
    </div>
    <asp:XmlDataSource ID="Features" DataFile="~/App_Data/PhoneModels.xml" XPath="//Feature"
        runat="server" />
    <asp:XmlDataSource ID="PhoneModels" DataFile="~/App_Data/PhoneModels.xml" XPath="//Model"
        runat="server" />
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="lbSelectionMode" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lbSelectionMode_SelectedIndexChanged" SelectedIndex="2" Caption="Selection mode">
                <Items>
                    <dx:ListEditItem Text="Single" Value="0" />
                    <dx:ListEditItem Text="Multiple" Value="1" />
                    <dx:ListEditItem Text="CheckColumn" Value="2" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="lbSelectAll" AutoPostBack="true" OnCheckedChanged="lbSelectAll_CheckedChanged" Checked="true"
                Text="Enable Select All:" TextAlign="left" />
        </div>
    </div>
</asp:Content>
