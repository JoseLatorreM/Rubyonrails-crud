import React, { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';

export default function MatchesList() {
  const [selectedMatch, setSelectedMatch] = useState(null);

  const matches = [
    { id: 1, home: 'Real Madrid CF', away: 'FC Barcelona', time: '20:00', date: '2050-11-25', score: '3-2' },
    { id: 2, home: 'Manchester United', away: 'Liverpool FC', time: '18:30', date: '2050-11-25', score: '1-1' },
    { id: 3, home: 'Bayern Munich', away: 'PSG', time: '21:00', date: '2050-11-26', score: '4-3' },
  ];

  return (
    <>
      <div className="space-y-6">
        {matches.map((match, index) => (
          <motion.div
            key={match.id}
            initial={{ opacity: 0, x: -50 }}
            whileInView={{ opacity: 1, x: 0 }}
            viewport={{ once: true }}
            transition={{ delay: index * 0.1 }}
            whileHover={{ scale: 1.02 }}
            onClick={() => setSelectedMatch(match)}
            className="match-card"
          >
            <div className="match-card-glow"></div>
            <div className="match-card-content">
              <div className="flex items-center justify-between">
                <div className="flex-1 text-right">
                  <h3 className="text-2xl font-bold text-white mb-2">{match.home}</h3>
                </div>
                
                <div className="mx-8 text-center">
                  <div className="text-4xl font-black text-green-400 mb-2">{match.score}</div>
                  <div className="text-sm text-white bg-green-500/20 px-4 py-1 rounded-full">
                    {match.time}
                  </div>
                </div>
                
                <div className="flex-1 text-left">
                  <h3 className="text-2xl font-bold text-white mb-2">{match.away}</h3>
                </div>
              </div>
            </div>
          </motion.div>
        ))}
      </div>

      {/* Modal */}
      <AnimatePresence>
        {selectedMatch && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            onClick={() => setSelectedMatch(null)}
            className="fixed inset-0 bg-black/80 backdrop-blur-sm z-50 flex items-center justify-center p-4"
          >
            <motion.div
              initial={{ scale: 0.8, y: 50 }}
              animate={{ scale: 1, y: 0 }}
              exit={{ scale: 0.8, y: 50 }}
              onClick={(e) => e.stopPropagation()}
              className="bg-gray-900 border-2 border-green-500 rounded-3xl p-8 max-w-2xl w-full"
            >
              <h2 className="text-3xl font-bold text-white mb-6 text-center">
                Detalles del Partido
              </h2>
              <div className="text-center space-y-4">
                <p className="text-4xl font-bold text-green-400">{selectedMatch.home} vs {selectedMatch.away}</p>
                <p className="text-6xl font-black text-white">{selectedMatch.score}</p>
                <p className="text-xl text-green-400">{selectedMatch.date} - {selectedMatch.time}</p>
              </div>
              <button
                onClick={() => setSelectedMatch(null)}
                className="mt-8 w-full py-4 bg-gradient-to-r from-green-500 to-green-600 text-white font-bold rounded-full hover:from-green-600 hover:to-green-700 transition-all"
              >
                Cerrar
              </button>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </>
  );
}
