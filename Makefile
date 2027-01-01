-include .env

LOCAL_NETWORK_ARGS := --rpc-url $(LOCALHOST_RPC_URL) --private-key $(DEFAULT_ANVIL_KEY) --broadcast

SEPOLIA_NETWORK_ARGS := --rpc-url $(SEPOLIA_RPC_URL) --private-key $(SEPOLIA_PRIVATE_KEY) --broadcast

deploy-local:
	@forge script script/ToDoList.s.sol:ToDoListDeploy $(LOCAL_NETWORK_ARGS)

get-tasks-local:
	@forge script script/ToDoList.s.sol:GetTasks $(LOCAL_NETWORK_ARGS)

get-task-local:
	@forge script script/ToDoList.s.sol:GetTask $(LOCAL_NETWORK_ARGS)

create-task-local:
	@forge script script/ToDoList.s.sol:CreateTask $(LOCAL_NETWORK_ARGS)

update-task-local:
	@forge script script/ToDoList.s.sol:UpdateTask $(LOCAL_NETWORK_ARGS)

code-coverage:
	@forge coverage --report lcov && genhtml lcov.info --branch-coverage --output-dir coverage
