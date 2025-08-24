//
//  CoffeeShopCell.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 14.08.25.
//

import UIKit

final class CoffeeShopCell: UICollectionViewCell {
    static let reuseIdentifier = "CoffeeShopCell"

    // UI Elements
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.layer.cornerRadius = 12
        iv.clipsToBounds = true
        return iv
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .label // Adapts to light/dark mode
        return label
    }()

    private let hoursLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        return label
    }()

    private let distanceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        return label
    }()

    private let textStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.alignment = .leading
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // Configure the cell with data
    func configure(with coffeeShop: CoffeeShop) {
        nameLabel.text = coffeeShop.name
        hoursLabel.text = coffeeShop.openHours
        distanceLabel.text = coffeeShop.walkingDistance
        imageView.image = UIImage(systemName: coffeeShop.imageName)
        // Set the icon color and its background
        imageView.tintColor = coffeeShop.color
        imageView.backgroundColor = coffeeShop.color.withAlphaComponent(0.1)
    }

    // Setup UI and constraints for the new layout
    private func setupViews() {
        contentView.backgroundColor = .secondarySystemGroupedBackground
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true

        contentView.addSubview(imageView)
        contentView.addSubview(textStackView)

        textStackView.addArrangedSubview(nameLabel)
        textStackView.addArrangedSubview(hoursLabel)
        textStackView.addArrangedSubview(distanceLabel)

        NSLayoutConstraint.activate([
            // ImageView constraints
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            imageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 70),
            imageView.heightAnchor.constraint(equalToConstant: 70),

            // TextStackView constraints
            textStackView.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            textStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            textStackView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }
}
