//
//  MovieListTableViewCell.swift
//  MovieDB
//
//  Created by Mouli Agastya on 8/27/26.
//

import UIKit

class MovieListTableViewCell: UITableViewCell {
    // MARK: - Initializing identifier, labels and images
    
    static var identifier: String = Constants.identifier.rawValue
    
    var movieImage: UIImageView = {
        let imageView = UIImageView()
        imageView.clipsToBounds = true
        imageView.widthAnchor.constraint(equalToConstant: 150).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 250).isActive = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    var movieTitle: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    var movieRelease: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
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
    
    var movieRating: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Initializer functions
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setUpUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError(Constants.initError.rawValue)
    }
    
    // MARK: - Setting up the UI
    
    func setUpUI() {
        contentView.addSubview(movieImage)
        contentView.addSubview(movieTitle)
        contentView.addSubview(movieRelease)
        contentView.addSubview(movieGenre)
        contentView.addSubview(movieRating)
        
        // MARK: - Adding constraints
        
        NSLayoutConstraint.activate([
            movieImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            movieImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            movieImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            movieTitle.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            movieTitle.leadingAnchor.constraint(equalTo: movieImage.trailingAnchor, constant: 25),
            movieTitle.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            movieRelease.topAnchor.constraint(equalTo: movieTitle.bottomAnchor, constant: 30),
            movieRelease.leadingAnchor.constraint(equalTo: movieImage.trailingAnchor, constant: 25),
            
            movieGenre.topAnchor.constraint(equalTo: movieRelease.bottomAnchor, constant: 20),
            movieGenre.leadingAnchor.constraint(equalTo: movieImage.trailingAnchor, constant: 25),
            movieGenre.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            movieRating.topAnchor.constraint(equalTo: movieGenre.bottomAnchor, constant: 40),
            movieRating.leadingAnchor.constraint(equalTo: movieImage.trailingAnchor, constant: 25),
            // movieRating.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Loading cell data
    
    func loadCellData(movie: Movie) {
        movieImage.image = UIImage(named: movie.movieImage)
        movieTitle.text = movie.movieName
        movieRelease.text = movie.movieRelease
        movieGenre.text = "\(Constants.genres.rawValue) \(movie.movieGenre[0] ?? ""), \(movie.movieGenre[1] ?? "")"
        movieRating.text = "\(Constants.rate.rawValue) \(movie.movieRating)"
    }
}
