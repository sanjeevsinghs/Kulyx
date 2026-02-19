//////
//////  WishListAdd.swift
//////  Kulyx
//////
//////  Created by bd01 on 18/02/26.
//////
////
////import Foundation

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? JSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

// MARK: - Welcome
struct WishListRequest: Codable {
    let success: Bool
    let message: String
    let data: WishListAdd
    
    
    static func wishListAddCall(param :[String: Any],_ completion : ((Result<WishListRequest>)->Void)?) {
       
        APICall.PostAPI(apiType: .POST, endPoint: .addInWishList, strID: "", jsonString: param, forceDecoding: true, decodableObj: WishListRequest.self, complection: {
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
struct WishListAdd: Codable {
    let id: String
    let isDeleted, isActive: Bool
    let userID: ErID
    let productID: ProductID
    let createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case isDeleted, isActive
        case userID = "userId"
        case productID = "productId"
        case createdAt, updatedAt
        case v = "__v"
    }
}

// MARK: - ProductID
struct ProductID: Codable {
    let id, createdBy, updatedBy: String
    let isDeleted, isActive: Bool
    let name, slug, description: String
    let productDetail: [String]
    let categoryID: CategoryID
    let subCategoryID: String
    let tags: String?
    let status: String
    let averageRating, reviewCount: Int
    let ratingSummary: RatingSummary1
    let soldCount, viewCount: Int
    let sellerID: ErID
    let isTaxable, isShippable, isVisible: Bool
    let publishedAt: String
    let variantIDS: [String]
    let createdAt, updatedAt: String
    let v: Int
    let barcode: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case createdBy, updatedBy, isDeleted, isActive, name, slug, description, productDetail
        case categoryID = "categoryId"
        case subCategoryID = "subCategoryId"
        case tags, status, averageRating, reviewCount, ratingSummary, soldCount, viewCount
        case sellerID = "sellerId"
        case isTaxable, isShippable, isVisible, publishedAt
        case variantIDS = "variantIds"
        case createdAt, updatedAt
        case v = "__v"
        case barcode
    }
}

// MARK: - CategoryID
struct CategoryID: Codable {
    let id, createdBy: String
    let isDeleted, isActive: Bool
    let name, slug, description: String
    let image: Image
    let sortOrder: Int
    let isFeatured: Bool
    let createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case createdBy, isDeleted, isActive, name, slug, description, image, sortOrder, isFeatured, createdAt, updatedAt
        case v = "__v"
    }
}


// MARK: - RatingSummary
struct RatingSummary1: Codable {
    let totalReviews, averageRating: Int
    let breakdown: Breakdown
    let id: String

    enum CodingKeys: String, CodingKey {
        case totalReviews, averageRating, breakdown
        case id = "_id"
    }
}




// MARK: - ErID
struct ErID: Codable {
    let id, email, username, firstName: String
    let lastName: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case email, username, firstName, lastName
    }
}
