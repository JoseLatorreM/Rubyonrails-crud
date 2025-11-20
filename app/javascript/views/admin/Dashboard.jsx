import React, { useState } from 'react';
import { motion } from 'framer-motion';
import { useSpring, animated } from '@react-spring/web';

export default function Dashboard() {
  const [stats, setStats] = useState([
    { id: 1, label: 'Usuarios', value: 1234, color: '#3B82F6' },
    { id: 2, label: 'Ventas', value: 5678, color: '#10B981' },
    { id: 3, label: 'Pedidos', value: 890, color: '#F59E0B' },
    { id: 4, label: 'Productos', value: 456, color: '#EF4444' },
  ]);

  return (
    <div style={{ padding: '40px', fontFamily: 'system-ui', backgroundColor: '#F9FAFB', minHeight: '100vh' }}>
      <motion.h1
        initial={{ opacity: 0, x: -50 }}
        animate={{ opacity: 1, x: 0 }}
        style={{ color: '#1F2937', marginBottom: '30px', fontSize: '32px' }}
      >
        📊 Panel Administrativo
      </motion.h1>

      <div style={{
        display: 'grid',
        gridTemplateColumns: 'repeat(auto-fit, minmax(250px, 1fr))',
        gap: '20px',
        marginBottom: '40px'
      }}>
        {stats.map((stat, index) => (
          <StatCard key={stat.id} stat={stat} index={index} />
        ))}
      </div>

      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.4 }}
        style={{
          backgroundColor: 'white',
          padding: '30px',
          borderRadius: '12px',
          boxShadow: '0 1px 3px rgba(0,0,0,0.1)'
        }}
      >
        <h2 style={{ color: '#1F2937', marginBottom: '20px' }}>
          Actividad Reciente
        </h2>
        <p style={{ color: '#6B7280' }}>
          Aquí puedes agregar gráficos, tablas y más componentes interactivos con animaciones.
        </p>
      </motion.div>
    </div>
  );
}

function StatCard({ stat, index }) {
  const springProps = useSpring({
    from: { number: 0 },
    to: { number: stat.value },
    config: { duration: 1000 },
    delay: index * 100
  });

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.1 }}
      whileHover={{ y: -5, boxShadow: '0 10px 30px rgba(0,0,0,0.1)' }}
      style={{
        backgroundColor: 'white',
        padding: '24px',
        borderRadius: '12px',
        boxShadow: '0 1px 3px rgba(0,0,0,0.1)',
        cursor: 'pointer',
        borderLeft: `4px solid ${stat.color}`
      }}
    >
      <div style={{ color: '#6B7280', fontSize: '14px', marginBottom: '8px' }}>
        {stat.label}
      </div>
      <animated.div style={{
        color: stat.color,
        fontSize: '32px',
        fontWeight: 'bold'
      }}>
        {springProps.number.to(n => Math.floor(n).toLocaleString())}
      </animated.div>
    </motion.div>
  );
}
