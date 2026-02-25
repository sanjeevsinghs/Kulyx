//
//  TrendingProduct.swift
//  Kulyx
//
//  Created by bd01 on 17/02/26.
//

import Foundation
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? JSONDecoder().decode(Welcome.self, from: jsonData)


// MARK: - Welcome
struct TrendingProductRequest: Codable {
    let success: Bool
    let data: TrendingProduct
    let message: String
    let statusCode: Int
    
    
    
    static func trendingProductCall (_ completion : ((Result<TrendingProductRequest>)->Void)?) {
       
        APICall.GetAPI(apiType: .GET, endPoint: .trendingProduct, strID: "", forceDecoding: true, decodableObj: TrendingProductRequest.self, complection: {
            (res) in
            switch res {
            case .Success(let res, _):
                DispatchQueue.main.async {
                completion?(.Success(res!))
                    
                }
            case .CustomError(let str):
                DispatchQueue.main.async {
                completion?(.CustomError(str))
                }
            }
        })
    }
    
}

// MARK: - DataClass
struct TrendingProduct: Codable {
    let products: [Product]
    let pagination: Pagination
}

//// MARK: - Pagination
//struct Pagination: Codable {
//    let page, limit, total, totalPages: Int
//    let hasNext, hasPrev: Bool
//}
//struct Pagination: Codable {
//    let page, limit, total, totalPages: Int
//    let hasNext, hasPrev: Bool
//}

// MARK: - Product
struct Product: Codable {
    let id, name, slug: String
    let averageRating: Int
    let ratingSummary: RatingSummary?
    let reviewCount: Int
    let status: String?
    let defaultVariantID: String?
    let totalVariantCount: Int
    let category: Category1
    let sellerID: String?
    let sellerName: String?
    var isWished: Bool
    let totalStockCount: Int?
    let outOfStockVariantCount, lowStockVariantCount, unitSoldCount: Int
    let defaultVariant: DefaultVariant?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, slug, averageRating, ratingSummary, reviewCount, status
        case defaultVariantID = "defaultVariantId"
        case totalVariantCount, category
        case sellerID = "sellerId"
        case sellerName, isWished, totalStockCount, outOfStockVariantCount, lowStockVariantCount, unitSoldCount, defaultVariant
    }
}

// MARK: - Category
struct Category1: Codable {
    let id: String
    let name: String
    let slug: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, slug
    }
}


// MARK: - DefaultVariant
struct DefaultVariant: Codable {
    let id, variantName: String
    let price: Double
    let mrp, stock, soldCount: Int
    let brandID: String
    let brand: Brand
    let primaryImage: PrimaryImage
    let isOnSale: Bool
    let saleStartDate, saleEndDate: String?
    let saleDetails: SaleDetails?
    let saleDiscountPercentage: Int?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case variantName, price, mrp, stock, soldCount
        case brandID = "brandId"
        case brand, primaryImage, isOnSale, saleStartDate, saleEndDate, saleDetails, saleDiscountPercentage
    }
}

// MARK: - Brand
struct Brand: Codable {
    let id, brandName, brandSlug: String
    let isTrending, isPopular: Bool

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case brandName, brandSlug, isTrending, isPopular
    }
}

// MARK: - PrimaryImage
struct PrimaryImage: Codable {
    let url: String
    let originalName, alt: String
    let isPrimary: Bool
    let order: Int
}

// MARK: - SaleDetails
struct SaleDetails: Codable {
    let isOnSale: Bool
    let startsAt, endsAt: String?
    let discountPercentage, originalPrice: Int
}

// MARK: - RatingSummary
struct RatingSummary: Codable {
    let totalReviews, averageRating: Int
    let breakdown: Breakdown
}

// MARK: - Breakdown
struct Breakdown: Codable {
    let oneStar, twoStar, threeStar, fourStar: Int
    let fiveStar: Int
}

