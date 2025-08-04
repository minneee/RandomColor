//
//  ColorView.swift
//  RandomColor
//
//  Created by 김민희 on 8/4/25.
//


import UIKit

final class ColorView: UIView {
    var colorLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "R: 255, G: 255, B: 255"
        return label
    }()

    var randomColorButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Change Color", for: .normal)
        button.backgroundColor = .blue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.white.cgColor
        button.contentEdgeInsets = .init(top: 5, left: 10, bottom: 5, right: 10)
        return button
    }()

    var resetButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Reset", for: .normal)
        button.backgroundColor = .green
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.white.cgColor
        button.contentEdgeInsets = .init(top: 5, left: 10, bottom: 5, right: 10)
        return button
    }()

    lazy var buttonStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [randomColorButton, resetButton])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 10
        stack.distribution = .fillEqually
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension ColorView {
    private func setupViews() {
        addSubview(colorLabel)
        addSubview(buttonStackView)

        setupConstraints()
    }

    private func setupConstraints() {
        colorLabel.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        colorLabel.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true

        buttonStackView.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        buttonStackView.topAnchor.constraint(equalTo: colorLabel.bottomAnchor, constant: 30).isActive = true

    }
}
