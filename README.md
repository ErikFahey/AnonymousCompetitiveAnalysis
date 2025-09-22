# Anonymous Competitive Analysis Platform

A decentralized platform enabling businesses to participate in anonymous competitive market analysis using Fully Homomorphic Encryption (FHE) technology powered by Zama.

![Platform Demo](https://anonymous-competitive-analysis.vercel.app/)

## 🔒 Core Concepts

### Privacy-Preserving Market Intelligence
Our platform revolutionizes competitive analysis by allowing companies to share sensitive business metrics while maintaining complete data privacy. Individual company information remains encrypted and inaccessible, while enabling valuable aggregate market insights.

### FHE Contract Architecture
- **Fully Homomorphic Encryption**: All competitive data is encrypted before blockchain submission
- **Zero-Knowledge Aggregation**: Compute aggregate statistics without revealing individual data points
- **Decentralized Governance**: Admin-controlled analysis rounds with participant authorization
- **Trustless Results**: Smart contract handles result computation and distribution

### Anonymous Competitive Data Analysis
The system collects four key business metrics:
- **Market Share**: Company's market position (in basis points)
- **Monthly Revenue**: Financial performance indicators
- **Customer Count**: User base size metrics
- **Product Pricing**: Average pricing strategies

## 🎯 Platform Features

### Secure Data Submission
- MetaMask wallet integration for secure authentication
- Encrypted data submission using FHE technology
- Real-time transaction tracking and confirmation
- Gas-optimized smart contract interactions

### Market Analysis Rounds
- Admin-initiated analysis periods for specific market categories
- Participant authorization system for data quality control
- Round completion triggers aggregate result computation
- Historical analysis round tracking

### Privacy Guarantees
- Individual submissions remain completely private
- Only aggregate statistics are revealed
- No reverse engineering of individual company data
- Cryptographically guaranteed anonymity

## 📊 Live Platform

**Website**: [https://anonymous-competitive-analysis.vercel.app/](https://anonymous-competitive-analysis.vercel.app/)

**GitHub Repository**: [https://github.com/ErikFahey/AnonymousCompetitiveAnalysis](https://github.com/ErikFahey/AnonymousCompetitiveAnalysis)

## 🎬 Demo Video

Watch our platform demonstration showcasing the complete workflow:

![Demo Video](./AnonymousCompetitiveAnalysis.mp4)

*Video demonstrates wallet connection, data submission, and admin functions*

## 📋 Smart Contract Details

**Contract Address**: `0x2852A2f6A90108854B3875cAdc168F53921ADC14`

**Network**: Sepolia Testnet

**Blockchain Explorer**: [View on Etherscan](https://sepolia.etherscan.io/address/0x2852A2f6A90108854B3875cAdc168F53921ADC14)

## 🔐 On-Chain Transaction Evidence

### Platform Authorization
![Authorization Process](./authorize.png)

*Screenshot showing the competitor authorization transaction flow*

### Analysis Round Management
![Round Management](./start%20round.png)

*Demonstration of starting a new competitive analysis round*

### Data Submission Process
![Data Submission](./submit%20data.png)

*Encrypted competitive data submission interface*

## 🏗️ Technical Architecture

### Smart Contract Functions
- `startAnalysisRound()`: Initialize new market analysis period
- `authorizeCompetitor()`: Grant submission permissions to verified participants
- `submitCompetitorData()`: Submit encrypted competitive metrics
- `completeAnalysisRound()`: Finalize round and trigger result computation
- `requestAggregateResults()`: Request computed market statistics

### Frontend Integration
- **Ethers.js**: Ethereum blockchain interaction library
- **MetaMask**: Secure wallet connection and transaction signing
- **Responsive Design**: Mobile-friendly interface for broad accessibility
- **Real-time Updates**: Live contract state synchronization

### Privacy Technology Stack
- **Zama FHE**: Fully Homomorphic Encryption for private computation
- **Ethereum Smart Contracts**: Decentralized execution environment
- **IPFS Integration**: Distributed storage for encrypted data sets
- **Zero-Knowledge Proofs**: Additional privacy layer for sensitive operations

## 🌟 Use Cases

### Market Research Firms
Enable comprehensive industry analysis without compromising individual client confidentiality. Generate valuable market reports with aggregate insights while maintaining strict data privacy standards.

### Industry Consortiums
Facilitate collaborative competitive intelligence sharing among industry participants. Create standardized benchmarking reports for strategic decision-making.

### Regulatory Compliance
Support regulatory reporting requirements while protecting commercial sensitive information. Enable authorities to monitor market conditions without accessing individual company data.

### Investment Analysis
Provide institutional investors with market intelligence for due diligence processes. Generate sector performance metrics without revealing individual company financials.

## 🛡️ Security Features

### Cryptographic Privacy
All competitive data undergoes FHE encryption before blockchain submission. Individual metrics remain computationally infeasible to decrypt while enabling aggregate statistical operations.

### Access Control
Multi-layered authorization system ensures only verified market participants can contribute data. Admin controls maintain data quality and prevent malicious submissions.

### Audit Trail
Complete transaction history provides transparent record of all platform interactions. Immutable blockchain storage ensures data integrity and prevents manipulation.

### Smart Contract Security
Thoroughly tested contract code with access controls and input validation. Gas optimization reduces transaction costs while maintaining security properties.

## 📈 Market Impact

Transform competitive intelligence gathering from traditional survey-based methods to real-time, privacy-preserving market analysis. Enable unprecedented market transparency while protecting individual business confidentiality.

### Industry Benefits
- **Reduced Market Research Costs**: Eliminate expensive third-party research services
- **Real-Time Market Insights**: Access current market conditions instead of historical surveys
- **Enhanced Strategic Planning**: Make informed decisions based on comprehensive market data
- **Regulatory Compliance**: Meet transparency requirements without compromising competitive advantages

---

*Built with privacy-first principles using cutting-edge FHE technology to revolutionize competitive market analysis.*