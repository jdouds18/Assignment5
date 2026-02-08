//
//  AdventureViewController.swift
//  MyAdventure
//
//  Created by Jeremy Douds on 2/6/26.
//

import UIKit

final class AdventureViewController: UIViewController {

    private let store = AdventureStore()
    private var currentNodeID: String = "start"
    
    private let backgroundImageView = UIImageView()
    private let overlayView = UIView()

    private let titleLabel = UILabel()
    private let storyLabel = UILabel()
    private let buttonStack = UIStackView()
    private let restartButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        render()
    }

    private func setupUI() {
        
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true

        overlayView.translatesAutoresizingMaskIntoConstraints = false
        overlayView.backgroundColor = UIColor.black.withAlphaComponent(0.25)

        view.addSubview(backgroundImageView)
        view.addSubview(overlayView)

    NSLayoutConstraint.activate([
        backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
        backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

        overlayView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        overlayView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        overlayView.topAnchor.constraint(equalTo: view.topAnchor),
        overlayView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
                ])
        
        titleLabel.font = .preferredFont(forTextStyle: .largeTitle)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.textColor = .label


        storyLabel.font = .preferredFont(forTextStyle: .body)
        storyLabel.adjustsFontForContentSizeCategory = true
        storyLabel.numberOfLines = 0
        storyLabel.textAlignment = .left
        storyLabel.textColor = .label


        buttonStack.axis = .vertical
        buttonStack.spacing = 12
        buttonStack.distribution = .fillEqually

        restartButton.setTitle("Restart Adventure", for: .normal)
        restartButton.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        restartButton.addTarget(self, action: #selector(restartTapped), for: .touchUpInside)
        restartButton.isHidden = true

        let mainStack = UIStackView(arrangedSubviews: [titleLabel, storyLabel, buttonStack, restartButton])
        mainStack.axis = .vertical
        mainStack.spacing = 16
        mainStack.alignment = .fill
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(mainStack)

        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            mainStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            mainStack.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])

        if traitCollection.userInterfaceIdiom == .pad {
            mainStack.widthAnchor.constraint(lessThanOrEqualToConstant: 600).isActive = true
            mainStack.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        }
    }

    private func render() {
        let node = store.node(withID: currentNodeID)
        // NEW: update scenery
        if let name = node.imageName, let img = UIImage(named: name) {
            backgroundImageView.image = img
        } else {
            backgroundImageView.image = nil
        }

        overlayView.backgroundColor = node.themeColor.withAlphaComponent(0.25)
        
        titleLabel.text = node.title
        storyLabel.text = node.story

        // clear old choice buttons
        buttonStack.arrangedSubviews.forEach {
            buttonStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        restartButton.isHidden = !node.isEnding

        for (index, choice) in node.choices.enumerated() {
            let btn = UIButton(type: .system)
            btn.setTitle(choice.title, for: .normal)
            btn.setTitleColor(.label, for: .normal)
            btn.titleLabel?.font = .preferredFont(forTextStyle: .headline)
            btn.titleLabel?.numberOfLines = 0
            btn.contentEdgeInsets = UIEdgeInsets(top: 14, left: 12, bottom: 14, right: 12)
            btn.layer.cornerRadius = 12
            btn.layer.borderWidth = 1
            btn.layer.borderColor = UIColor.systemGray4.cgColor
            btn.tag = index
            btn.addTarget(self, action: #selector(choiceTapped(_:)), for: .touchUpInside)
            buttonStack.addArrangedSubview(btn)
        }
    }

    @objc private func choiceTapped(_ sender: UIButton) {
        let node = store.node(withID: currentNodeID)
        guard sender.tag >= 0, sender.tag < node.choices.count else { return }
        currentNodeID = node.choices[sender.tag].nextID
        render()
    }

    @objc private func restartTapped() {
        currentNodeID = "start"
        render()
    }
}
