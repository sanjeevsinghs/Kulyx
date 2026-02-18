//
//  ProductCategories.swift
//  Kulyx
//
//  Created by bd01 on 16/02/26.
//

import Foundation
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? JSONDecoder().decode(Welcome.self, from: jsonData)



// MARK: - Welcome
struct CategoryRequest: Codable {
    let success: Bool
    let data: ProductCategories
    let message, timestamp: String
    
    static func categoriCall(_ completion : ((Result<CategoryRequest>)->Void)?) {
       
        APICall.GetAPI(apiType: .GET, endPoint: .categori, strID: "", forceDecoding: true, decodableObj: CategoryRequest.self, complection: {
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
struct ProductCategories: Codable {
    let categories: [Category]
    let pagination: Pagination
}

// MARK: - Category
struct Category: Codable {
    let id, name, slug, description: String
    let image: Image
    let isActive: Bool
    let sortOrder: Int
    let isFeatured: Bool
    let createdBy: CreatedBy
    let createdAt, updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, slug, description, image, isActive, sortOrder, isFeatured, createdBy, createdAt, updatedAt
    }
}

// MARK: - CreatedBy
struct CreatedBy: Codable {
    let id, username, firstName, lastName: String
    let email: String
    let profileImage, coverImage: JSONNull?
    let roles: [String]
    let bio: JSONNull?
    let followersCount, followingCount: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case username, firstName, lastName, email, profileImage, coverImage, roles, bio, followersCount, followingCount
    }
}

// MARK: - Image
struct Image: Codable {
    let url: String
    let filename, originalName: String
    let size: Int
    let mimetype, uploadedAt: String
}

// MARK: - Pagination
struct Pagination: Codable {
    let page, limit, total, totalPages: Int
    let hasNext, hasPrev: Bool
}

// MARK: - Encode/decode helpers

class JSONNull: Codable, Hashable {

    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
            return true
    }

    public var hashValue: Int {
            return 0
    }

    public init() {}

    public required init(from decoder: Decoder) throws {
            let container = try decoder.singleValueContainer()
            if !container.decodeNil() {
                    throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
            }
    }

    public func encode(to encoder: Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encodeNil()
    }
}
