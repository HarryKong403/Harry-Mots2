//
//  WalkThroughVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/3/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

struct Page {
    var title_image: String
    var title: String
    var sub_title: String
}

let PAGE1 = [
    Page(title_image: "tutorial_1", title: "Thank you for downloading this App.", sub_title: "Please swipe to continue the tutorial slide show."),
    Page(title_image: "tutorial(settingIcon)", title: "There are three buttons on the title page. The left one is the Settings button.", sub_title: "The Setting view will be shown."),
    Page(title_image: "tutorial(getinfo)", title: "To get information about out App, please press the right button.", sub_title: "The Info view will be shown."),
    Page(title_image: "tutorial(startSLPS)", title: "Press the middle button to start screening in the App.", sub_title: "It is the main function of this application.")
]

let PAGE2 = [
    Page(title_image: "recent_screening_data", title: "First, you will see is the Recent Screeening Data View.", sub_title: "These are the screening data that you have created."),
    Page(title_image: "student_profile_summary", title: "Here is a summary of a student's profile.", sub_title: "Here is the highlighted area shows the summary of a student profile."),
    Page(title_image: "tutorial(timelimit)", title: "The highlighted area is an icon that shows the time limit.", sub_title: "We'll explain later what is meant by the time limit."),
    Page(title_image: "tutorial(age)", title: "The highlighted area is an icon that shows the child's age range.", sub_title: "We'll explain later what is meant by the age range.")
]

let PAGE3 = [
    Page(title_image: "tutorial(new)", title: "To enter a new screening profile, tap the New button.", sub_title: ""),
    Page(title_image: "tutorial(selectage)", title: "This screen enables the clinician to quickly select Age Range, and later put in the exact birthday.", sub_title: "Selecting the 2-3 years button, will filter out questions that are typically above the age range."),
    Page(title_image: "tutorial(selecttimelimit)", title: "You can choose time limits for screening from 10 minutes up to Unlimited.", sub_title: "If you choose Unlimited, all the questions will be shown for that age range. By selecting a time limit, the App will let you choose categories of questions that would be within the selected time frame."),
    Page(title_image: "tutorial(selectcategory)", title: "You can enable and disable categories of questions that you want to use.", sub_title: "7/9 means that 6 out of 9 questions will be selected. If you desire criterion based screening then for consistency always select Unlimited. If you have selected Unlimited time frame, the Select Screening Categories page will not appear."),
    Page(title_image: "recent_screening_data", title: "On the Recent Screening Data page the two icons in every row would be the Time Limit and the Age Range that you've selected.", sub_title: "")
]

let PAGE4 = [
    Page(title_image: "tutorial(scoring)", title: "In the Screening Mode, there are some buttons in the lower part.", sub_title: "For scoring, press +1 on the right to score correct, or press 0 for incorrect."),
    Page(title_image: "tutorial(recording)", title: "The highlighted button is the recording button", sub_title: "that records yours and the child's voices. After recording a play button will appear and the recording would be added to the following three locations: 1. List of Audio files, 2. Result page by each item, and 3. attached to the email."),
    Page(title_image: "tutorial(note)", title: "The Picture Only Mode", sub_title: "In the several kinds of questions, there is a balloon that can be pressed, which would remove all surrounding text and icons, called picture-only mode."),
    Page(title_image: "tutorial(goback)", title: "The Go Back Button", sub_title: "In the picture-only mode, use the \"Go back\" button to return to normal mode."),
    Page(title_image: "tutorial(goback)", title: "The Body Parts Questions", sub_title: "The child or the Clinician can touch an appropriate point on the shown body. Then the App would judge correct and suggest or incorrect answer automatically, for your convenience, and move to the next question.")
]

let PAGE5 = [
    Page(title_image: "tutorial(result_report)", title: "In the Result Screen,", sub_title: "It is possible to export the screening report as an email."),
    Page(title_image: "tutorial(gmail)", title: "For security reasons, Google only allows images which are coming from trusted source.", sub_title: "This highlighted button is for Gmail-type email client only.")
]

let PAGE6 = [
    Page(title_image: "tutorial(screeningMain)", title: "This is the Screening Main Screen.", sub_title: "When you begin a new screening you will be shown the Profile Page."),
    Page(title_image: "tutorial(profile)", title: "There are five buttons on the lower part of the page.", sub_title: "The first button is the Profile button which shows the Profile Page."),
    Page(title_image: "tutorial(overview)", title: "The second button shows the Overview Page.", sub_title: "The Overview Page enables you to jump to any category"),
    Page(title_image: "tutorial(screening)", title: "If you go to other parts of the Screening App, the third button takes you back to where you left off within the Screening.", sub_title: ""),
    Page(title_image: "tutorial(audio)", title: "The fourth button shows the Audio page that lists all recorded audio files.", sub_title: ""),
    Page(title_image: "tutorial(result)", title:  "The fifth button shows the Result screen."
         , sub_title: "You can move to the Result screen any time you want.")
]

var PAGES: [Page]?

class WalkThroughViewController: UIViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    var pageController: UIPageViewController!
    
    
    fileprivate var pageControl: UIPageControl = {
        let pageControl = UIPageControl()
        pageControl.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
        return pageControl
    }()
    
    fileprivate let next_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Next", for: .normal)
        button.setTitleColor(UIColor.white, for: .normal)
        button.backgroundColor = #colorLiteral(red: 0.8773585558, green: 0.4243094921, blue: 0.350076437, alpha: 1)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        return button
    }()
    
    fileprivate let skip_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Skip", for: .normal)
        button.setTitleColor(UIColor.darkGray, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        button.backgroundColor = #colorLiteral(red: 0.9486508965, green: 0.9500082135, blue: 0.963294208, alpha: 1)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        return button
    }()
    
    var currentIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
        configurePageControl()
        
        self.pageController = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
       
        self.addChild(self.pageController)
        pageController.view.translatesAutoresizingMaskIntoConstraints = false

        self.pageController.setViewControllers([self.viewControllerAtIndex(at: 0)], direction: .forward, animated: true, completion: nil)
        
        pageController.delegate = self
        pageController.dataSource = self
        
        
        view.addSubview(pageController.view)
        view.addSubview(next_Button)
        view.addSubview(skip_Button)
        
        NSLayoutConstraint.activate([
            pageController.view.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            pageController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            pageController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
            pageController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),
            next_Button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40),
            next_Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
            skip_Button.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            skip_Button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40)
        ])
        
        self.pageController.didMove(toParent: self)
        next_Button.addTarget(self, action: #selector(handleNextButton), for: .touchUpInside)
        skip_Button.addTarget(self, action: #selector(handleSkipButton), for: .touchUpInside)
    }
    
    func configurePageControl() {
        pageControl = UIPageControl(frame: CGRect(x: 0,y: UIScreen.main.bounds.maxY - 80,width: UIScreen.main.bounds.width,height: 50))
        self.pageControl.numberOfPages = PAGES!.count
        self.pageControl.currentPage = 0
        self.pageControl.alpha = 0.5
        self.pageControl.tintColor = UIColor.black
        self.pageControl.pageIndicatorTintColor = UIColor.white
        self.pageControl.currentPageIndicatorTintColor = UIColor.black
        self.view.addSubview(pageControl)
    }
    
    @objc func handleSkipButton() {
       /* currentIndex -= 1
        guard currentIndex > 0 else { return }
        let nextVC = viewControllerAtIndex(at: currentIndex)
        self.pageController.setViewControllers([nextVC], direction: .reverse, animated: true, completion: nil)
        pageControl.currentPage = currentIndex */
        
        dismiss(animated: true, completion: nil)
    }
    
    @objc func handleNextButton() {
        
        guard let numberOfPages = PAGES?.count else { return }
        
        switch self.currentIndex {
        case 0..<numberOfPages - 1:
            self.forwardPage()
        case numberOfPages - 1:
            UserDefaults.standard.set(true, forKey: "hasViewedWalkthrough")
            dismiss(animated: true, completion: nil)
        default:
            break
        }
        
        self.pageControl.currentPage = self.currentIndex
    }
  
    
    func viewControllerAtIndex(at index: Int) -> ContentViewController {
        
        guard let pageCount = PAGES?.count else { return ContentViewController()}
        
        if (pageCount == 0) || (index >= pageCount) {
            return ContentViewController()
        }
        
        let contentVC = ContentViewController()
        contentVC.pageIndex = index
        return contentVC
    }
    
    
    func forwardPage() {
        currentIndex += 1
        let nextVC = viewControllerAtIndex(at: currentIndex)
        self.pageController.setViewControllers([nextVC], direction: .forward, animated: true, completion: nil)
        self.pageControl.currentPage = currentIndex
    }
    
}

extension WalkThroughViewController {
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        let vc = viewController as! ContentViewController
        var index = (vc.pageIndex ?? 0) as Int
        if (index == 0) || (index == NSNotFound) {
            return nil
        }
        index -= 1
        return self.viewControllerAtIndex(at: index)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        let vc = viewController as! ContentViewController
        var index = (vc.pageIndex ?? 0) as Int
        if (index == NSNotFound) {
            return nil
        }
        index += 1
        if (index == PAGES?.count) {
            return nil
        }
        return self.viewControllerAtIndex(at: index)
    }
    
    
}


class ContentViewController: UIViewController {
    
    var pageIndex: Int?
    
    fileprivate let pageImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 600).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 600).isActive = true
        return imageView
    }()
    
    fileprivate let titleLabel: UILabel = {
       let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.textColor = UIColor.white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let subTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.numberOfLines = 0
        label.textColor = UIColor.white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
       
        guard let pageScrollingIndex = self.pageIndex else { return }
        guard let title = PAGES?[pageScrollingIndex].title else { return }
        guard let subTitle = PAGES?[pageScrollingIndex].sub_title else { return }
        guard let imageName = PAGES?[pageScrollingIndex].title_image else { return }
        titleLabel.text = title
        subTitleLabel.text = subTitle
        pageImageView.image = UIImage(named: imageName)
        
        let verticalStack = UIStackView(arrangedSubviews: [
            titleLabel,
            subTitleLabel
        ])
        verticalStack.axis = .vertical
        verticalStack.spacing = 0
        verticalStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pageImageView)
        view.addSubview(verticalStack)
        
        NSLayoutConstraint.activate([
            pageImageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            pageImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            verticalStack.topAnchor.constraint(equalTo: pageImageView.bottomAnchor, constant: 0),
            verticalStack.heightAnchor.constraint(equalToConstant: 130),
            verticalStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12),
            verticalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            verticalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50)
        ])
    }
}

