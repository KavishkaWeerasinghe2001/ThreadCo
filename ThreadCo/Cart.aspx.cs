using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ThreadCo
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCartItems();
            }
        }

        private void BindCartItems()
        {
            var cart = ShoppingCart.GetCart();

            if (cart.Count == 0)
            {
                cartContainer.Controls.Add(
                    new LiteralControl("<h2 style='text-align:center;'>Your cart is empty.</h2>")
                );
                continueShoppingBtn.Style.Remove("display");
            }
            else
            {
                rptCartItems.DataSource = cart;
                rptCartItems.DataBind();

                decimal subtotal = cart.Sum(item => item.TotalPrice);
                txtTotalPrice2.Text = $"Rs.{subtotal:0.00}";
                txtFinalTotal.Text = $"Rs.{subtotal:0.00}";
            }
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                string[] args = e.CommandArgument.ToString().Split('|');
                if (args.Length == 2 && int.TryParse(args[0], out int productId))
                {
                    ShoppingCart.RemoveFromCart(productId, args[1]);
                    BindCartItems();
                }
            }
        }

        protected void continueShoppingBtn_Click(object sender, EventArgs e)
        {
            Response.Redirect("Collection.aspx");
        }
    }
}