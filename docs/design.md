# Thiết kế dữ liệu va API (MVP)

## Muc tieu
- Quan ly danh muc sach theo cau truc cha-con.
- Quan ly tin dang ban sach, ho tro nhieu anh minh hoa.
- Luu sach yeu thich cua nguoi dung.
- Bao cao tin dang vi pham de admin xu ly.

## Pham vi
- Database: Categories, Books, BookImages, Favorites, BookReports.
- API: CRUD co ban, quy trinh duyet tin, bao cao vi pham.
- Phan quyen: user, admin.

## Thuc the va truong du lieu

### 1) Categories (danh muc sach)
**Muc dich:** Luu danh muc va danh muc con.

**Truong de xuat:**
- id: UUID, PK.
- name: string, not null, unique trong cung mot parent.
- parent_id: UUID, FK -> Categories.id, nullable.
- description: string, nullable.
- slug: string, unique, not null.
- created_at: datetime.
- updated_at: datetime.
- is_active: boolean, default true.

**Rang buoc:**
- Ho tro cay cha-con (parent_id = null la danh muc goc).
- Khong cho phep vong lap (category khong the la con cua chinh no).

**Index de xuat:**
- idx_categories_parent (parent_id).
- uq_categories_parent_name (parent_id, name).

### 2) Books (tin dang ban sach)
**Muc dich:** Luu thong tin tin dang ban sach.

**Truong de xuat:**
- id: UUID, PK.
- seller_id: UUID, FK -> Users.id.
- category_id: UUID, FK -> Categories.id.
- title: string, not null.
- author: string, not null.
- price: decimal(10,2), not null.
- condition: enum {new, like_new, good, fair, poor}.
- description: text, nullable.
- status: enum {draft, pending, approved, rejected, sold, hidden}.
- reject_reason: string, nullable.
- published_at: datetime, nullable.
- created_at: datetime.
- updated_at: datetime.

**Rang buoc:**
- Moi tin dang phai co category va seller.
- Chuyen trang thai:
  - draft -> pending (user submit).
  - pending -> approved/rejected (admin).
  - approved -> sold/hidden (user).
- Khi rejected thi can reject_reason.

**Index de xuat:**
- idx_books_category (category_id).
- idx_books_seller (seller_id).
- idx_books_status (status).
- idx_books_price (price).

### 3) BookImages (anh minh hoa)
**Muc dich:** Luu toi da 5 anh cho moi tin dang.

**Truong de xuat:**
- id: UUID, PK.
- book_id: UUID, FK -> Books.id.
- image_url: string, not null.
- sort_order: int, default 0.
- created_at: datetime.

**Rang buoc:**
- Toi da 5 anh moi book.
- sort_order tu 0..4.

**Index de xuat:**
- idx_bookimages_book (book_id).

### 4) Favorites (sach yeu thich)
**Muc dich:** Luu danh sach sach yeu thich cua user.

**Truong de xuat:**
- id: UUID, PK.
- user_id: UUID, FK -> Users.id.
- book_id: UUID, FK -> Books.id.
- created_at: datetime.

**Rang buoc:**
- (user_id, book_id) unique.
- Chi cho phep favorite sach approved.

**Index de xuat:**
- uq_favorites_user_book (user_id, book_id).

### 5) BookReports (bao cao vi pham)
**Muc dich:** Nguoi dung gui bao cao tin dang vi pham de admin xu ly.

**Truong de xuat:**
- id: UUID, PK.
- reporter_id: UUID, FK -> Users.id.
- book_id: UUID, FK -> Books.id.
- reason: enum {spam, fake, inappropriate, scam, copyright, other}.
- description: text, nullable.
- status: enum {open, reviewing, resolved, rejected}.
- admin_note: string, nullable.
- created_at: datetime.
- updated_at: datetime.

**Rang buoc:**
- Moi user chi duoc bao cao 1 lan tren 1 book (unique).
- Chi duoc bao cao book dang approved.

**Index de xuat:**
- uq_reports_reporter_book (reporter_id, book_id).
- idx_reports_status (status).

## Quan he giua cac thuc the
- Categories 1-n Categories (parent-child).
- Categories 1-n Books.
- Books 1-n BookImages.
- Users 1-n Books.
- Users n-n Books qua Favorites.
- Users n-n Books qua BookReports.

## Quy uoc trang thai
- Book.status:
  - draft: tin dang nhap chua gui.
  - pending: cho admin duyet.
  - approved: duoc hien thi cong khai.
  - rejected: bi tu choi duyet.
  - sold: da ban.
  - hidden: an khoi danh sach.

- BookReports.status:
  - open: vua gui.
  - reviewing: admin dang xu ly.
  - resolved: da xu ly (co the an/sua/xoa tin).
  - rejected: bao cao khong hop le.

## API de xuat

### Auth
- POST /auth/login
- POST /auth/register

### Categories
- GET /categories
- GET /categories/{id}
- POST /categories (admin)
- PUT /categories/{id} (admin)
- DELETE /categories/{id} (admin)

### Books
- GET /books?category_id=&q=&status=approved&min_price=&max_price=&sort=
- GET /books/{id}
- POST /books (user) - tao tin dang
- PUT /books/{id} (owner)
- POST /books/{id}/submit (owner) -> pending
- POST /books/{id}/approve (admin)
- POST /books/{id}/reject (admin)
- POST /books/{id}/sold (owner)
- POST /books/{id}/hide (owner)

### BookImages
- POST /books/{id}/images (owner) - upload toi da 5
- DELETE /books/{id}/images/{image_id} (owner)
- PUT /books/{id}/images/sort (owner) - cap nhat sort_order

### Favorites
- GET /favorites (user)
- POST /favorites (user) - body: book_id
- DELETE /favorites/{id} (user)

### BookReports
- POST /reports (user) - body: book_id, reason, description
- GET /reports (admin)
- GET /reports/{id} (admin)
- POST /reports/{id}/reviewing (admin)
- POST /reports/{id}/resolve (admin)
- POST /reports/{id}/reject (admin)

## Phan quyen
- Guest: xem danh sach sach approved, xem danh muc.
- User:
  - Tao/sua/xoa tin cua minh (khi chua approved hoac khi hidden).
  - Gui tin cho admin duyet.
  - Quan ly anh cua tin cua minh.
  - Favorite sach approved.
  - Bao cao sach approved.
- Admin:
  - CRUD categories.
  - Duyet/tu choi tin dang.
  - Xem va xu ly bao cao.

## Luong xu ly chinh

### Dang tin ban sach
1) User tao tin (status = draft).
2) User them toi da 5 anh.
3) User submit tin -> status = pending.
4) Admin duyet:
   - approve -> status = approved, published_at set.
   - reject -> status = rejected, reject_reason set.

### Bao cao tin vi pham
1) User chon ly do va gui bao cao.
2) Admin xem danh sach bao cao (status = open).
3) Admin chuyen reviewing -> resolve/reject.
4) Neu resolve co the an tin hoac canh bao nguoi dang.

## Rang buoc nghiep vu bo sung
- Gia > 0.
- Title/Author toi thieu 2 ky tu.
- Moi book chi thuoc 1 category.
- Khi book bi hidden/sold thi khong the favorite moi.
- Khi book bi xoa, xoa kem BookImages, Favorites, Reports (cascade).

## Luu y trien khai
- Dung transaction khi them/anh va tao tin.
- Kiem tra gioi han 5 anh truoc khi upload.
- Xac thuc quyen so huu tin khi sua/xoa.
- Log ly do tu choi tin dang.

## Chien luoc Trien khai (Implementation Strategy)

### Giai doan 1: Local MVP (Su dung `sqflite`)
De tang toc do code giao dien, dam bao cac luong logic hoat dong muot ma ma khong phu thuoc mang, ung dung se su dung `sqflite` de luu tru:
- **Database**: Toan bo cau truc Relational Database tren se duoc tao thanh cac bang trong SQLite.
- **Repository Pattern**: Cac API Routes de xuat o tren se duoc mo phong (Mock API) bang cac ham tam thoi thao tac truc tiep voi `sqflite`.
- **Hinh anh**: Su dung thu vien `image_picker` ket hop luu duong dan tam thoi (Local Path) vao SQLite.
- **Role/Auth**: Gia lap dang nhap va tao account tu SQLite.

### Giai doan 2: Online Backend (Phuong an chuyen doi sang Firebase)
Sau khi ung dung hoan thien tren Local, qua trinh migrate sang Firebase (Backend as a Service) se duoc thuc hien theo cac buoc sau:

1. **Firebase Authentication (Auth)**:
   - Thay the luong Auth hien tai. Khong can quan ly bang `Users` va mat khau thu cong nua.
   - Tich hop Email/Password va MXH (Google/Facebook). 

2. **Cloud Firestore (NoSQL Database)**:
   Vi Firestore la NoSQL, cau truc Relational DB (tu Sqflite) se duoc lam phang (flatten/denormalize) de giam so lan doc (reads) va toi uu chi phi:
   - **Categories**: Chuyen thanh root collection `categories`.
   - **Books**: Chuyen thanh root collection `books`.
   - **BookImages**: Thay vi lam 1 collection (bang) rieng, toi uu nhat la chuyen thanh 1 mang `image_urls = ["url1", "url2"]` nam truc tiep ben trong document cua `books` (vi so luong toi da la 5 anh -> khong vuot qua gioi han file size cua Firestore).
   - **Favorites**: Chuyen thanh collection `favorites` voi Document Id duoc ghep tu `user_id_book_id` cho viec kiem tra nhanh chong.
   - **Reports**: Collection `reports` phuc vu dac quyen cho Admin.

3. **Firebase Cloud Storage**:
   - Thay the Local Path bang Cloud Storage. Luong push anh: Chon anh (image_picker) -> Upload Firebase Storage -> Lay Download URL -> Luu vao mảng `image_urls` tren Firestore.

4. **Bao mat (Firestore Security Rules)**:
   - Phan quyen doc/ghi truc tiep qua Rules DB ma khong can back-end. Ve yeu cau bao mat chang han: User chi co quyen tao tin (trang thai pending), va chi "Admin" moi co quyen Update field `status` thanh `approved`. (Nhung dieu nay se duoc quy dinh trong rules hoac qua Firebase Cloud Functions).

5. **Che do Offline / Cache**:
   - Huy bo `sqflite` (tru khi co yeu cau luu tru offline phuc tap), va tan dung co che Offline Persistence mac dinh cua Firestore - tu dong luu cache db hien hanh de dung khi mat ket noi.
