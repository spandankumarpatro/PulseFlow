import Navbar from "../components/Navbar";

function MainLayout({ children }) {
    return (
        <>
            <Navbar />

            <main
                style={{
                    maxWidth: "1400px",
                    margin: "0 auto",
                    padding: "32px",
                }}
            >
                {children}
            </main>
        </>
    );
}

export default MainLayout;