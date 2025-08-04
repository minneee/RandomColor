//
//  ViewController.swift
//  RandomColor
//
//  Created by 김민희 on 8/4/25.
//

import UIKit

class ViewController: UIViewController {
    private let rootView: ColorView = ColorView()

    override func loadView() {
        view = rootView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.

        setupActions()
    }

    private func setupActions() {
        rootView.randomColorButton.addTarget(self, action: #selector (changeColor), for: .touchUpInside)
        rootView.resetButton.addTarget(self, action: #selector (resetColor), for: .touchUpInside)
    }

    @objc private func changeColor() {
        let color = generateRandomColor()
        rootView.backgroundColor = color
        updatelabel(color: color)
    }

    @objc private func resetColor() {
        rootView.backgroundColor = .white
        rootView.colorLabel.text = "R: 255, G: 255, B: 255"
        rootView.colorLabel.textColor = .black
    }

    func generateRandomColor() -> UIColor {
        return UIColor(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1),
            alpha: 1
        )
    }

    func updatelabel(color: UIColor) {
        guard let components = color.cgColor.components else { return }

        let red = Int(components[0] * 255)
        let green = Int(components[1] * 255)
        let blue = Int(components[2] * 255)

        rootView.colorLabel.text = "R: \(red), G: \(green), B: \(blue)"
        rootView.colorLabel.textColor = (red + green + blue) < 380 ? .white : .black
    }
}

