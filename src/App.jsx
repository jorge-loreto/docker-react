import './App.css';
import { useState } from 'react';

function App() {
  const [counter, setCounter] = useState(0);

  return (
    <div>
      <h1>Hello React!</h1>
      <p>Welcome to my first React application.</p>
      <h2>Counter {counter}</h2>

      <button onClick={()=> setCounter(counter+1)}>
        Increaseeeee
      </button>
      <button onClick={()=> setCounter(counter-1)}>
        Decreaseeeee
      </button>
    </div>
  );

}

export default App;
