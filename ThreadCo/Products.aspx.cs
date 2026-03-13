// Products.aspx.cs
using System;
using System.Linq;
using System.Web.UI;

namespace ThreadCo
{
    public partial class Products : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int productId;
                    if (int.TryParse(Request.QueryString["id"], out productId))
                    {
                        DisplayProduct(productId);
                    }
                    else
                    {
                        Response.Redirect("Collection.aspx");
                    }
                }
                else
                {
                    Response.Redirect("Collection.aspx");
                }
            }
        }

        private void DisplayProduct(int productId)
        {
            var product = ItemRepository.GetItemById(productId);

            if (product != null)
            {
                productTitle.InnerText = product.Name;
                price.InnerText = $"Rs.{product.Price:0.00}";
                productImage.Src = product.ImageUrl;
                material.InnerText = product.Material;
                weight.InnerText = product.Weight;
                productDescription.InnerHtml = product.FullDescription;

                // Calculate installment price (price / 3)
                decimal installment = product.Price / 3;
                installmentPrice.InnerText = $"Rs.{installment:0.00}";

                // Generate SKU based on product ID
                sku.InnerText = $"THREAD{product.Id.ToString().PadLeft(8, '0')}";
            }
            else
            {
                Response.Redirect("Collection.aspx");
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int productId))
            {
                var product = ItemRepository.GetItemById(productId);
                if (product != null)
                {
                    // Get quantity (default to 1 if invalid)
                    int quantity = 1;
                    if (!int.TryParse(txtQuantity.Text, out quantity) || quantity < 1)
                    {
                        quantity = 1;
                    }

                    // Get selected size
                    string size = ddlSize.SelectedValue ?? "Not Selected";

                    var cartItem = new CartItem
                    {
                        ProductId = product.Id,
                        Name = product.Name,
                        ImageUrl = product.ImageUrl,
                        Price = product.Price,
                        Quantity = quantity,
                        Size = size
                    };

                    ShoppingCart.AddToCart(cartItem);
                    Response.Redirect("Cart.aspx");
                }
            }
        }
    }
}