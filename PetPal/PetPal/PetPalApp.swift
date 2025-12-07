//
//  PetPalApp.swift
//  PetPal
//
//  Created by Giang Võ Nguyễn Trường on 8/12/25.
//

import SwiftUI

@main
struct PetPalApp: App {
    var body: some Scene {
        WindowGroup {
            UserProfileView()
        }
    }
}
import SwiftUI

struct UserProfileView: View {
    var body: some View {
        VStack {
            // --- 1. Header (Nút Back và Edit) ---
            HStack {
                // Nút Back
                Button(action: {
                    print("Back tapped")
                }) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(.black)
                        .padding(12) // Khoảng cách bên trong nút
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                }
                
                Spacer() // Đẩy 2 nút ra 2 bên
                
                // Nút Edit
                Button(action: {
                    print("Edit tapped")
                }) {
                    Image(systemName: "square.and.pencil") // Icon cây bút
                        .foregroundColor(.green) // Màu xanh giống ảnh
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                }
            }
            .padding(.horizontal)
            .padding(.top, 20) // Khoảng cách từ trên cùng
            
            Spacer().frame(height: 50) // Khoảng cách giữa header và Avatar
            
            // --- 2. Hình ảnh đại diện (Avatar) ---
            Image("PetPal")     .resizable()
                .scaledToFill()
                .frame(width: 140, height: 140) // Kích thước ảnh
                .clipShape(Circle()) // Cắt thành hình tròn
                .shadow(radius: 10) // Đổ bóng nhẹ cho đẹp
            
            // --- 3. Thông tin văn bản ---
            VStack(spacing: 8) { // spacing: 8 là khoảng cách giữa Tên và Địa chỉ
                Text("PetPal")
                    .font(.system(size: 28, weight: .bold)) // Font to, đậm
                    .foregroundColor(.orange)
                
                Text("Social Media For Your Pet")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.gray) // Màu xám nhạt
            }
            .padding(.top, 20)
            
            Spacer() // Đẩy toàn bộ nội dung lên trên, khoảng trắng ở dưới
        }
    }
}

// Phần này để xem trước giao diện bên phải màn hình Xcode
struct UserProfileView_Previews: PreviewProvider {
    static var previews: some View {
        UserProfileView()
    }
}
