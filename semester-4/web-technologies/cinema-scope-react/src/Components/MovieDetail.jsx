import React, { useState } from "react";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faArrowLeft } from "@fortawesome/free-solid-svg-icons";
import { faCheck } from "@fortawesome/free-solid-svg-icons";
import { faPlus } from "@fortawesome/free-solid-svg-icons";
import { faHeart } from "@fortawesome/free-regular-svg-icons";
import { faHeart as FilledHeart } from "@fortawesome/free-solid-svg-icons";
import Navbar from "./Navbar";
import { width } from "@fortawesome/free-brands-svg-icons/fa42Group";

function MovieDetail(props) {
  const {
    movieDetails,
    setMovieDetails,
    handleWatchedMovie,
    handleWatchListMovie,
    label,
  } = props;
  const [heartIcon, setHeartIcon] = useState(faHeart);
  const [plusIcon, setPlusIcon] = useState(faPlus);
  return (
    <div className="showMovieDetails">
      <div className="container">
        <p className="iconcontainer">
          <FontAwesomeIcon
            icon={faArrowLeft}
            size="2x"
            className="lefticon"
            onClick={() => setMovieDetails(null)}
          />
        </p>

        <div className="detail-container">
          <div className="image">
            <img src={movieDetails.Poster} width={500} height={500} />
          </div>

          <div className="detials">
            <h1>{movieDetails.Title}</h1>
            <p>
              <span>Type: </span>
              {movieDetails.Type}
            </p>
            <p>
              <span>Year: </span>
              {movieDetails.Year}
            </p>
            <p>
              <span>Genre: </span> {movieDetails.Genre}
            </p>
            <p>
              <span>Director: </span> {movieDetails.Director}
            </p>
            <p>
              <span>Actors: </span>
              {movieDetails.Actors}
            </p>
            <p style={{width:600}} className="plot">
              <span>Plot: </span>
              {movieDetails.Plot}
            </p>
            <div className="track-movies">
              <button
                className="btn"
                onClick={() => {
                  handleWatchListMovie(movieDetails);
                  setHeartIcon(FilledHeart);
                  setPlusIcon(faPlus);
                }}
              >
                Add to Watchlist <FontAwesomeIcon icon={heartIcon} />
              </button>
              <button
                className="btn"
                onClick={() => {
                  handleWatchedMovie(movieDetails);
                  setPlusIcon(faCheck);
                  setHeartIcon(faHeart);
                }}
              >
                Add to Watched <FontAwesomeIcon icon={plusIcon} />
              </button>
            </div>
            <p style={{ color: "red" }}>{label}</p>
          </div>
        </div>
      </div>
    </div>
  );
}

export default MovieDetail;
