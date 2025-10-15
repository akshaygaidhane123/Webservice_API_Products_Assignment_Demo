//
//  ProductDetailViewController.swift
//  Webservice_API_Products_Assignment_Demo
//
//  Created by Akshay Gaidhane on 09/10/25.
//
import UIKit
import SDWebImage

class ProductDetailViewController: UIViewController {

    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var idLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var brandLabel: UILabel!

    var product: Product?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI(){
        guard let product = product else { return }
        idLabel.text = "\(product.id)"
        titleLabel.text = product.title
        priceLabel.text = "$\(product.price)"
        descriptionLabel.text = product.description
        categoryLabel.text = product.category
        brandLabel.text = product.brand
        if let url = URL(string: product.thumbnail) {
            productImageView.sd_setImage(with: url, placeholderImage: UIImage(named: "test_image_2"))
        }
    }
}
