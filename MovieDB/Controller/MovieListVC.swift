//
//  MovieListVC.swift
//  MovieDB
//
//  Created by Mouli Agastya on 8/27/26.
//

import UIKit

class MovieListVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    var movieList: [Movie] = []
    
    // MARK: - Table View initialization
    
    private lazy var movieTableView: UITableView = {
        let tableView = UITableView()
        tableView.register(MovieListTableViewCell.self, forCellReuseIdentifier: MovieListTableViewCell.identifier)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        movieTableView.dataSource = self
        movieTableView.delegate = self
        
        setUpUI()
        movieList = Movie.getMovieList()
    }
    
    // MARK: - Setting up the UI
    
    func setUpUI() {
        self.title = Constants.movieList.rawValue
        self.view.backgroundColor = .systemBackground
        
        view.addSubview(movieTableView)
        
        NSLayoutConstraint.activate([
            movieTableView.topAnchor.constraint(equalTo: view.topAnchor),
            movieTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            movieTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            movieTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    // MARK: - Table view data source methods
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movieList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MovieListTableViewCell.identifier) as? MovieListTableViewCell
        cell?.loadCellData(movie: movieList[indexPath.row])
        cell?.selectionStyle = .none
        return cell ?? UITableViewCell()
    }
    
    // MARK: - Table view delegate method
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let destinationVC = MovieDetailsVC()
        destinationVC.loadDetailsData(movie: movieList[indexPath.row])
        self.navigationController?.pushViewController(destinationVC, animated: true)
    }
}
