//
//  MovieDetailsVC.swift
//  MovieDB
//
//  Created by Mouli Agastya on 8/27/26.
//

import UIKit

class MovieDetailsVC: UIViewController {
    // MARK: Initializing labels and images
    var movieImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.widthAnchor.constraint(equalToConstant: 500).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 200).isActive = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    var movieTitle: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieRating: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieRelease: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieGenre: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieRuntime: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieLanguage: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieOverview: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - View did load function
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Constants.movieDetails.rawValue
        self.view.backgroundColor = .systemBackground
        setUpUI()
    }
    
    // MARK: - Setting up the UI
    func setUpUI() {
        view.addSubview(movieImage)
        view.addSubview(movieTitle)
        view.addSubview(movieRating)
        view.addSubview(movieRelease)
        view.addSubview(movieGenre)
        view.addSubview(movieRuntime)
        view.addSubview(movieLanguage)
        view.addSubview(movieOverview)
        
        // MARK: - Adding constraints
        
        NSLayoutConstraint.activate([
            movieImage.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            movieImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            movieTitle.topAnchor.constraint(equalTo: movieImage.bottomAnchor, constant: 16),
            movieTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            movieTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieRating.topAnchor.constraint(equalTo: movieTitle.bottomAnchor, constant: 8),
            movieRating.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            movieRating.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieRelease.topAnchor.constraint(equalTo: movieRating.bottomAnchor, constant: 8),
            movieRelease.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            movieRelease.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieGenre.topAnchor.constraint(equalTo: movieRelease.bottomAnchor, constant: 8),
            movieGenre.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            movieGenre.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieRuntime.topAnchor.constraint(equalTo: movieImage.bottomAnchor, constant: 50),
            movieRuntime.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieLanguage.topAnchor.constraint(equalTo: movieRuntime.bottomAnchor, constant: 8),
            movieLanguage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            movieOverview.topAnchor.constraint(equalTo: movieGenre.bottomAnchor, constant: 12),
            movieOverview.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            movieOverview.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
    }
    
    // MARK: - Loading details data
    
    func loadDetailsData(movie: Movie) {
        movieImage.image = UIImage(named: movie.movieImage)
        movieTitle.text = movie.movieName
        movieRelease.text = "\(Constants.release.rawValue) \(movie.movieRelease)"
        movieOverview.text = "\(Constants.overview.rawValue) \(movie.movieOverview)"
        movieLanguage.text = "\(Constants.language.rawValue) \(movie.movieLanguage)"
        movieRuntime.text = "\(Constants.runtime.rawValue) \(movie.movieRuntime)"
        movieRating.text = "\(Constants.rate.rawValue) \(movie.movieRating)"
        movieGenre.text = "\(Constants.genres.rawValue) \(movie.movieGenre[0] ?? ""), \(movie.movieGenre[1] ?? "")"
    }
}
