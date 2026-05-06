<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="Home.aspx.cs" Inherits="Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="Content/landing-page.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Source+Sans+3:wght@400;600&display=swap" rel="stylesheet" />

    <div class="intro-header">
        <div class="container">

            <div class="row">
                <div class="col-lg-12">
                    <marquee><h2><%=Announcements.ToString() %></h2></marquee>
                    <div class="intro-message">
                        <h1><%=Greeting %></h1>
                        <h3 class="intro-subtitle">Sales Management Portal</h3>
                        <div class="intro-meta">
                            <span class="intro-role"><%=RoleLabel %></span>
                            <span class="intro-date"><%=TodayText %></span>
                        </div>
                        <hr class="intro-divider" />
                        <p class="intro-summary">
                            This dashboard gives you a quick entry point to manage clients, sales users, managers, projects, proposals, and opportunity types.
                        </p>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <div class="dashboard-section">
        <div class="container">
            <div class="row text-center dashboard-grid">
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Clients</h4>
                    <p>Create and track client records, contact details, and notes.</p>
                    <a class="btn btn-primary" href="CreateClient.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Sales Users</h4>
                    <p>Add and maintain sales team accounts.</p>
                    <a class="btn btn-primary" href="CreateSales.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Managers</h4>
                    <p>Manage manager logins and role assignments.</p>
                    <a class="btn btn-primary" href="CreateManager.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Opportunity Types</h4>
                    <p>Define the categories used for opportunities.</p>
                    <a class="btn btn-primary" href="OppType.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Proposals</h4>
                    <p>Capture proposals, budgets, and rejection reasons.</p>
                    <a class="btn btn-primary" href="Proposals.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Projects</h4>
                    <p>Review active projects and associated metrics.</p>
                    <a class="btn btn-primary" href="Projects.aspx">Open</a>
                </div>
                <div class="col-sm-4 col-md-3 dashboard-card">
                    <h4>Announcements</h4>
                    <p>Publish daily updates for the sales team.</p>
                    <a class="btn btn-primary" href="Comments.aspx">Open</a>
                </div>
            </div>
        </div>
    </div>

</asp:Content>

