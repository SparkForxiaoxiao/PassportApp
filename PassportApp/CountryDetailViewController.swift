//
//  CountryDetailViewController.swift
//  PassportApp
//
//  Created for NIT3213 Assignment 2.
//

import MapKit
import UIKit

final class CountryDetailViewController: UIViewController {
    private let country: TravelCountry
    private let mapView = MKMapView()
    private let localTimeLabel = UILabel()
    private var timer: Timer?

    init(country: TravelCountry) {
        self.country = country
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = country.name
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .never

        configureLayout()
        configureMap()
        updateLocalTime()

        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            self?.updateLocalTime()
        }
    }

    deinit {
        timer?.invalidate()
    }

    private func configureLayout() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        let contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 18
        contentView.addSubview(stack)

        let flexibleWidth = stack.widthAnchor.constraint(equalTo: contentView.widthAnchor, constant: -40)
        flexibleWidth.priority = .defaultHigh

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),

            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: contentView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -20),
            stack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            stack.widthAnchor.constraint(lessThanOrEqualToConstant: 760),
            flexibleWidth,
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -28)
        ])

        stack.addArrangedSubview(makeHeaderView())
        stack.addArrangedSubview(makeMapContainer())
        stack.addArrangedSubview(makeInformationView())
    }

    private func configureMap() {
        mapView.removeAnnotations(mapView.annotations)

        let annotation = MKPointAnnotation()
        annotation.coordinate = country.coordinate
        annotation.title = country.name
        annotation.subtitle = country.capital
        mapView.addAnnotation(annotation)

        let region = MKCoordinateRegion(
            center: country.coordinate,
            latitudinalMeters: country.mapDistance,
            longitudinalMeters: country.mapDistance
        )
        mapView.setRegion(region, animated: false)
    }

    private func makeHeaderView() -> UIView {
        let card = makeCard()

        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 10
        card.addSubview(stack)

        let codeLabel = UILabel()
        codeLabel.font = .preferredFont(forTextStyle: .largeTitle)
        codeLabel.adjustsFontForContentSizeCategory = true
        codeLabel.text = country.code
        codeLabel.textColor = .systemBlue

        let nameLabel = UILabel()
        nameLabel.font = .preferredFont(forTextStyle: .title1)
        nameLabel.adjustsFontForContentSizeCategory = true
        nameLabel.text = country.name

        let detailsLabel = UILabel()
        detailsLabel.font = .preferredFont(forTextStyle: .body)
        detailsLabel.adjustsFontForContentSizeCategory = true
        detailsLabel.textColor = .secondaryLabel
        detailsLabel.numberOfLines = 0
        detailsLabel.text = "Capital: \(country.capital)\nVisited: \(country.visitedDate)"

        stack.addArrangedSubview(codeLabel)
        stack.addArrangedSubview(nameLabel)
        stack.addArrangedSubview(detailsLabel)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -20)
        ])

        return card
    }

    private func makeMapContainer() -> UIView {
        let card = makeCard()

        mapView.translatesAutoresizingMaskIntoConstraints = false
        mapView.layer.cornerRadius = 14
        mapView.clipsToBounds = true
        mapView.isRotateEnabled = false
        mapView.accessibilityLabel = "Map showing a pin for \(country.name)"
        card.addSubview(mapView)

        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: card.topAnchor, constant: 12),
            mapView.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            mapView.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            mapView.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),
            mapView.heightAnchor.constraint(greaterThanOrEqualToConstant: 280)
        ])

        return card
    }

    private func makeInformationView() -> UIView {
        let card = makeCard()

        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 14
        card.addSubview(stack)

        stack.addArrangedSubview(makeTitleLabel("Country Information"))
        stack.addArrangedSubview(makeBodyLabel(country.overview))
        stack.addArrangedSubview(makeTitleLabel("Popular Tourist Attractions"))
        stack.addArrangedSubview(makeBodyLabel(country.attractions.map { "- \($0)" }.joined(separator: "\n")))
        stack.addArrangedSubview(makeTitleLabel("Extra Feature: Current Local Time"))

        localTimeLabel.font = .preferredFont(forTextStyle: .title3)
        localTimeLabel.adjustsFontForContentSizeCategory = true
        localTimeLabel.textColor = .systemBlue
        localTimeLabel.numberOfLines = 0
        stack.addArrangedSubview(localTimeLabel)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -20)
        ])

        return card
    }

    private func makeCard() -> UIView {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = .secondarySystemGroupedBackground
        card.layer.cornerRadius = 18
        card.layer.borderWidth = 1
        card.layer.borderColor = UIColor.separator.cgColor
        return card
    }

    private func makeTitleLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .headline)
        label.adjustsFontForContentSizeCategory = true
        label.text = text
        label.numberOfLines = 0
        label.accessibilityTraits.insert(.header)
        return label
    }

    private func makeBodyLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.text = text
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }

    private func updateLocalTime() {
        localTimeLabel.text = "\(country.name): \(country.currentLocalTime())"
    }
}
