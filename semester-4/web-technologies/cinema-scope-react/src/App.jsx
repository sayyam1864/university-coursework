import React, { useEffect, useState } from "react";
import moviesData from "./private/data";
import comedy from "./private/comedy";
import horror from "./private/horror";
import fantasy from "./private/fantasy";
import crime from "./private/crime";
import drama from "./private/drama";

import Home from "./Components/Home";
import MovieDetail from "./Components/MovieDetail";
import WatchList from "./Components/WatchList";
import Watched from "./Components/Watched";
import "./App.css";

function App() {
  const [movieDisplay, setMovieDisplay] = useState(10);
  const [movieDetails, setMovieDetails] = useState(null);
  const [searchQuery, setSearchQuery] = useState("");
  const [filteredMovies, setFilteredMovies] = useState(moviesData);
  const [watchedMovies, setWatchedMovies] = useState([]);
  const [watchListMovies, setWatchListMovies] = useState([]);
  const [visibility, setVisibility] = useState("");
  const [label, setLabel] = useState("");
  const [currentCategory, setCurrentCategory] = useState("");

  const categoryMovie = () => {
    switch (currentCategory) {
      case "drama":
        setFilteredMovies(drama);
        break;
      case "comedy":
        setFilteredMovies(comedy);
        break;
      case "horror":
        setFilteredMovies(horror);
        break;
      case "fantasy":
        setFilteredMovies(fantasy);
        break;
      case "crime":
        setFilteredMovies(crime);
        break;
        case "default":
        setFilteredMovies(moviesData);
        break;

      default:
        setFilteredMovies(moviesData);
    }
  };

  useEffect(() => {
    categoryMovie();
  }, [currentCategory]);
 

  const handleSearchChange = (query) => {
    setSearchQuery(query);
    const filtered = moviesData.filter((movie) =>
      movie.Title.toLowerCase().includes(query.toLowerCase())
    );
    setFilteredMovies(filtered);
  };

  const handleWatchedMovie = (movie) => {
    if (watchedMovies.length === 0) {
      setWatchedMovies([...watchedMovies, movie]);
    } else {
      watchedMovies.forEach((item) => {
        if (item.Title === movie.Title) {
          console.log("Item already in watched Items");
          setLabel("Movie already in watched Items");
        } else {
          setWatchedMovies([...watchedMovies, movie]);
        }
      });
    }

    console.log(watchedMovies);
  };
  const handleWatchListMovie = (movie) => {
    if (watchListMovies.length === 0) {
      setWatchListMovies([...watchListMovies, movie]);
    } else {
      watchListMovies.forEach((item) => {
        if (item.Title === movie.Title) {
          console.log("Item already in watchlist Items");
          setLabel("Movie already in watchlist Items");
        } else {
          setWatchListMovies([...watchListMovies, movie]);
        }
      });
    }

    console.log(watchListMovies);
  };

  return (
    <div>
      {visibility ? (
        visibility === "Watchlist" ? (
          <WatchList
            watchListMovies={watchListMovies}
            setVisibility={setVisibility}
          />
        ) : (
          <Watched
            watchedMovies={watchedMovies}
            setVisibility={setVisibility}
            setMovieDetails={setMovieDetails}
          />
        )
      ) : movieDetails ? (
        <MovieDetail
          movieDetails={movieDetails}
          setMovieDetails={setMovieDetails}
          handleWatchedMovie={handleWatchedMovie}
          handleWatchListMovie={handleWatchListMovie}
          label={label}
        />
      ) : (
        <Home
          movieDisplay={movieDisplay}
          setMovieDisplay={setMovieDisplay}
          setMovieDetails={setMovieDetails}
          filteredMovies={filteredMovies}
          setFilteredMovies={setFilteredMovies}
          handleSearchChange={handleSearchChange}
          searchQuery={searchQuery}
          setVisibility={setVisibility}
          setCurrentCategory={setCurrentCategory}
        />
      )}
    </div>
  );
}

export default App;
