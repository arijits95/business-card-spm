import SwiftUI

public struct BusinessCardView {
    
    private var model: BusinessCardModel
    
    public init(
        model: BusinessCardModel
    ) {
        self.model = model
    }
    
    public var body: some View {
        VStack {
            BusinessCardHeaderView(
                name: model.name,
                title: model.title,
                logoURL: model.logoURL
            )
            BusinessCardFooterView(
                phoneNumber: model.phoneNumber,
                email: model.email,
                website: model.website,
                address: model.address
            )
        }
    }
}

struct BusinessCardHeaderView: View {
    
    let name: String
    let title: String
    let logoURL: URL
    
    var body: some View {
        HStack {
            VStack {
                Text(
                    name
                )
                .font(
                    .title
                )
                Text(
                    title
                )
                .font(
                    .subheadline
                )
            }
            AsyncImage(
                url: logoURL
            ) { image in
                image
                    .resizable()
                    .aspectRatio(
                        contentMode: .fit
                    )
            } placeholder: {
                ProgressView()
            }
            .frame(
                width: 60,
                height: 60
            )
        }
    }
}

struct BusinessCardFooterView: View {
    
    let phoneNumber: String
    let email: String
    let website: String
    let address: String
    
    var body: some View {
        HStack {
            VStack {
                ResourceAddressView(
                    image: Image(
                        systemName: "phone"
                    ),
                    address: phoneNumber
                )
                ResourceAddressView(
                    image: Image(
                        systemName: "location"
                    ),
                    address: address
                )
            }
            VStack {
                ResourceAddressView(
                    image: Image(
                        systemName: "envelope"
                    ),
                    address: email
                )
                ResourceAddressView(
                    image: Image(
                        systemName: "website"
                    ),
                    address: website
                )
            }
        }
    }
}


struct ResourceAddressView: View {
    
    let image: Image
    let address: String
    
    var body: some View {
        HStack {
            image
            Text(
                address
            )
        }
    }
}
