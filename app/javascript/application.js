// Entry point for the build script in your package.json
import React from 'react';
import { createRoot } from 'react-dom/client';


// Componentes interactivos del cliente
import MatchesList from './components/client/MatchesList';


// Inicializar componentes interactivos en la página del cliente
const animatedGrid = document.getElementById('animated-grid');
if (animatedGrid) {
  createRoot(animatedGrid).render(<AnimatedGrid />);
}

const floatingFootball = document.getElementById('floating-football');
if (floatingFootball) {
  createRoot(floatingFootball).render(<FloatingFootball />);
}

const matchesList = document.getElementById('matches-list');
if (matchesList) {
  createRoot(matchesList).render(<MatchesList />);
}

// Inicializar dashboard del admin
const adminContainer = document.getElementById('admin-react-root');
if (adminContainer) {
  createRoot(adminContainer).render(<AdminDashboard />);
}
