import SwiftUI

public struct BusinessCardView: View {
    
    private var model: BusinessCardModel
    
    public init(
        model: BusinessCardModel
    ) {
        self.model = model
    }
    
    public var body: some View {
        VStack(spacing: 25) {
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
        .fixedSize(horizontal: true, vertical: true)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 5).fill(.white)
                .shadow(radius: 5)
        )
    }
}

struct BusinessCardHeaderView: View {
    
    let name: String
    let title: String
    let logoURL: URL
    
    var body: some View {
        HStack {
            Spacer()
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
            Spacer()
            Spacer()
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
            Spacer()
        }
    }
}

struct BusinessCardFooterView: View {
    
    let phoneNumber: String
    let email: String
    let website: String
    let address: String
    
    var body: some View {
        HStack(spacing: 10) {
            VStack(alignment: .leading, spacing: 10) {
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
            Spacer()
            VStack(alignment: .leading, spacing: 10) {
                ResourceAddressView(
                    image: Image(
                        systemName: "envelope"
                    ),
                    address: email
                )
                ResourceAddressView(
                    image: Image(
                        systemName: "globe"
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

#Preview {
    BusinessCardView(model: BusinessCardModel(
        name: "John Doe",
        title: "Software Engineer",
        phoneNumber: "123-456-7890",
        email: "johndoe@gmail.com",
        website: "www.johndoe.com",
        address: "123 Main St, Anytown, USA",
        logoURL: URL(string: "https://img.icons8.com/color/1200/link.jpg")!))
}
