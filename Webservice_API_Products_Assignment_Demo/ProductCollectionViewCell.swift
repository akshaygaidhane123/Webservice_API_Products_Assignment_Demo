//
//  ProductCollectionViewCell.swift
//  Webservice_API_Products_Assignment_Demo
//
//  Created by Akshay Gaidhane on 09/10/25.
//

import UIKit

class ProductCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var productImageView: UIImageView!
       @IBOutlet weak var idLabel: UILabel!
       @IBOutlet weak var titleLabel: UILabel!
       @IBOutlet weak var priceLabel: UILabel!
       @IBOutlet weak var descriptionLabel: UILabel!
       @IBOutlet weak var categoryLabel: UILabel!
       @IBOutlet weak var brandLabel: UILabel!

       override func awakeFromNib() {
           super.awakeFromNib()
       }
   }
