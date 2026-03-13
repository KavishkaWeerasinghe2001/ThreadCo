<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ThreadCo.Cart" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cart</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .Logo {
            display: flex;
            align-items: center;
            padding: 10px;
            position: relative;
            height: 120px;
        }

        .Logo img {
            height: 100px;
            width: auto;
            margin-top: -50px;
        }

        .Topic h1 {
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
            margin-top: -50px;
            font-size: 36px;
            font-weight: bold;
            font-family: 'Georgia', serif;
            letter-spacing: 4px;
            color: black;
        }

        .Logo .cart img {
            width: 30px;
            height: auto;
            margin-left: 1320px;
            margin-bottom: 15px;
            cursor: pointer;
        }

        nav {
            background-color: black;
            width: 101%;
            height: 55px;
            overflow: hidden;
            margin-top: -50px;
            margin-left: -15px;
        }

        nav ul {
            display: flex;
            padding: 0;
            margin: 0;
            list-style: none;
            margin-left: 105px;
        }

        nav ul li a {
            display: block;
            padding: 20px 8px;
            text-decoration: none;
            color: white;
        }

        nav ul li a:hover {
            color: gray;
        }

        .cart-container {
            display: flex;
            justify-content: space-between;
            padding: 40px 80px;
        }

        .cart-left {
            width: 60%;
        }

        .cart-item {
            position: relative;
            display: flex;
            border: 2px solid #ccc;
            padding: 20px;
            max-width: 760px;
            margin-bottom: 10px;
        }

        .cart-item img {
            width: 120px;
            height: auto;
            margin-right: 20px;
        }

        .cart-details {
            flex: 1;
        }

        .cart-details p {
            margin: 5px 0;
        }

        .cart-details .remove-item {
            position: absolute;
            right: 20px;
            top: 20px;
            cursor: pointer;
            font-size: 24px;
            color: black;
        }

        .quantity {
            display: flex;
            align-items: center;
            margin-top: 10px;
        }

        .quantity input {
            width: 20px;
            text-align: center;
            margin: 0 5px;
        }

        .quantity button {
            padding: 5px 10px;
            cursor: pointer;
            background-color: lightgray;
            border: none
        }

        .price-box, .total-box {
            border: none;
            background-color: transparent;
            outline: none;
        }

        .cart-comments textarea {
            width: 90%;
            padding: 10px;
            border: 1px solid #ccc;
        }

        .secure-note {
            margin-top: 20px;
            color: green;
        }

        .cart-right {
            width: 35%;
            border-left: 1px solid #ccc;
            padding-left: 40px;
        }

        .cart-right .total-box2 {
            text-align: right;
            border: none;
            background-color: transparent;
            outline: none;
            margin-left: 340px;
            padding-top: 0px;
            position: relative;
            top: -20px;
        }

        .cart-right .total-box3 {
            text-align: right;
            border: none;
            background-color: transparent;
            outline: none;
            margin-left: 340px;
            padding-top: 0px;
            position: relative;
            top: -20px;
        }

        .cart-right input[type="text"] {
            width: 100%;
            padding: 8px;
            margin-bottom: 10px;
        }

        .cart-right button {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            cursor: pointer;
        }

        .btn-primary {
            background-color: black;
            color: white;
            border: none;
        }

        .btn-primary:hover {
            background-color: dimgrey;
        }

        .btn-outline {
            background-color: dimgrey;
            color: white;
            border: none;
            padding: 10px;
        }

        .btn-outline:hover {
            background-color: black;
            color: white;
        }

        .footer {
            background-color: #111;
            color: white;
            padding: 40px 20px;
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
        }

        .footer-column {
            flex: 1 1 200px;
            margin-left: 50px;
            margin-right: 50px;
        }

        .footer-column h4 {
            margin-bottom: 15px;
            font-size: 16px;
        }

        .footer-column ul {
            list-style: none;
            padding: 0;
        }

        .footer-column ul li {
            margin-bottom: 10px;
        }

        .footer-column ul li a {
            color: #ccc;
            text-decoration: none;
            font-size: 14px;
        }

        .footer-column ul li a:hover {
            color: #fff;
        }

        .newsletter input[type="email"],
        .newsletter input[type="submit"] {
            padding: 8px;
            border: none;
            border-radius: 3px;
        }

        .newsletter input[type="email"] {
            width: 70%;
            margin-right: 5px;
        }

        .newsletter input[type="submit"] {
            background-color: #fff;
            color: #000;
            cursor: pointer;
        }

        .social-icons {
            margin-top: 15px;
        }

        .social-icons i {
            font-size: 20px;
            color: #fff;
            margin-right: 10px;
            cursor: pointer;
        }
        .auto-style1 {
            width: 65%;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="Logo">
            <a href="Home.aspx"><img src="images/New_logo.png" alt="Logo" /></a>
            <div class="Topic"><h1>THREAD CO</h1></div>
            <div class="cart"><img src="images/cart_Logo.png" alt="Cart" /></div>
        </div>

        <nav>
            <ul>
                <li><a href="Collection.aspx">COLLECTION</a></li>
                <li><a href="Trends.aspx">TRENDS</a></li>
                <li><a href="New_Arrivals.aspx">NEW ARRIVALS</a></li>
                <li><a href="ContactUs.aspx">CONTACT US</a></li>
                <li><a href="AboutUs.aspx">ABOUT US</a></li>
            </ul>
        </nav>

        <h2 style="margin-left:75px;">Your Cart</h2><br />

        <div class="cart-container">
            <div class="cart-left">
                <asp:Panel ID="cartContainer" runat="server">
                    <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                        <ItemTemplate>
                            <div class="cart-item">
                                <img src='<%# Eval("ImageUrl") %>' alt="Product" />
                                <div class="cart-details">
                                    <p><strong><%# Eval("Name") %></strong></p>
                                    <p>&nbsp;</p>
                                    <p>Size: <%# Eval("Size") %></p>
                                    <p>
                                        <br /><br />&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:Label ID="Label1" runat="server" Text="Price"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:Label ID="Label2" runat="server" Text="Quantity"></asp:Label>
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:Label ID="Label3" runat="server" Text="Total Price"></asp:Label>
                                    </p>

                                    <div class="quantity">
                                        <asp:TextBox ID="txtPrice" runat="server" Text='<%# "Rs." + Eval("Price", "{0:0.00}") %>' CssClass="price-box" ReadOnly="True" Width="97px"></asp:TextBox>
                                        <span style="width: 30px;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </span>
                                        <button class="minusIcon">-</button>
                                        <input id="quantityInput" value='<%# Eval("Quantity") %>' min="1" />
                                        <button class="plusIcon">+</button>
                                        <span style="margin-left: 20px;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            <asp:TextBox ID="txtTotalPrice" runat="server" Text='<%# "Rs." + Eval("TotalPrice", "{0:0.00}") %>' CssClass="total-box" ReadOnly="True" Width="97px"></asp:TextBox>
                                        </span>
                                    </div>
                                </div>
                                <asp:LinkButton ID="lnkRemove" runat="server" 
                                    CommandName="RemoveItem"
                                    CommandArgument='<%# Eval("ProductId") + "|" + Eval("Size") %>' 
                                    CssClass="remove-item">×</asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>

                <div class="cart-comments">
                    <h4>Additional Comments</h4>
                    <textarea rows="4" placeholder="Special instruction for seller..."></textarea>
                </div>
                <p class="secure-note"><i class="fas fa-lock"></i> Secure Shopping Guarantee</p>
            </div>

            <div class="cart-right">
                <h3>Order Summary</h3>
                <hr />
                <p>Subtotal:<span><asp:TextBox ID="txtTotalPrice2" runat="server" CssClass="total-box2" ReadOnly="True" Width="97px"></asp:TextBox></span>&nbsp;</p>
                <p>Coupon Code:</p>
                <input type="text" placeholder="Enter Coupon Code" />
                <p style="font-size: 12px; color: gray;">Coupon code will be applied on the checkout page</p>
                <hr />
                <p><strong>Total:</strong> <span><asp:TextBox ID="txtFinalTotal" runat="server" CssClass="total-box3" ReadOnly="True" Width="97px"></asp:TextBox></span></p>
                <p style="font-size: 12px; color: gray;">Tax included and shipping calculated at checkout</p>
                <button class="btn-primary">PROCEED TO CHECKOUT</button>
                <button class="btn-outline">CONTINUE SHOPPING</button>
            </div>
        </div>

        <!--hidden continue shopping button -->
        <div style="text-align:center; padding: 20px;">
            <asp:Button ID="continueShoppingBtn" runat="server" Text="CONTINUE SHOPPING" 
                CssClass="btn-outline" OnClick="continueShoppingBtn_Click" Style="display:none;" />
        </div>

        <div class="footer">
            <div class="footer-column" style="margin-left:150px">
                <h4>SHOP</h4>
                <ul>
                    <li><a href="#">Home</a></li>
                    <li><a href="#">New Arrivals</a></li>
                    <li><a href="#">View Collections</a></li>
                    <li><a href="#">Member Bureau</a></li>
                    <li><a href="#">Scylla Tellus</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h4>INFORMATION</h4>
                <ul>
                    <li><a href="#">About Us</a></li>
                    <li><a href="#">Contact Us</a></li>
                    <li><a href="#">Angel Club</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h4>TERMS OF USE</h4>
                <ul>
                    <li><a href="#">Terms & Conditions</a></li>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Shipping & Returns</a></li>
                </ul>
            </div>
            <div class="footer-column newsletter" style="margin-right:150px">
                <h4>NEWSLETTER SIGN UP</h4>
                <p>Sign up for exclusive updates, new arrivals & insider-only discounts</p>
                <form>
                    <input type="email" placeholder="Enter your email address" /><br /><br />
                    <input type="submit" value="SUBMIT" />
                </form>
                <div class="social-icons">
                    <i class="fab fa-facebook-f"></i>
                    <i class="fab fa-twitter"></i>
                    <i class="fab fa-instagram"></i>
                </div>
            </div>
        </div>

        <p align="center">&copy; <%: DateTime.Now.Year %> - My ASP.NET Application</p>
    </form>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Handle quantity changes
            document.querySelectorAll(".quantity").forEach(function (quantityContainer) {
                const minusBtn = quantityContainer.querySelector(".minusIcon");
                const plusBtn = quantityContainer.querySelector(".plusIcon");
                const quantityInput = quantityContainer.querySelector("input[type='number']");
                const priceBox = quantityContainer.querySelector(".price-box");
                const totalBox = quantityContainer.querySelector(".total-box");
                const subtotalBox = document.getElementById("<%= txtTotalPrice2.ClientID %>");
                const finalTotalBox = document.getElementById("<%= txtFinalTotal.ClientID %>");

                function parsePrice(str) {
                    return parseFloat(str.replace(/[^\d.]/g, '')) || 0;
                }

                function updateTotal() {
                    const unitPrice = parsePrice(priceBox.value);
                    const qty = parseInt(quantityInput.value) || 1;
                    const total = unitPrice * qty;
                    totalBox.value = "Rs." + total.toFixed(2);

                    // Update subtotal and final total by summing all items
                    let subtotal = 0;
                    document.querySelectorAll(".total-box").forEach(function (box) {
                        subtotal += parsePrice(box.value);
                    });

                    subtotalBox.value = "Rs." + subtotal.toFixed(2);
                    finalTotalBox.value = "Rs." + subtotal.toFixed(2);
                }

                if (minusBtn) {
                    minusBtn.addEventListener("click", function (e) {
                        e.preventDefault();
                        let current = parseInt(quantityInput.value) || 1;
                        if (current > 1) {
                            quantityInput.value = current - 1;
                            updateTotal();
                        }
                    });
                }

                if (plusBtn) {
                    plusBtn.addEventListener("click", function (e) {
                        e.preventDefault();
                        let current = parseInt(quantityInput.value) || 1;
                        quantityInput.value = current + 1;
                        updateTotal();
                    });
                }

                if (quantityInput) {
                    quantityInput.addEventListener("input", function () {
                        updateTotal();
                    });
                }
            });
        });
    </script>
</body>
</html>
