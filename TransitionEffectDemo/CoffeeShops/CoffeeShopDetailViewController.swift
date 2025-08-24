//
//  CoffeeShopDetailViewController.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 14.08.25.
//

import UIKit

final class CoffeeShopDetailViewController: UIViewController {

    var coffeeShop: CoffeeShop?

    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        let config = UIImage.SymbolConfiguration(pointSize: 100, weight: .light)
        iv.preferredSymbolConfiguration = config
        return iv
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private let hoursLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .label
        return label
    }()

    private let distanceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .label
        return label
    }()

    private let mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 24
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private let infoStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        populateView()
    }

    private func setupView() {
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .never

        view.addSubview(mainStackView)

        infoStackView.addArrangedSubview(hoursLabel)
        infoStackView.addArrangedSubview(distanceLabel)

        mainStackView.addArrangedSubview(imageView)
        mainStackView.addArrangedSubview(infoStackView)
        mainStackView.addArrangedSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),

            imageView.widthAnchor.constraint(equalToConstant: 120),
            imageView.heightAnchor.constraint(equalToConstant: 120),
        ])
    }

    private func populateView() {
        guard let coffeeShop = coffeeShop else { return }
        title = coffeeShop.name
        imageView.image = UIImage(systemName: coffeeShop.imageName)
        imageView.tintColor = coffeeShop.color
        descriptionLabel.text = coffeeShop.description
        hoursLabel.text = "Hours: \(coffeeShop.openHours)"
        distanceLabel.text = "Distance: \(coffeeShop.walkingDistance)"
    }
}
