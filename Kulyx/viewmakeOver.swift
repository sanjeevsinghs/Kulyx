//
//  viewmakeOver.swift
//  SwiftConceptDemo
//
//  Created by BdAppManiac on 21/02/19.
//  Copyright © 2019 BdAppManiac. All rights reserved.
//

import UIKit

@IBDesignable
extension UIView {
    
    @IBInspectable
    public var circleCornor: Bool {
        get {
            return min(frame.size.width, frame.size.height)/2 == cornorRadious
        }
        set {
            cornorRadious = newValue ? min(frame.size.width, frame.size.height)/2 : cornorRadious
        }
    }
    
    @IBInspectable
    public var cornorRadious: CGFloat {
        get {
            return layer.cornerRadius
        }
        set {
            layer.cornerRadius = circleCornor ? min(frame.size.width, frame.size.height)/2 : newValue
        }
    }
    
    
    @IBInspectable
    //boarder Color Of layer
    public var borderColor: UIColor? {
        get {
            guard let color = layer.borderColor else {
                return nil
            }
            return UIColor(cgColor: color)
        }
        set {
            guard let color = newValue else {
                layer.borderColor = nil
                return
            }
            layer.borderColor = color.cgColor
        }
    }
    
    @IBInspectable
    public var borderWidth: CGFloat {
        get {
            return layer.borderWidth
        }
        set {
            layer.borderWidth = newValue
        }
    }
    
    @IBInspectable
    public var shadowColor: UIColor? {
        get {
            guard let color = layer.shadowColor else {
                return nil
            }
            return UIColor(cgColor: color)
        }
        set {
            guard let color = newValue else {
                layer.shadowColor = nil
                return
            }
            layer.shadowColor = color.cgColor
        }
    }
    
    @IBInspectable
    public var shadowOffset: CGSize {
        get {
            return layer.shadowOffset
        }
        set {
            layer.shadowOffset = newValue
        }
    }
    
    @IBInspectable
    public var shadowORadious: CGFloat {
        get {
            return layer.shadowRadius
        }
        set {
            layer.shadowRadius = newValue
        }
    }
    
    @IBInspectable
    public var shadowOpacity: Float {
        get {
            return layer.shadowOpacity
        }
        set {
            return layer.shadowOpacity = newValue
        }
    }
    
    @IBInspectable
    /// Shadow path of view; also inspectable from Storyboard.
    public var shadowPath: CGPath? {
        get {
            return layer.shadowPath
        }
        set {
            layer.shadowPath = newValue
        }
    }
    
    @IBInspectable
    /// Should shadow rasterize of view; also inspectable from Storyboard.
    /// cache the rendered shadow so that it doesn't need to be redrawn
    public var shadowShouldRasterize: Bool {
        get {
            return layer.shouldRasterize
        }
        set {
            layer.shouldRasterize = newValue
        }
    }
    
    @IBInspectable
    /// Should shadow rasterize of view; also inspectable from Storyboard.
    /// cache the rendered shadow so that it doesn't need to be redrawn
    public var shadowRasterizationScale: CGFloat {
        get {
            return layer.rasterizationScale
        }
        set {
            layer.rasterizationScale = newValue
        }
    }
    
    @IBInspectable
    public var maskTobound: Bool {
        get {
            return layer.masksToBounds
        }
        set {
            layer.masksToBounds = newValue
        }
    }
}


@IBDesignable
extension UILabel {

    @IBInspectable
    public var lineHeight: CGFloat {
        get {
            return 0   // Not readable directly
        }
        set {
            guard let labelText = text else { return }
            
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.minimumLineHeight = newValue
            paragraphStyle.maximumLineHeight = newValue
            paragraphStyle.alignment = textAlignment

            let attributedString = NSAttributedString(
                string: labelText,
                attributes: [
                    .paragraphStyle: paragraphStyle,
                    .font: font as Any
                ]
            )

            attributedText = attributedString
        }
    }
}
extension UIViewController {

    func showToast(message: String, duration: Double = 2.0) {

        guard let window = UIApplication.shared.windows.first else { return }

        let toastLabel = UILabel()
        toastLabel.translatesAutoresizingMaskIntoConstraints = false
        toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.85)
        toastLabel.textColor = .white
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 14)
        toastLabel.text = message
        toastLabel.alpha = 0
        toastLabel.numberOfLines = 0
        toastLabel.layer.cornerRadius = 14
        toastLabel.clipsToBounds = true

        window.addSubview(toastLabel)

        NSLayoutConstraint.activate([
            toastLabel.centerXAnchor.constraint(equalTo: window.centerXAnchor),
            toastLabel.bottomAnchor.constraint(equalTo: window.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            toastLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300)
        ])

        window.layoutIfNeeded()

        UIView.animate(withDuration: 0.3) {
            toastLabel.alpha = 1
        }

        UIView.animate(withDuration: 0.3, delay: duration, options: .curveEaseOut) {
            toastLabel.alpha = 0
        } completion: { _ in
            toastLabel.removeFromSuperview()
        }
    }
}
