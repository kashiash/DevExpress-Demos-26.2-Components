<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Dashboard" Codebehind="Dashboard.aspx.cs" %>
<asp:Content ID="Content4" ContentPlaceHolderID="MainContentPlaceHolder" runat="Server">
    <div class="dashboard">
        <div class="row">
            <div class="col-lg-12">
                <div class="card mb-4" id="RevenueAnalysis">
                    <div class="card-header">
                        <h4 class="mb-0">Revenue Analysis</h4>
                         <button type="button" class="close" aria-label="Close" onclick="DevAV.Page.ChartPanel_CloseClick(this)"><span aria-hidden="true">×</span></button>
                    </div>
                    <div class="card-body">
                        <dx:ProductsRevenueAnalysisChart ID="ProductsRevenueAnalysisChart" runat="server" UseFilter="true" />
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-6">
                <div class="card mb-4" id="RevenueSnapshot">
                    <div class="card-header">
                        <h4 class="mb-0">Revenue Snapshot(All Products)</h4>
                         <button type="button" class="close" aria-label="Close" onclick="DevAV.Page.ChartPanel_CloseClick(this)"><span aria-hidden="true">×</span></button>
                    </div>
                    <div class="card-body">
                        <dx:ProductsRevenueChart ID="RevenueChart" runat="server" />
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="card mb-4" id="OpportunitiesSnapshot">
                    <div class="card-header">
                        <h4 class="mb-0">Opportunities Snapshot(All Products)</h4>
                         <button type="button" class="close" aria-label="Close" onclick="DevAV.Page.ChartPanel_CloseClick(this)"><span aria-hidden="true">×</span></button>
                    </div>
                    <div class="card-body">
                        <dx:ProductsOpportunitiesChart ID="OpportunitiesChart" runat="server" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
