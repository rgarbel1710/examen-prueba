import { useState } from 'react'

export default function App() {
  const [clics, setClics] = useState(0)
  return (
    <main style={{ fontFamily: 'sans-serif', textAlign: 'center', marginTop: '4rem' }}>
      <h1>React del cliente 1</h1>
      <p>Capas: base, ciber, nginx y js</p>
      <button onClick={() => setClics(clics + 1)}>Has pulsado {clics} veces</button>
    </main>
  )
}
