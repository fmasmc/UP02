using Microsoft.EntityFrameworkCore;
using ReadCity.Repositories;
using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using ReadCity.ModelsNew;

namespace ReadCity
{
    /// <summary>
    /// Логика взаимодействия для OrdersWindow.xaml
    /// </summary>
    public partial class OrdersWindow : Window
    {
        private User? _currentUser;
        private readonly OrderRepository _orderRepository = new();
        public OrdersWindow(User? currentUser)
        {
            InitializeComponent();
            _currentUser = currentUser;

            if (_currentUser?.IdUserRole == 1)
            {
                AddOrderBtn.Visibility = Visibility.Visible; // Только админ может добавлять
            }

            LoadOrders();
        }
        private void LoadOrders()
        {
            OrdersList.ItemsSource = _orderRepository.GetAll();
        }

        private void AddOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            OrderAddWindow window = new OrderAddWindow(null, _currentUser); // Передаем null (добавление) и текущего юзера
            window.Owner = this;
            if (window.ShowDialog() == true) LoadOrders();
        }

        private void OrdersList_MouseDoubleClick(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (_currentUser?.IdUserRole != 1) return;

            if (OrdersList.SelectedItem != null)
            {
                dynamic selected = OrdersList.SelectedItem;
                int orderId = selected.Id;

                // Передаем ID заказа (редактирование) и текущего юзера
                OrderAddWindow window = new OrderAddWindow(orderId, _currentUser);
                window.Owner = this;
                if (window.ShowDialog() == true) LoadOrders();
            }
        }

        private void DeleteOrder_Click(object sender, RoutedEventArgs e)
        {
            if (_currentUser?.IdUserRole != 1) return;

            if (sender is Button btn && btn.Tag is int orderId)
            {
                var confirm = MessageBox.Show("Вы уверены, что хотите удалить этот заказ?",
                                              "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question);
                if (confirm != MessageBoxResult.Yes) return;

                _orderRepository.Delete(orderId);
                LoadOrders();
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }

    }
}
