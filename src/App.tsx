import './App.css';

function App() {
    return (
        <div className="app-container">
            <div className="card">
                <div className="logo-container">
                    <div className="logo-circle">
                        <span className="logo-icon">🚀</span>
                    </div>
                </div>
                <h1 className="hello-text">Hello World</h1>
                <p className="subtitle">Neutralino + React + TypeScript</p>
                <div className="platform-badges">
                    <span className="badge">🍎 macOS</span>
                    <span className="badge">🪟 Windows</span>
                    <span className="badge">🐧 Linux</span>
                </div>
            </div>
            <p className="footer">
                Execute com <code>--run</code> para modo CLI
            </p>
        </div>
    );
}

export default App;
