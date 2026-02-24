//
//  ListingsView.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//
import SwiftUI

// list cells
struct ListingItemView: View {
    let item: ListItem
    
    var body: some View {
        HStack(alignment: .top) {
            AsyncImage(url: URL(string: item.PictureHref)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 100, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .clipped()
            
            VStack(alignment: .leading) {
                Text(item.Region)
                    .font(AppStyle.Fonts.subtitle)
                    .foregroundColor(AppStyle.Colors.textLight)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(item.Title)
                    .font(AppStyle.Fonts.title)
                    .foregroundColor(AppStyle.Colors.textDark)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
                
                if (item.IsClassified == true) {
                    Text(item.PriceDisplay)
                        .font(AppStyle.Fonts.subtitle)
                        .foregroundColor(AppStyle.Colors.textLight)
                } else {
                    HStack {
                        Text(item.PriceDisplay)
                            .font(AppStyle.Fonts.subtitle)
                            .foregroundColor(AppStyle.Colors.textLight)
                        Text("\(item.BuyNowPrice, specifier: "%.2f")")
                            .font(AppStyle.Fonts.subtitle)
                            .foregroundColor(AppStyle.Colors.textLight)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
}

// wrap a clickable ListingItemView
private struct ListingItemClickable: View {
    let item: ListItem
    let showDivider: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ListingItemView(item: item)
            if showDivider {
                Divider()
            }
        }
        .buttonStyle(.plain)
    }
}

struct ListingsView: View {
    @StateObject private var viewModel = ListingViewModel()
    @State private var alertItem: ListItem? = nil

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(Array(viewModel.items.enumerated()), id: \.element.ListingId) { index, item in
                    ListingItemClickable(
                        item: item,
                        showDivider: index < viewModel.items.count - 1,
                        onTap: {
                            alertItem = item
                        }
                    )
                }
            }
            .alert(alertItem?.Title ?? "List", isPresented: Binding(
                get: { alertItem != nil },
                set: { if !$0 { alertItem = nil } }
            )) {
                Button("OK", role: .cancel) { }
            }
        }
        .onAppear {
            viewModel.loadItems()
        }
    }
}
