// ShoppingCart.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ThreadCo
{
    public static class ShoppingCart
    {
        private const string CartSessionKey = "Cart";

        public static List<CartItem> GetCart()
        {
            if (HttpContext.Current.Session[CartSessionKey] == null)
            {
                HttpContext.Current.Session[CartSessionKey] = new List<CartItem>();
            }
            return (List<CartItem>)HttpContext.Current.Session[CartSessionKey];
        }

        public static void AddToCart(CartItem item)
        {
            var cart = GetCart();
            var existingItem = cart.Find(x => x.ProductId == item.ProductId && x.Size == item.Size);

            if (existingItem != null)
            {
                existingItem.Quantity += item.Quantity;
            }
            else
            {
                cart.Add(item);
            }
        }

        public static void RemoveFromCart(int productId, string size)
        {
            var cart = GetCart();
            var item = cart.Find(x => x.ProductId == productId && x.Size == size);
            if (item != null)
            {
                cart.Remove(item);
            }
        }

        public static decimal GetTotal()
        {
            var cart = GetCart();
            return cart.Sum(item => item.TotalPrice);
        }

        public static void ClearCart()
        {
            HttpContext.Current.Session[CartSessionKey] = new List<CartItem>();
        }
    }
}