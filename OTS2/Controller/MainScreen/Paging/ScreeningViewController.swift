//
//  ScreeningViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningViewController: UIViewController {
    

   
    private var scrollView = UIScrollView()
    
    fileprivate var pageControl: UIPageControl = {
       let pageControl = UIPageControl()
        pageControl.numberOfPages = 5
        pageControl.backgroundColor = .systemBlue
        return pageControl
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        view.addSubview(pageControl)
        view.addSubview(scrollView)
        scrollView.backgroundColor = .orange
        pageControl.addTarget(self, action: #selector(handlePageControl(sender:)), for: .valueChanged)
        scrollView.delegate = self
    }
    
    @objc func handlePageControl(sender: UIPageControl) {
        let currentPage = sender.currentPage
        scrollView.setContentOffset(CGPoint(x: CGFloat(currentPage) * view.frame.size.width, y: 0), animated: true)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        pageControl.frame = CGRect(x: 20, y: view.frame.height - 200, width: view.frame.width - 40, height: 75)
        scrollView.frame = CGRect(x: 0, y: 0, width: view.frame.size.width, height: view.frame.size.height - 400)
        if scrollView.subviews.count == 2 {
            configuareScrollView()
        }
        
    }
    
    func configuareScrollView() {
        
        scrollView.contentSize = CGSize(width: view.frame.size.width * 5, height: scrollView.frame.height)
        scrollView.isPagingEnabled = true
        let colors: [UIColor] = [
            .systemBlue,
            .systemRed,
            .systemPink,
            .systemGreen,
            .systemGray
        ]
        for x in 0..<5 {
            let page = UIView(frame: .init(x: CGFloat(x) * view.frame.size.width, y: 0, width: view.frame.size.width, height: scrollView.frame.size.height))
            page.backgroundColor = colors[x]
            scrollView.addSubview(page)
        }
    }
    
}

extension ScreeningViewController: UIScrollViewDelegate {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        pageControl.currentPage = Int(floorf(Float(scrollView.contentOffset.x) / Float(scrollView.frame.size.width)))
    }
}
