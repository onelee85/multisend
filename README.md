# Multisend DApp

一个基于以太坊的去中心化应用，实现了批量转账功能，允许用户通过单次交易向多个地址发送 ERC20 代币。

## 项目结构

```
├── packages
│   ├── foundry          # 智能合约开发环境
│   │   ├── contracts     # Solidity 智能合约
│   │   ├── script        # 部署脚本
│   │   ├── test          # 合约测试
│   │   └── ...
│   └── nextjs           # 前端应用
│       ├── app           # 应用页面
│       ├── components    # React 组件
│       ├── hooks         # 自定义 React hooks
│       └── ...
└── ...
```

## 技术栈

### 后端 (智能合约)

- [Solidity](https://soliditylang.org/) - 以太坊智能合约编程语言
- [Foundry](https://book.getfoundry.sh/) - 以太坊应用开发工具链
- [OpenZeppelin Contracts](https://openzeppelin.com/contracts/) - 安全智能合约库

### 前端

- [Next.js 15](https://nextjs.org/) - React 框架
- [TypeScript](https://www.typescriptlang.org/) - JavaScript 的超集
- [Tailwind CSS](https://tailwindcss.com/) - 实用优先的 CSS 框架
- [wagmi](https://wagmi.sh/) - React Hooks 库用于与以太坊交互
- [RainbowKit](https://www.rainbowkit.com/) - 以太坊钱包连接组件
- [viem](https://viem.sh/) - 以太坊 TypeScript 接口

## 功能特性

- 批量 ERC20 代币转账
- 友好的用户界面
- 支持多种钱包连接
- 实时交易状态跟踪
- 响应式设计

## 快速开始

### 环境要求

- Node.js >= 20
- Foundry (用于智能合约开发)

### 安装

```bash
# 克隆项目
git clone <repository-url>
cd multisend

# 安装依赖
npm install
```

### 开发

```bash
# 启动本地开发网络
cd packages/foundry
anvil

# 在另一个终端部署合约
forge script script/Deploy.s.sol --rpc-url http://localhost:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast

# 启动前端应用
cd ../nextjs
npm run dev
```

访问 http://localhost:3000 查看应用。

## 合约

### Multisend.sol

核心合约，提供批量转账功能：

- `multisend(address[] calldata recipients, uint256[] calldata amounts, IERC20 token)` - 向多个地址发送代币

### MockToken.sol

用于测试的模拟 ERC20 代币合约。

## 测试

```bash
cd packages/foundry
forge test
```

## 部署

使用 Foundry 部署合约：

```bash
forge script script/Deploy.s.sol --rpc-url <NETWORK_RPC_URL> --private-key <PRIVATE_KEY> --broadcast
```

## 贡献

欢迎贡献代码！请遵循以下步骤：

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

更多信息请查看 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 联系方式

项目链接: [https://github.com/your_username/multisend](https://github.com/your_username/multisend)
