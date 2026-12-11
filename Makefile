-include .env

NETWORK_ARGS := --rpc-url $(LOCALHOST_RPC_URL) --private-key $(DEFAULT_ANVIL_KEY) --broadcast

SEPOLIA_NETWORK_ARGS := --rpc-url $(SEPOLIA_RPC_URL) --private-key $(SEPOLIA_PRIVATE_KEY) --broadcast

deploy-local:
	@forge script script/DeployToDoList.s.sol:DeployToDoList $(LOCAL_NETWORK_ARGS)
