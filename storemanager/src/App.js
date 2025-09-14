import React, { useState } from 'react';

// Simple SystemAdminDashboard component
function SystemAdminDashboard({ stores, users, handleLogout, handleUpdatePassword }) {
  return (
    <div style={styles.dashboardContainer}>
      <h1 style={styles.title}>🌟 Admin Dashboard</h1>
      <div style={styles.dashboardHeader}>
        <button style={styles.actionButton} onClick={handleUpdatePassword}>Update Password</button>
        <button style={styles.logoutButton} onClick={handleLogout}>Logout</button>
      </div>

      <h2>All Users</h2>
      <ul>
        {users.map((user, idx) => (
          <li key={idx}>{user.name} - {user.email} ({user.role})</li>
        ))}
      </ul>

      <h2>All Stores</h2>
      {stores.map(store => (
        <div key={store.id} style={styles.storeCard}>
          <h3>{store.name}</h3>
          <p><strong>Address:</strong> {store.address}</p>
          <p><strong>Owner Email:</strong> {store.ownerEmail}</p>
          <p><strong>Overall Rating:</strong> {store.overallRating}</p>
        </div>
      ))}
    </div>
  );
}

function App() {
  const [isLogin, setIsLogin] = useState(true);
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [name, setName] = useState('');
  const [address, setAddress] = useState('');
  const [role, setRole] = useState('Normal User');
  const [registeredUsers, setRegisteredUsers] = useState([]);
  const [stores, setStores] = useState([
    { id: 1, name: 'SuperMart', address: '123 Main St', overallRating: 4.2, ownerEmail: 'owner1@store.com', ratings: [] },
    { id: 2, name: 'TechStore', address: '456 Market Ave', overallRating: 3.8, ownerEmail: 'owner2@store.com', ratings: [] },
    { id: 3, name: 'FreshFoods', address: '789 Grocery Rd', overallRating: 4.5, ownerEmail: 'owner1@store.com', ratings: [] },
  ]);
  const [searchQuery, setSearchQuery] = useState('');
  const [currentUser, setCurrentUser] = useState(null);

  const handleRegister = (e) => {
    e.preventDefault();
    if (!name || !email || !password || !address) {
      alert('All fields are required');
      return;
    }

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const passwordRegex = /^(?=.*[A-Z])(?=.*[\W_]).{8,16}$/;
    if (!emailRegex.test(email)) {
      alert('Invalid email format');
      return;
    }
    if (!passwordRegex.test(password)) {
      alert('Password must be 8-16 chars, include uppercase and special char');
      return;
    }

    const existingUser = registeredUsers.find(u => u.email === email);
    if (existingUser) {
      alert('User already exists');
      return;
    }

    const newUser = { name, email, address, password, role };
    setRegisteredUsers([...registeredUsers, newUser]);
    alert('Registration successful!');
    setIsLogin(true);
    setName('');
    setEmail('');
    setPassword('');
    setAddress('');
  };

  const handleLogin = (e) => {
    e.preventDefault();
    const user = registeredUsers.find(u => u.email === email && u.password === password);

    if (user) {
      setCurrentUser(user);
      setIsLoggedIn(true);
      setEmail('');
      setPassword('');
    } else {
      alert('Invalid email or password');
    }
  };

  const handleLogout = () => {
    setIsLoggedIn(false);
    setCurrentUser(null);
  };

  const handleUpdatePassword = () => {
    const newPass = prompt('Enter new password (8-16 chars, 1 uppercase, 1 special char):');
    if (!newPass || !/^(?=.*[A-Z])(?=.*[\W_]).{8,16}$/.test(newPass)) {
      alert('Invalid password format');
      return;
    }

    const updatedUsers = registeredUsers.map(u =>
      u.email === currentUser.email ? { ...u, password: newPass } : u
    );
    setRegisteredUsers(updatedUsers);
    alert('Password updated successfully!');
  };

  const handleSubmitRating = (storeId) => {
    const rating = parseFloat(prompt('Enter your rating (1 to 5):'));
    if (isNaN(rating) || rating < 1 || rating > 5) {
      alert('Invalid rating');
      return;
    }

    const updatedStores = stores.map(store => {
      if (store.id === storeId) {
        const existingRatingIndex = store.ratings.findIndex(r => r.userEmail === currentUser.email);
        let newRatings = [...store.ratings];
        if (existingRatingIndex >= 0) {
          newRatings[existingRatingIndex].rating = rating;
        } else {
          newRatings.push({ userEmail: currentUser.email, rating });
        }
        const overall = (newRatings.reduce((sum, r) => sum + r.rating, 0) / newRatings.length).toFixed(1);
        return { ...store, ratings: newRatings, overallRating: parseFloat(overall) };
      }
      return store;
    });

    setStores(updatedStores);
    alert('Rating submitted!');
  };

  const filteredStores = stores.filter(store =>
    store.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
    store.address.toLowerCase().includes(searchQuery.toLowerCase())
  );

  if (isLoggedIn) {
    if (currentUser.role === 'System Administrator') {
      return (
        <SystemAdminDashboard
          stores={stores}
          users={registeredUsers}
          handleLogout={handleLogout}
          handleUpdatePassword={handleUpdatePassword}
        />
      );
    }

    if (currentUser.role === 'Normal User') {
      return (
        <div style={styles.dashboardContainer}>
          <h1 style={styles.title}>Welcome, {currentUser.name}</h1>
          <div style={styles.dashboardHeader}>
            <button style={styles.actionButton} onClick={handleUpdatePassword}>Update Password</button>
            <button style={styles.logoutButton} onClick={handleLogout}>Logout</button>
          </div>

          <input
            type="text"
            placeholder="Search stores by name or address"
            value={searchQuery}
            onChange={e => setSearchQuery(e.target.value)}
            style={styles.searchInput}
          />

          <div style={styles.storeList}>
            {filteredStores.map(store => {
              const userRatingObj = store.ratings.find(r => r.userEmail === currentUser.email);
              const userRating = userRatingObj ? userRatingObj.rating : 'N/A';
              return (
                <div key={store.id} style={styles.storeCard}>
                  <h2>{store.name}</h2>
                  <p><strong>Address:</strong> {store.address}</p>
                  <p><strong>Overall Rating:</strong> {store.overallRating}</p>
                  <p><strong>Your Rating:</strong> {userRating}</p>
                  <button style={styles.ratingButton} onClick={() => handleSubmitRating(store.id)}>
                    Submit/Update Rating
                  </button>
                </div>
              );
            })}
            {filteredStores.length === 0 && <p>No stores found.</p>}
          </div>
        </div>
      );
    }

    if (currentUser.role === 'Store Owner') {
      const ownerStores = stores.filter(store => store.ownerEmail === currentUser.email);
      return (
        <div style={styles.dashboardContainer}>
          <h1 style={styles.title}>Store Owner Dashboard</h1>
          <div style={styles.dashboardHeader}>
            <button style={styles.actionButton} onClick={handleUpdatePassword}>Update Password</button>
            <button style={styles.logoutButton} onClick={handleLogout}>Logout</button>
          </div>

          {ownerStores.map(store => {
            const avgRating = store.ratings.length > 0
              ? (store.ratings.reduce((sum, r) => sum + r.rating, 0) / store.ratings.length).toFixed(1)
              : 'N/A';

            return (
              <div key={store.id} style={styles.storeCard}>
                <h2>{store.name}</h2>
                <p><strong>Address:</strong> {store.address}</p>
                <p><strong>Average Rating:</strong> {avgRating}</p>
                <h3>User Ratings:</h3>
                <ul>
                  {store.ratings.length > 0 ? store.ratings.map((r, idx) => (
                    <li key={idx}>{r.userEmail}: {r.rating}</li>
                  )) : <li>No ratings yet.</li>}
                </ul>
              </div>
            );
          })}
        </div>
      );
    }
  }

  return (
    <div style={styles.container}>
      <h1 style={styles.title}>{isLogin ? 'Login' : 'Register'}</h1>
      <form onSubmit={isLogin ? handleLogin : handleRegister} style={styles.form}>
        {!isLogin && (
          <>
            <input
              style={styles.input}
              type="text"
              placeholder="Name"
              value={name}
              onChange={e => setName(e.target.value)}
              required
            />
            <input
              style={styles.input}
              type="text"
              placeholder="Address"
              value={address}
              onChange={e => setAddress(e.target.value)}
              required
            />
            <select style={styles.input} value={role} onChange={e => setRole(e.target.value)}>
              <option value="System Administrator">System Administrator</option>
              <option value="Normal User">Normal User</option>
              <option value="Store Owner">Store Owner</option>
            </select>
          </>
        )}
        <input
          style={styles.input}
          type="email"
          placeholder="Email"
          value={email}
          onChange={e => setEmail(e.target.value)}
          required
        />
        <input
          style={styles.input}
          type="password"
          placeholder="Password"
          value={password}
          onChange={e => setPassword(e.target.value)}
          required
        />
        <button type="submit" style={styles.submitButton}>
          {isLogin ? 'Login' : 'Register'}
        </button>
      </form>
      <button style={styles.toggleButton} onClick={() => setIsLogin(!isLogin)}>
        {isLogin ? 'Switch to Register' : 'Switch to Login'}
      </button>
    </div>
  );
}

const styles = {
  container: {
    maxWidth: '400px',
    margin: '50px auto',
    padding: '20px',
    backgroundColor: '#f0f8ff',
    borderRadius: '10px',
    border: '2px solid #0077cc',
    boxShadow: '0 0 10px rgba(0, 0, 0, 0.1)',
    fontFamily: 'Arial, sans-serif',
  },
  dashboardContainer: {
    maxWidth: '800px',
    margin: '20px auto',
    padding: '20px',
    backgroundColor: '#f9fafb',
    borderRadius: '10px',
    border: '1px solid #ccc',
    fontFamily: 'Arial, sans-serif',
  },
  title: {
    textAlign: 'center',
    fontWeight: 'bold',
    color: '#333',
  },
  form: {
    display: 'flex',
    flexDirection: 'column',
    gap: '10px',
  },
  input: {
    padding: '10px',
    fontSize: '16px',
    borderRadius: '5px',
    border: '1px solid #0077cc',
  },
  submitButton: {
    padding: '10px',
    fontSize: '18px',
    backgroundColor: '#0077cc',
    color: 'white',
    border: 'none',
    borderRadius: '5px',
    cursor: 'pointer',
  },
  toggleButton: {
    marginTop: '10px',
    background: 'none',
    border: 'none',
    color: '#0077cc',
    cursor: 'pointer',
    textDecoration: 'underline',
  },
  dashboardHeader: {
    display: 'flex',
    justifyContent: 'space-between',
    marginBottom: '20px',
  },
  actionButton: {
    backgroundColor: '#4caf50',
    color: 'white',
    border: 'none',
    borderRadius: '5px',
    padding: '8px 16px',
    cursor: 'pointer',
  },
  logoutButton: {
    backgroundColor: '#e53935',
    color: 'white',
    border: 'none',
    borderRadius: '5px',
    padding: '8px 16px',
    cursor: 'pointer',
  },
  searchInput: {
    padding: '10px',
    width: '100%',
    fontSize: '16px',
    borderRadius: '5px',
    border: '1px solid #0077cc',
    marginBottom: '20px',
  },
  storeList: {
    display: 'grid',
    gap: '15px',
  },
  storeCard: {
    border: '1px solid #ddd',
    borderRadius: '8px',
    padding: '15px',
    backgroundColor: '#fff',
  },
  ratingButton: {
    marginTop: '10px',
    backgroundColor: '#0077cc',
    color: 'white',
    padding: '8px 12px',
    border: 'none',
    borderRadius: '5px',
    cursor: 'pointer',
  },
};

export default App;
