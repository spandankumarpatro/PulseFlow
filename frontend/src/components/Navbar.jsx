import { Link } from "react-router-dom";

import "../styles/navbar.css";

function Navbar() {
    return (
        <nav className="navbar">

            <div className="navbar-logo">
                PulseFlow
            </div>

            <div className="navbar-links">

                <Link to="/">
                    Dashboard
                </Link>

                <Link to="/recommendations">
                    Recommendations
                </Link>

                <Link to="/analytics">
                    Analytics
                </Link>

            </div>

        </nav>
    );
}

export default Navbar;