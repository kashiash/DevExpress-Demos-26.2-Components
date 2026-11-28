<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DateTime_MonthYearPicker" Codebehind="MonthYearPicker.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .container {
            display: table;
            width: 100%;
            padding-bottom: 24px;
        }
        .editor {
            max-width: 350px;
            padding-bottom: 10px;
        }
        .description {
            line-height:22px;
        }
        @media (min-width:800px) {
            .container {
                padding-bottom: 30px;
            }
            .container > div {
                display: table-cell;
            }
            .editor {
                padding-right: 100px;
                width: 150px;
            }
            .description {
                vertical-align: top;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div class="editor">
            <dx:ASPxDateEdit runat="server" ID="dateEdit1" PickerType="Months" />
        </div>
        <div class="description">
            PickerType="Months"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxDateEdit runat="server" ID="dateEdit2" PickerType="Months">
                <CalendarProperties>
                    <FastNavProperties InitialView="Years" MaxView="Years" />
                </CalendarProperties>
            </dx:ASPxDateEdit>
        </div>
        <div class="description">
            PickerType="Months"<br />
            InitialView="Years"<br />
            MaxView="Years"<br />
        </div>
    </div>
     <div class="container">
        <div class="editor">
            <dx:ASPxDateEdit runat="server" ID="dateEdit3" PickerType="Years" />
        </div>
        <div class="description">
            PickerType="Years"
        </div>
    </div>
</asp:Content>
