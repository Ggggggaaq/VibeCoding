import { useEffect, useMemo, useState } from 'react';
import TourCard from './components/TourCard';
import { CATEGORIES, REGIONS } from './data/regions';

const API_BASE = 'http://localhost:8080/api/tourist-spots';
const MENU_API = 'http://localhost:8080/api/menus';

function App() {
  const [region, setRegion] = useState('전체');
  const [category, setCategory] = useState('전체');
  const [keyword, setKeyword] = useState('');
  const [spots, setSpots] = useState([]);
  const [menus, setMenus] = useState([]);
  const [activeMenu, setActiveMenu] = useState('all');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const params = useMemo(() => {
    const query = new URLSearchParams();
    query.set('region', region === '전체' ? '' : region);
    query.set('category', category === '전체' ? '' : category);
    query.set('keyword', keyword);
    query.set('size', '30');
    return query.toString();
  }, [region, category, keyword]);

  useEffect(() => {
    async function fetchMenus() {
      try {
        const response = await fetch(MENU_API);
        if (!response.ok) {
          return;
        }
        const payload = await response.json();
        setMenus(payload);
      } catch (_) {
        setMenus([]);
      }
    }

    fetchMenus();
  }, []);

  useEffect(() => {
    const controller = new AbortController();

    async function fetchSpots() {
      setLoading(true);
      setError('');
      try {
        const response = await fetch(`${API_BASE}?${params}`, { signal: controller.signal });
        if (!response.ok) {
          throw new Error('데이터를 불러오지 못했습니다.');
        }
        const payload = await response.json();
        setSpots(payload.content || []);
      } catch (err) {
        if (err.name !== 'AbortError') {
          setError('백엔드 연결 또는 데이터 상태를 확인해주세요.');
        }
      } finally {
        setLoading(false);
      }
    }

    fetchSpots();
    return () => controller.abort();
  }, [params]);

  return (
    <main className="page">
      <header className="hero">
        <p className="hero__chip">Korea Top 30 Destination Finder</p>
        <h1>지역별 인기 관광지를
          <span>감성적으로 탐색해보세요</span>
        </h1>
        <p>서울, 부산 포함 전국 모든 지역을 필터링하고 평점 순 TOP 30 결과를 확인할 수 있어요.</p>
      </header>

      <nav className="menu-bar">
        {(menus.length ? menus : [{ id: 0, menuKey: 'all', label: '전체 추천' }]).map((menu) => (
          <button
            key={menu.id}
            type="button"
            className={activeMenu === menu.menuKey ? 'menu-bar__item active' : 'menu-bar__item'}
            onClick={() => setActiveMenu(menu.menuKey)}
          >
            {menu.label}
          </button>
        ))}
      </nav>

      <section className="filters">
        <select value={region} onChange={(e) => setRegion(e.target.value)}>
          {REGIONS.map((item) => <option key={item}>{item}</option>)}
        </select>
        <select value={category} onChange={(e) => setCategory(e.target.value)}>
          {CATEGORIES.map((item) => <option key={item}>{item}</option>)}
        </select>
        <input
          placeholder="관광지 이름을 입력하세요"
          value={keyword}
          onChange={(e) => setKeyword(e.target.value)}
        />
      </section>

      {loading && <p className="state">불러오는 중...</p>}
      {error && <p className="state state--error">{error}</p>}

      <section className="grid">
        {!loading && !spots.length && !error && (
          <p className="state">조건에 맞는 관광지가 없습니다. 데이터를 추가한 뒤 다시 검색해보세요.</p>
        )}
        {spots.map((spot) => <TourCard key={spot.id} spot={spot} />)}
      </section>
    </main>
  );
}

export default App;
