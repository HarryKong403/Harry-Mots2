//
//  ScreenTableViewCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/24/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreenTableViewCell: UITableViewCell {

    @IBOutlet var student_name_label: UILabel!
    @IBOutlet var date_of_birth_Label: UILabel!
    @IBOutlet var screening_date_Label: UILabel!
    @IBOutlet var student_age_label: UILabel!
    
    @IBOutlet var time_limit_imageView: UIImageView!
    @IBOutlet var age_range_imageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
