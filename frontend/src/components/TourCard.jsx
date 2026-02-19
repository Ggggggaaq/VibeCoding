const fallbackImage = 'https://images.unsplash.com/photo-1489515217757-5fd1be406fef?auto=format&fit=crop&w=900&q=80';

function TourCard({ spot }) {
  return (
    <article className="tour-card">
      <img src={spot.imageUrl || fallbackImage} alt={spot.name} className="tour-card__image" />
      <div className="tour-card__content">
        <div className="tour-card__meta">
          <span>{spot.region} · {spot.city}</span>
          <span className="tour-card__category">{spot.category || '기타'}</span>
        </div>
        <h3>{spot.name}</h3>
        <p>{spot.shortDescription}</p>
        <div className="tour-card__footer">
          <strong>⭐ {spot.rating} ({spot.reviewCount.toLocaleString()} 리뷰)</strong>
          {spot.sourceUrl && (
            <a href={spot.sourceUrl} target="_blank" rel="noreferrer">원문 보기</a>
          )}
        </div>
      </div>
    </article>
  );
}

export default TourCard;
