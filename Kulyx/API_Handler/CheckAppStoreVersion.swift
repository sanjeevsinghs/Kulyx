//
//  CheckAppStoreVersion.swift
//  TGHC
//
//  Created by bd10 on 24/12/22.
//

import Foundation
import Alamofire

class VersionCheck {
    
    public static let shared = VersionCheck()
    
    enum VersionError: Error {
        case invalidResponse, invalidBundleInfo
    }

    @discardableResult
    func isUpdateAvailable(completion: @escaping (Bool?, Error?) -> Void) throws -> URLSessionDataTask {
        guard let info = Bundle.main.infoDictionary,
              let currentVersion = info["CFBundleShortVersionString"] as? String,
              let identifier = info["CFBundleIdentifier"] as? String,
              let url = URL(string: "http://itunes.apple.com/lookup?bundleId=\(identifier)") else {
            throw VersionError.invalidBundleInfo
        }
        
        let request = URLRequest(url: url, cachePolicy: URLRequest.CachePolicy.reloadIgnoringLocalCacheData)
        
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            do {
                if let error = error { throw error }
                
                guard let data = data else { throw VersionError.invalidResponse }
                
                let json = try JSONSerialization.jsonObject(with: data, options: [.allowFragments]) as? [String: Any]
                
                guard let result = (json?["results"] as? [Any])?.first as? [String: Any], let lastVersion = result["version"] as? String else {
                    throw VersionError.invalidResponse
                }
                completion(lastVersion > currentVersion, nil)
            } catch {
                completion(nil, error)
            }
        }
        
        task.resume()
        return task
    }
    
}
