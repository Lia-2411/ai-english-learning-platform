import { useEffect } from 'react';
import { useAuthStore } from '../store/authStore';

export default function DashboardPage() {
  const { user, logout } = useAuthStore();

  useEffect(() => {
    // Load dashboard data here
  }, []);

  return (
    <div className="min-h-screen bg-gray-50">
      <nav className="bg-white shadow">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex justify-between items-center">
          <h1 className="text-2xl font-bold text-blue-600">🌍 English Learning</h1>
          <button
            onClick={logout}
            className="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg"
          >
            Logout
          </button>
        </div>
      </nav>

      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="bg-white rounded-lg shadow p-6">
          <h2 className="text-3xl font-bold mb-4">Welcome, {user?.username || user?.email}!</h2>
          <p className="text-gray-600">Dashboard coming soon...</p>
        </div>
      </main>
    </div>
  );
}
