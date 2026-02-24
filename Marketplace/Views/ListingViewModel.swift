//
//  ListingViewModel.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//
import SwiftUI
import Combine

struct ListItem: Decodable {
    var ListingId: Int
    var Title: String
    var PictureHref: String
    var Region: String
    var PriceDisplay: String
    var BuyNowPrice: Float
    var IsClassified: Bool
    
    enum CodingKeys: String, CodingKey {
        case ListingId, Title, PictureHref, Region, PriceDisplay, BuyNowPrice, IsClassified
    }
    
    // NOTE: When decoding ListItems, it was discovered that some list items might not have had their corresponding fields returned by the server. Therefore, a custom decoder was created to provide default values ​​for all fields, avoiding unpacking during use.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        ListingId = try container.decode(Int.self, forKey: .ListingId)
        Title = (try? container.decode(String.self, forKey: .Title)) ?? ""
        PictureHref = (try? container.decode(String.self, forKey: .PictureHref)) ?? ""
        Region = (try? container.decode(String.self, forKey: .Region)) ?? ""
        PriceDisplay = (try? container.decode(String.self, forKey: .PriceDisplay)) ?? ""
        BuyNowPrice = (try? container.decode(Float.self, forKey: .BuyNowPrice)) ?? 0.0
        IsClassified = (try? container.decode(Bool.self, forKey: .IsClassified)) ?? false
    }
}

struct LatestListings: Decodable {
    var TotalCount: Int
    var Page: Int
    var List: [ListItem]
}

class ListingViewModel: ObservableObject {
    @Published var items: [ListItem] = []
    
    func loadItems() {
        // if not pass photo_size param, `PictureHref` will be a very small picture, bad user experience
        NetworkManager.shared.get(path: NetworkEndpoints.latestListings,
                                  queryItems: [URLQueryItem(name: "photo_size", value: "Large")]) { (result: Result<LatestListings, Error>) in
            switch result {
            case .success(let response):
                self.items = response.List
                print("Loaded \(self.items.count) items")
            case .failure(let error):
                print("Load failed: ", error)
            }
        }
    }
}
