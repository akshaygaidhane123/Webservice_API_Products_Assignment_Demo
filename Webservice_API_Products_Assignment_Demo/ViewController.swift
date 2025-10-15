//
//  ViewController.swift
//  Webservice_API_Products_Assignment_Demo
//
//  Created by Akshay Gaidhane on 09/10/25.
//

import UIKit
import SDWebImage

class ViewController: UIViewController {

    @IBOutlet weak var productCollectionView: UICollectionView!

    var products : [Product] = []
    var reuseIdentifierForProductCollectionViewCell : String = "ProductCollectionViewCell"

    override func viewDidLoad() {
        super.viewDidLoad()
        initializeViews()
        registerCellWithCollectionView()
        setupLayout()
        fetchProducts()
    }

    func initializeViews(){
        productCollectionView.dataSource = self
        productCollectionView.delegate = self
    }

    func registerCellWithCollectionView(){
        let nib = UINib(nibName: "ProductCollectionViewCell", bundle: nil)
        productCollectionView.register(nib, forCellWithReuseIdentifier: reuseIdentifierForProductCollectionViewCell)
    }

    func fetchProducts(){
        guard let url = URL(string: Constants.urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }

            if let apiResponse = try? JSONSerialization.jsonObject(with: data) as? [String:Any],
               let productsArray = apiResponse["products"] as? [[String:Any]] {

                var fetchedProducts: [Product] = []

                for dict in productsArray {
                    let id = dict["id"] as! Int
                    let title = dict["title"] as! String
                    let description = dict["description"] as! String
                    let category = dict["category"] as! String
                    let price = dict["price"] as! Double
                    let brand = dict["brand"] as? String ?? ""
                    let thumbnail = dict["thumbnail"] as? String ?? ""
                    let images = dict["images"] as? [String] ?? []
                    let rating = dict["rating"] as? Double ?? 0.0

                    let product = Product(id: id, title: title, price: price, description: description, category: category, brand: brand, thumbnail: thumbnail, images: images, rating: rating)
                    fetchedProducts.append(product)
                }

                DispatchQueue.main.async {
                    self.products = fetchedProducts
                    self.productCollectionView.reloadData()
                }
            }
        }.resume()
    }
    
    func setupLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 12
        productCollectionView.collectionViewLayout = layout
    }
}

extension ViewController : UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: reuseIdentifierForProductCollectionViewCell, for: indexPath) as! ProductCollectionViewCell
        let product = products[indexPath.row]

        cell.idLabel.text = "\(product.id)"
        cell.titleLabel.text = product.title
        cell.priceLabel.text = "$\(product.price)"
        cell.descriptionLabel.text = product.description
        cell.categoryLabel.text = product.category
        cell.brandLabel.text = product.brand
        if let url = URL(string: product.thumbnail) {
            cell.productImageView.sd_setImage(with: url, placeholderImage: UIImage(named: "test_image_2"))
        }

        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let detailVC = storyboard?.instantiateViewController(withIdentifier: "ProductDetailViewController") as! ProductDetailViewController
        detailVC.product = products[indexPath.row]
        navigationController?.pushViewController(detailVC, animated: true)
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let itemsPerRow: CGFloat = 2
        let padding: CGFloat = 8 * (itemsPerRow + 1)
        let availableWidth = collectionView.frame.width - padding
        let width = floor(availableWidth / itemsPerRow)
        return CGSize(width: width, height: 320)
    }

  
}

