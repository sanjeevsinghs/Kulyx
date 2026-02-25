//
//  HomeVCCollectionCell.swift
//  Kulyx
//
//  Created by bd01 on 02/02/26.
//

import UIKit

class HomeVCCollectionCell: UITableViewCell {

    @IBOutlet var pageControlHome: UIPageControl!
    @IBOutlet var collectionViewHome: UICollectionView!

    var timer: Timer?
    var currentIndex = 0
    let totalItems = 1

    override func awakeFromNib() {
        super.awakeFromNib()
        
        setupCollectionView()
        setupPageControl()
//        startAutoScroll()
    }

    func setupCollectionView() {
        if let layout = collectionViewHome.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
        }
        collectionViewHome.isPagingEnabled = true
        collectionViewHome.showsHorizontalScrollIndicator = false
    }

    func setupPageControl() {
        pageControlHome.numberOfPages = totalItems
        pageControlHome.currentPage = 0
    }

    func startAutoScroll() {
        timer = Timer.scheduledTimer(timeInterval: 5.0,
                                     target: self,
                                     selector: #selector(autoScroll),
                                     userInfo: nil,
                                     repeats: true)
    }

    @objc func autoScroll() {
        if currentIndex < totalItems - 1 {
            currentIndex += 1
        } else {
            currentIndex = 0
        }

        let indexPath = IndexPath(item: currentIndex, section: 0)
        collectionViewHome.scrollToItem(at: indexPath,
                                        at: .centeredHorizontally,
                                        animated: true)
        pageControlHome.currentPage = currentIndex
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        timer?.invalidate()
        timer = nil
    }
}
