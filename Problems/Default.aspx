<%@ Page Title="Bài tập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs" Inherits="BRIK.Problems.Default" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
            <h1 class="h3 mb-0">Danh sách bài tập</h1>
            <span class="text-body-secondary small">Chọn bài để xem đề và nộp lời giải</span>
        </div>

        <%-- Bộ lọc: độ khó, tag, tìm tiêu đề (F-10) --%>
        <div class="card mb-3">
            <div class="card-body">
                <div class="row g-2 align-items-end">
                    <div class="col-12 col-md-3">
                        <asp:Label runat="server" AssociatedControlID="ddlDifficulty" CssClass="form-label small mb-1">Độ khó</asp:Label>
                        <asp:DropDownList ID="ddlDifficulty" runat="server" CssClass="form-select form-select-sm">
                            <asp:ListItem Value="" Text="Tất cả độ khó" />
                            <asp:ListItem Value="Easy" Text="Dễ (Easy)" />
                            <asp:ListItem Value="Medium" Text="Trung bình (Medium)" />
                            <asp:ListItem Value="Hard" Text="Khó (Hard)" />
                        </asp:DropDownList>
                    </div>
                    <div class="col-12 col-md-3">
                        <asp:Label runat="server" AssociatedControlID="txtTag" CssClass="form-label small mb-1">Tag</asp:Label>
                        <asp:TextBox ID="txtTag" runat="server" CssClass="form-control form-control-sm" placeholder="Ví dụ: Array" MaxLength="50" />
                    </div>
                    <div class="col-12 col-md-4">
                        <asp:Label runat="server" AssociatedControlID="txtSearch" CssClass="form-label small mb-1">Tìm theo tiêu đề</asp:Label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" placeholder="Nhập từ khóa..." MaxLength="100" />
                    </div>
                    <div class="col-12 col-md-2 d-flex gap-2">
                        <asp:Button ID="btnFilter" runat="server" Text="Lọc" CssClass="btn btn-primary btn-sm flex-grow-1" OnClick="Filter_Click" />
                        <a href="<%: ResolveUrl("~/Problems/Default.aspx") %>" class="btn btn-outline-secondary btn-sm">Xóa</a>
                    </div>
                </div>
            </div>
        </div>

        <%-- Danh sách bài dùng Model Binding (SelectMethod) + DataPager 20 bài/trang --%>
        <div class="card">
            <div class="table-responsive">
                <asp:ListView ID="lvProblems" runat="server"
                    ItemType="BRIK.Application.Problems.ProblemListItemDto"
                    SelectMethod="GetProblems"
                    EnableViewState="false">
                    <LayoutTemplate>
                        <table class="table table-hover align-middle mb-0">
                            <thead>
                                <tr>
                                    <% if (IsAuthenticatedUser) { %>
                                        <th scope="col" class="text-center" style="width: 4rem;">Trạng thái</th>
                                    <% } %>
                                    <th scope="col">Tiêu đề</th>
                                    <th scope="col">Độ khó</th>
                                    <th scope="col" class="d-none d-md-table-cell">Tag</th>
                                    <th scope="col" class="text-end">Tỉ lệ AC</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr runat="server" id="itemPlaceholder" />
                            </tbody>
                        </table>
                    </LayoutTemplate>
                    <ItemTemplate>
                        <tr>
                            <% if (IsAuthenticatedUser) { %>
                                <td class="text-center">
                                    <span title="<%#: Item.IsSolved ? "Đã giải" : (Item.IsAttempted ? "Đã thử" : "Chưa thử") %>">
                                        <%#: Item.IsSolved ? "✓" : (Item.IsAttempted ? "•" : "") %>
                                    </span>
                                </td>
                            <% } %>
                            <td>
                                <a class="fw-medium text-decoration-none"
                                   href="<%#: ResolveUrl("~/Problems/Detail.aspx?slug=" + Uri.EscapeDataString(Item.Slug)) %>">
                                    <%#: Item.Title %>
                                </a>
                            </td>
                            <td>
                                <span class="badge <%#: DifficultyBadgeClass(Item.Difficulty) %>">
                                    <%#: DifficultyText(Item.Difficulty) %>
                                </span>
                            </td>
                            <td class="d-none d-md-table-cell">
                                <%#: Item.Tags != null && Item.Tags.Count > 0 ? string.Join(", ", Item.Tags) : "—" %>
                            </td>
                            <td class="text-end">
                                <%#: Item.AcceptanceRate.ToString("0.0%") %>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <EmptyDataTemplate>
                        <div class="p-4 text-center text-body-secondary">
                            Không có bài nào.
                        </div>
                    </EmptyDataTemplate>
                </asp:ListView>
            </div>
        </div>

        <nav aria-label="Phân trang" class="mt-3 d-flex justify-content-center">
            <asp:DataPager ID="pager" runat="server" PagedControlID="lvProblems" PageSize="20" QueryStringField="page">
                <Fields>
                    <asp:NextPreviousPagerField ButtonType="Link" ShowFirstPageButton="true" ShowNextPageButton="false"
                        FirstPageText="Đầu" PreviousPageText="Trước" ButtonCssClass="btn btn-sm btn-outline-secondary me-1" />
                    <asp:NumericPagerField ButtonType="Link" ButtonCount="5"
                        NumericButtonCssClass="btn btn-sm btn-outline-secondary me-1"
                        CurrentPageLabelCssClass="btn btn-sm btn-primary me-1" />
                    <asp:NextPreviousPagerField ButtonType="Link" ShowLastPageButton="true" ShowPreviousPageButton="false"
                        NextPageText="Sau" LastPageText="Cuối" ButtonCssClass="btn btn-sm btn-outline-secondary" />
                </Fields>
            </asp:DataPager>
        </nav>
    </div>
</asp:Content>
