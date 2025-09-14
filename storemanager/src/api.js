import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:5000',  // Express backend URL
});

export default api;
