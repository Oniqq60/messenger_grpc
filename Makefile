PROTO_DIR := proto
GEN_DIR := gen

check-tools:
	@where protoc >nul 2>nul || (echo Error: protoc not found in PATH. && exit 1)
	@where protoc-gen-go >nul 2>nul || (echo Error: protoc-gen-go not found. && exit 1)
	@where protoc-gen-go-grpc >nul 2>nul || (echo Error: protoc-gen-go-grpc not found. && exit 1)

generate-auth: check-tools
	@echo Generating Go code for Auth service...
	@if not exist "$(GEN_DIR)" mkdir "$(GEN_DIR)"
	protoc -I=$(PROTO_DIR) --go_out=$(GEN_DIR) --go_opt=paths=source_relative --go-grpc_out=$(GEN_DIR) --go-grpc_opt=paths=source_relative $(PROTO_DIR)/auth/auth.proto
	@echo Done!

generate-all: check-tools
	@echo Generating Go code for all services...
	@if not exist "$(GEN_DIR)" mkdir "$(GEN_DIR)"
	protoc -I=$(PROTO_DIR) --go_out=$(GEN_DIR) --go_opt=paths=source_relative --go-grpc_out=$(GEN_DIR) --go-grpc_opt=paths=source_relative $(PROTO_DIR)/auth/*.proto
	@echo Done!

clean-gen:
	@echo Cleaning generated files...
	-if exist "$(GEN_DIR)\auth" rmdir /s /q "$(GEN_DIR)\auth"
	@echo Clean complete!

.PHONY: generate-auth generate-all clean-gen check-tools