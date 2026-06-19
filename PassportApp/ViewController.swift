//
//  ViewController.swift
//  PassportApp
//
//  Created by Guest User on 2026/6/17.
//

import UIKit

final class ViewController: UIViewController {
    private let profile = PassportSampleData.profile
    private let countries = PassportSampleData.countries

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let contentStack = UIStackView()
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private var tableHeightConstraint: NSLayoutConstraint?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Passport"
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .always

        configureScrollView()
        configureContentStack()
        configureTableView()
        buildContent()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableHeightConstraint?.constant = tableView.contentSize.height
    }

    private func configureScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = true
        view.addSubview(scrollView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func configureContentStack() {
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = 18
        contentView.addSubview(contentStack)

        let maxWidth = contentStack.widthAnchor.constraint(lessThanOrEqualToConstant: 720)
        let flexibleWidth = contentStack.widthAnchor.constraint(equalTo: contentView.widthAnchor, constant: -40)
        flexibleWidth.priority = .defaultHigh

        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(greaterThanOrEqualTo: contentView.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -20),
            contentStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            contentStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -28),
            maxWidth,
            flexibleWidth
        ])
    }

    private func configureTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isScrollEnabled = false
        tableView.rowHeight = 76
        tableView.backgroundColor = .clear
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "CountryCell")
        tableHeightConstraint = tableView.heightAnchor.constraint(equalToConstant: 420)
        tableHeightConstraint?.isActive = true
    }

    private func buildContent() {
        contentStack.addArrangedSubview(makePassportCard())
        contentStack.addArrangedSubview(makeSectionHeader(title: "Visited Countries"))
        contentStack.addArrangedSubview(tableView)
    }

    private func makePassportCard() -> UIView {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = .secondarySystemGroupedBackground
        card.layer.cornerRadius = 18
        card.layer.borderWidth = 1
        card.layer.borderColor = UIColor.separator.cgColor

        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 16
        card.addSubview(stack)

        let photoView = UIImageView(image: UIImage(named: profile.photoAssetName) ?? UIImage(systemName: "person.crop.circle.fill"))
        photoView.translatesAutoresizingMaskIntoConstraints = false
        photoView.contentMode = .scaleAspectFill
        photoView.clipsToBounds = true
        photoView.layer.cornerRadius = 58
        photoView.layer.borderWidth = 3
        photoView.layer.borderColor = UIColor.systemBlue.cgColor
        photoView.accessibilityLabel = "Passport photo"

        let titleLabel = UILabel()
        titleLabel.font = .preferredFont(forTextStyle: .title1)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.textAlignment = .center
        titleLabel.text = "iOS Passport"

        let detailsStack = UIStackView()
        detailsStack.axis = .vertical
        detailsStack.spacing = 10
        detailsStack.alignment = .fill

        detailsStack.addArrangedSubview(makeDetailRow(label: "Name", value: profile.name))
        detailsStack.addArrangedSubview(makeDetailRow(label: "Birthday", value: profile.birthday))
        detailsStack.addArrangedSubview(makeDetailRow(label: "Nationality", value: profile.nationality))

        stack.addArrangedSubview(photoView)
        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(detailsStack)

        let detailsWidth = detailsStack.widthAnchor.constraint(equalTo: stack.widthAnchor, multiplier: 0.86)
        detailsWidth.priority = .defaultHigh

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -24),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -24),
            photoView.widthAnchor.constraint(equalToConstant: 116),
            photoView.heightAnchor.constraint(equalTo: photoView.widthAnchor),
            detailsStack.widthAnchor.constraint(lessThanOrEqualToConstant: 440),
            detailsWidth
        ])

        return card
    }

    private func makeDetailRow(label: String, value: String) -> UIView {
        let row = UIStackView()
        row.axis = .horizontal
        row.alignment = .firstBaseline
        row.spacing = 12

        let labelView = UILabel()
        labelView.font = .preferredFont(forTextStyle: .headline)
        labelView.adjustsFontForContentSizeCategory = true
        labelView.text = label

        let valueView = UILabel()
        valueView.font = .preferredFont(forTextStyle: .body)
        valueView.adjustsFontForContentSizeCategory = true
        valueView.textAlignment = .right
        valueView.text = value
        valueView.numberOfLines = 0

        row.addArrangedSubview(labelView)
        row.addArrangedSubview(valueView)

        labelView.setContentCompressionResistancePriority(.required, for: .horizontal)
        valueView.setContentHuggingPriority(.defaultLow, for: .horizontal)
        return row
    }

    private func makeSectionHeader(title: String) -> UILabel {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.text = title
        label.accessibilityTraits.insert(.header)
        return label
    }

    private func showDetails(for country: TravelCountry) {
        let detailViewController = CountryDetailViewController(country: country)
        if let navigationController = navigationController {
            navigationController.pushViewController(detailViewController, animated: true)
        } else {
            let wrapped = UINavigationController(rootViewController: detailViewController)
            present(wrapped, animated: true)
        }
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        countries.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CountryCell", for: indexPath)
        let country = countries[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = "\(country.code)  \(country.name)"
        content.secondaryText = "Visited \(country.visitedDate) - Local time \(country.currentLocalTime())"
        content.textProperties.font = .preferredFont(forTextStyle: .headline)
        content.secondaryTextProperties.font = .preferredFont(forTextStyle: .subheadline)
        content.secondaryTextProperties.color = .secondaryLabel
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        cell.selectionStyle = .default
        cell.accessibilityLabel = "\(country.name), visited \(country.visitedDate), tap to open map"
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        showDetails(for: countries[indexPath.row])
    }
}
