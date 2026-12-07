const categories = [
  'Restaurantes',
  'Supermercados',
  'Farmacias',
  'Tiendas',
];

export default function HomePage() {
  return (
    <main className="page">
      <header className="topbar">
        <div className="brand"><span className="brand-mark">S</span> SUPER DELIVERY</div>
        <span className="country">República Dominicana</span>
      </header>

      <section className="hero">
        <p className="eyebrow">TODO LO QUE NECESITAS</p>
        <h1>Tu ciudad, a un pedido de distancia.</h1>
        <p className="intro">
          Comida, supermercado y tiendas en una sola plataforma.
        </p>
        <div className="search">
          <span aria-hidden="true">⌕</span>
          <input aria-label="Buscar" placeholder="¿Qué estás buscando?" />
          <button type="button">Buscar</button>
        </div>
      </section>

      <section className="section">
        <h2>Explora categorías</h2>
        <div className="categories">
          {categories.map((category) => (
            <div className="category" key={category}>
              <span className="category-icon" aria-hidden="true">✦</span>
              <strong>{category}</strong>
            </div>
          ))}
        </div>
      </section>

      <footer>SUPER DELIVERY · Primera versión de desarrollo</footer>
    </main>
  );
}
