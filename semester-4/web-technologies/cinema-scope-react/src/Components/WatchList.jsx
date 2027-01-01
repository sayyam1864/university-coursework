import React from "react";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faArrowLeft } from "@fortawesome/free-solid-svg-icons";

function WatchList(props) {
  const { watchListMovies, setVisibility } = props;
  return (
    <>
      <h1 className="listheader">Movies You Want to Watch</h1>
      <div className="watchlist">
        <p className="iconcontainer">
          <FontAwesomeIcon
            icon={faArrowLeft}
            size="2x"
            className="lefticon"
            onClick={() => setVisibility("")}
          />
        </p>
        {watchListMovies.map((movie, index) => (
          <div key={index} className="card">
            <img src={movie.Poster} height={400} />
            {movie.Title}
          </div>
        ))}
      </div>
    </>
  );
}

export default WatchList;
