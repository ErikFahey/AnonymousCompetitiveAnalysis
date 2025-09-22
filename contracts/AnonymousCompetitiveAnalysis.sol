// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import { FHE, euint32, euint64, ebool } from "@fhevm/solidity/lib/FHE.sol";
import { SepoliaConfig } from "@fhevm/solidity/config/ZamaConfig.sol";

contract AnonymousCompetitiveAnalysis is SepoliaConfig {

    address public owner;
    uint256 public analysisRoundCounter;

    struct CompetitorData {
        euint32 marketShare;
        euint32 revenue;
        euint32 customerCount;
        euint32 productPrice;
        bool hasSubmitted;
        uint256 timestamp;
    }

    struct AnalysisRound {
        string marketCategory;
        bool isActive;
        bool isCompleted;
        uint256 startTime;
        uint256 endTime;
        address[] participants;
        euint32 totalMarketShare;
        euint32 averageRevenue;
        euint32 totalCustomers;
        euint32 averagePrice;
        address topPerformer;
        bool resultsRevealed;
    }

    mapping(uint256 => AnalysisRound) public analysisRounds;
    mapping(uint256 => mapping(address => CompetitorData)) public competitorData;
    mapping(address => bool) public authorizedCompetitors;

    event AnalysisRoundStarted(uint256 indexed roundId, string marketCategory, uint256 startTime);
    event CompetitorDataSubmitted(address indexed competitor, uint256 indexed roundId);
    event AnalysisCompleted(uint256 indexed roundId, address topPerformer);
    event CompetitorAuthorized(address indexed competitor);
    event CompetitorDeauthorized(address indexed competitor);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    modifier onlyAuthorizedCompetitor() {
        require(authorizedCompetitors[msg.sender], "Not authorized competitor");
        _;
    }

    modifier onlyActiveRound(uint256 roundId) {
        require(analysisRounds[roundId].isActive, "Round not active");
        require(!analysisRounds[roundId].isCompleted, "Round already completed");
        _;
    }

    constructor() {
        owner = msg.sender;
        analysisRoundCounter = 0;
    }

    function authorizeCompetitor(address competitor) external onlyOwner {
        authorizedCompetitors[competitor] = true;
        emit CompetitorAuthorized(competitor);
    }

    function deauthorizeCompetitor(address competitor) external onlyOwner {
        authorizedCompetitors[competitor] = false;
        emit CompetitorDeauthorized(competitor);
    }

    function startAnalysisRound(string memory marketCategory) external onlyOwner {
        analysisRoundCounter++;

        analysisRounds[analysisRoundCounter] = AnalysisRound({
            marketCategory: marketCategory,
            isActive: true,
            isCompleted: false,
            startTime: block.timestamp,
            endTime: 0,
            participants: new address[](0),
            totalMarketShare: FHE.asEuint32(0),
            averageRevenue: FHE.asEuint32(0),
            totalCustomers: FHE.asEuint32(0),
            averagePrice: FHE.asEuint32(0),
            topPerformer: address(0),
            resultsRevealed: false
        });

        emit AnalysisRoundStarted(analysisRoundCounter, marketCategory, block.timestamp);
    }

    function submitCompetitorData(
        uint256 roundId,
        uint32 _marketShare,
        uint32 _revenue,
        uint32 _customerCount,
        uint32 _productPrice
    ) external onlyAuthorizedCompetitor onlyActiveRound(roundId) {
        require(!competitorData[roundId][msg.sender].hasSubmitted, "Already submitted data for this round");
        require(_marketShare <= 10000, "Market share cannot exceed 100%"); // Using basis points (10000 = 100%)

        euint32 encryptedMarketShare = FHE.asEuint32(_marketShare);
        euint32 encryptedRevenue = FHE.asEuint32(_revenue);
        euint32 encryptedCustomerCount = FHE.asEuint32(_customerCount);
        euint32 encryptedProductPrice = FHE.asEuint32(_productPrice);

        competitorData[roundId][msg.sender] = CompetitorData({
            marketShare: encryptedMarketShare,
            revenue: encryptedRevenue,
            customerCount: encryptedCustomerCount,
            productPrice: encryptedProductPrice,
            hasSubmitted: true,
            timestamp: block.timestamp
        });

        analysisRounds[roundId].participants.push(msg.sender);

        // Grant access permissions for FHE operations
        FHE.allowThis(encryptedMarketShare);
        FHE.allowThis(encryptedRevenue);
        FHE.allowThis(encryptedCustomerCount);
        FHE.allowThis(encryptedProductPrice);

        FHE.allow(encryptedMarketShare, msg.sender);
        FHE.allow(encryptedRevenue, msg.sender);
        FHE.allow(encryptedCustomerCount, msg.sender);
        FHE.allow(encryptedProductPrice, msg.sender);

        emit CompetitorDataSubmitted(msg.sender, roundId);
    }

    function completeAnalysisRound(uint256 roundId) external onlyOwner {
        require(analysisRounds[roundId].isActive, "Round not active");
        require(!analysisRounds[roundId].isCompleted, "Round already completed");
        require(analysisRounds[roundId].participants.length > 0, "No participants in round");

        AnalysisRound storage round = analysisRounds[roundId];

        // Calculate encrypted aggregates
        euint32 totalMarketShare = FHE.asEuint32(0);
        euint32 totalRevenue = FHE.asEuint32(0);
        euint32 totalCustomers = FHE.asEuint32(0);
        euint32 totalPrice = FHE.asEuint32(0);

        for (uint i = 0; i < round.participants.length; i++) {
            address participant = round.participants[i];
            CompetitorData storage data = competitorData[roundId][participant];

            totalMarketShare = FHE.add(totalMarketShare, data.marketShare);
            totalRevenue = FHE.add(totalRevenue, data.revenue);
            totalCustomers = FHE.add(totalCustomers, data.customerCount);
            totalPrice = FHE.add(totalPrice, data.productPrice);
        }

        // Calculate averages (simplified - in practice would use proper division)
        uint32 participantCount = uint32(round.participants.length);
        round.averageRevenue = FHE.div(totalRevenue, participantCount);
        round.averagePrice = FHE.div(totalPrice, participantCount);
        round.totalMarketShare = totalMarketShare;
        round.totalCustomers = totalCustomers;

        round.isCompleted = true;
        round.endTime = block.timestamp;

        // Find top performer (simplified logic)
        address topPerformer = _findTopPerformer(roundId);
        round.topPerformer = topPerformer;

        emit AnalysisCompleted(roundId, topPerformer);
    }

    function _findTopPerformer(uint256 roundId) private view returns (address) {
        AnalysisRound storage round = analysisRounds[roundId];
        address topPerformer = address(0);

        // Simplified top performer logic
        // In practice, this would use FHE comparisons to maintain privacy
        if (round.participants.length > 0) {
            topPerformer = round.participants[0]; // Placeholder logic
        }

        return topPerformer;
    }

    function requestAggregateResults(uint256 roundId) external onlyOwner {
        require(analysisRounds[roundId].isCompleted, "Round not completed");
        require(!analysisRounds[roundId].resultsRevealed, "Results already revealed");

        AnalysisRound storage round = analysisRounds[roundId];

        // Prepare decryption request for aggregate data
        bytes32[] memory cts = new bytes32[](4);
        cts[0] = FHE.toBytes32(round.totalMarketShare);
        cts[1] = FHE.toBytes32(round.averageRevenue);
        cts[2] = FHE.toBytes32(round.totalCustomers);
        cts[3] = FHE.toBytes32(round.averagePrice);

        FHE.requestDecryption(cts, this.processAggregateResults.selector);
    }

    function processAggregateResults(
        uint256 requestId,
        uint32 totalMarketShare,
        uint32 averageRevenue,
        uint32 totalCustomers,
        uint32 averagePrice,
        bytes memory signatures
    ) external {
        // Verify signatures
        bytes memory signedData = abi.encodePacked(requestId, totalMarketShare, averageRevenue, totalCustomers, averagePrice);
        FHE.checkSignatures(requestId, signatures, signedData);

        // Store decrypted results (in practice, these would be emitted as events)
        // Implementation would depend on specific requirements for result handling

        // Mark results as revealed
        // Note: This is a simplified callback - actual implementation would need
        // to identify which round this relates to
    }

    function getRoundInfo(uint256 roundId) external view returns (
        string memory marketCategory,
        bool isActive,
        bool isCompleted,
        uint256 startTime,
        uint256 endTime,
        uint256 participantCount,
        address topPerformer,
        bool resultsRevealed
    ) {
        AnalysisRound storage round = analysisRounds[roundId];
        return (
            round.marketCategory,
            round.isActive,
            round.isCompleted,
            round.startTime,
            round.endTime,
            round.participants.length,
            round.topPerformer,
            round.resultsRevealed
        );
    }

    function getCompetitorStatus(uint256 roundId, address competitor) external view returns (
        bool hasSubmitted,
        uint256 timestamp
    ) {
        CompetitorData storage data = competitorData[roundId][competitor];
        return (data.hasSubmitted, data.timestamp);
    }

    function getCurrentRound() external view returns (uint256) {
        return analysisRoundCounter;
    }

    function isAuthorizedCompetitor(address competitor) external view returns (bool) {
        return authorizedCompetitors[competitor];
    }
}