//
//  MyViewController.swift
//  MyApp
//
//  Created by Assistant on 2023-10-27.
//

import UIKit

class MyViewController: UIViewController {

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "My View"
    }
}