using ReadCity.ModelsNew;
using ReadCity.Repositories;
using System.Windows;

namespace ReadCity
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        private readonly UserRepository _userRepository = new();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void Login_Click(object sender, RoutedEventArgs e)
        {
            var user = _userRepository.FindByCredentials(LoginBox.Text, PasswordBox.Password);

            if (user == null)
            {
                MessageBox.Show("Неверный логин или пароль!", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            new CatalogWindow(user).Show();
            Close();
        }

        private void Guest_Click(object sender, RoutedEventArgs e)
        {
            new CatalogWindow(null).Show();
            Close();
        }
    }
}
