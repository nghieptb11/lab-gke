# Terraform GKE Configuration

Dự án này chứa cấu hình Terraform dựa trên kiến trúc của `HLBAB-AZURE-TRAINING`, được điều chỉnh để cung cấp cơ sở hạ tầng Google Kubernetes Engine (GKE) trên Google Cloud Platform (GCP).

## Cấu trúc thư mục

Cấu trúc dự án giống hệt với các dự án Terraform Azure trước đó:
- `_vars/`: Chứa các giá trị biến theo từng môi trường, ví dụ như `dev.vpc.tfvars` và `dev.gke.tfvars`.
- Các file logic được chia nhỏ (ví dụ: `vpc-main.tf`, `gke-main.tf`, v.v.).
- `tf.sh`: Shell script đóng vai trò như một wrapper nhằm đơn giản hóa việc chạy Terraform và tự động sinh cấu hình backend (`_backend.tf`).

## Biến môi trường (Environment Variables)

Wrapper script `tf.sh` sử dụng các biến môi trường sau để cấu hình quá trình chạy Terraform:

| Biến Môi Trường | Mô Tả | Mặc định | Bắt buộc (Required)? |
|---|---|---|---|
| `GCP_STATE_BUCKET_NAME` | Tên của GCS bucket dùng để lưu trữ file Terraform State. Biến này sẽ được dùng để tạo động file `_backend.tf`. | _(Không có)_ | **Có** |
| `ENV` | Đại diện cho môi trường bạn muốn triển khai (như `dev`, `stg`, `prod`). Bất kỳ file nào khớp với `${ENV}.*.tfvars` đều sẽ được tự động truyền vào Terraform. | `dev` | Không |
| `ENV_DIR` | Thư mục chứa các tệp `.tfvars`. | `_vars` | Không |
| `TF_INIT_OPT` | Các tham số tùy chỉnh thêm khi chạy `terraform init`. | `-reconfigure` | Không |
| `GOOGLE_CREDENTIALS` | (Hoặc tương tự). Thông tin xác thực để authenticate với GCP theo tiêu chuẩn của Google Terraform Provider. Nếu bạn đã chạy `gcloud auth application-default login` thì không cần biến này. | _(Dựa theo ADC của GCP)_ | Phụ thuộc cách auth |

## Hướng dẫn sử dụng `tf.sh`

Bạn cần export ít nhất biến `GCP_STATE_BUCKET_NAME` trước khi chạy script.

### Template Shell Setup

```bash
# 1. Khai báo biến môi trường cho GCS Remote Backend State
export GCP_STATE_BUCKET_NAME="lab-gke-485602-tf-state"

# 2. Khai báo các thiết lập môi trường tùy chọn (nếu chạy với môi trường khác "dev")
export ENV="dev"

# 3. Chạy các lệnh thông qua Wrapper Script
./tf.sh init
./tf.sh plan
./tf.sh apply
```

Lệnh trên sẽ tự động:
1. Sinh file `_backend.tf` với Backend block của GCS cho môi trường `${ENV}`.
2. Quét các file `_vars/dev.*.tfvars` để map các tham số cụ thể.
3. Thực thi trực tiếp lệnh Terraform.


# Kubeclt get new cluster credential
gcloud container clusters get-credentials [TÊN_CLUSTER] --zone [ZONE] --project [PROJECT_ID]