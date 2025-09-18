# CropChain - Decentralized Agricultural Platform

A comprehensive blockchain-based farming platform that tracks crop production, verifies sustainable practices, and rewards agricultural innovation through transparent tokenized incentives.

[![Built with Stacks](https://img.shields.io/badge/Built_with-Stacks-purple.svg)](https://www.stacks.co/)
[![Smart Contract](https://img.shields.io/badge/Smart_Contract-Clarity-orange.svg)](https://clarity-lang.org/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Overview

CropChain revolutionizes agriculture by creating a decentralized ecosystem where farmers, inspectors, and agricultural experts collaborate to promote sustainable farming practices, share knowledge, and build transparent supply chains. Through the CAT (CropChain Agricultural Token) economy, participants earn rewards for crop production, sustainable practices, community inspection, and knowledge sharing.

## Key Features

### Comprehensive Farm Management
- **Farm Registration**: Digital farm profiles with location coordinates, soil types, and irrigation systems
- **Crop Cycle Tracking**: Complete planting-to-harvest lifecycle management with yield predictions
- **Multi-Crop Support**: Extensive crop type registry with growing requirements and climate specifications
- **Harvest Recording**: Detailed yield tracking with quality assessments and efficiency calculations
- **Weather Integration**: Community-driven weather data collection and reporting

### Sustainability & Certification
- **Organic Certification**: Community-verified organic farming certification process
- **Sustainability Practices**: Comprehensive tracking of eco-friendly farming methods
- **Impact Scoring**: Quantified environmental impact assessment (1-100 scale)
- **Evidence Documentation**: IPFS-ready evidence storage for practice verification
- **Annual Savings Tracking**: Economic and environmental benefits quantification

### Community Verification System
- **Peer Inspections**: Community-driven farm inspection and compliance verification
- **Multi-Type Inspections**: Organic, quality, safety, and sustainability assessments
- **Inspector Reputation**: Merit-based inspector qualification system
- **Compliance Scoring**: Standardized 1-100 compliance rating system
- **Follow-up Tracking**: Automated recommendations and improvement monitoring

### Knowledge Sharing Network
- **Farming Tips Database**: Community-contributed agricultural knowledge base
- **Seasonal Relevance**: Time-appropriate farming advice and techniques
- **Difficulty Grading**: Skill-level appropriate content classification
- **Crop-Specific Guidance**: Targeted advice for specific crop types
- **Community Voting**: Effectiveness rating system for shared knowledge

### Agricultural Marketplace
- **Direct Sales Platform**: Farmer-to-buyer crop listing system
- **Quality Grading**: Standardized crop quality assessment (1-5 scale)
- **Organic Premium**: Certified organic produce identification
- **Location-Based Trading**: Geographic proximity for reduced transportation
- **Harvest Date Tracking**: Freshness indicators for produce listings

## Token Economy (CAT - CropChain Agricultural Token)

### Token Details
- **Name**: CropChain Agricultural Token
- **Symbol**: CAT
- **Decimals**: 6
- **Total Supply**: 10,000,000 CAT
- **Blockchain**: Stacks

### Reward Structure
![CropChain Reward Structure](images/cropchain-reward-structure.png)

## Smart Contract Architecture

### Core Data Structures

#### Farmer Profile
![Farmer Profile Structure](images/farmer-profile-structure.png)

#### Farm Registry
![Farm Registry Structure](images/farm-registry-structure.png)

#### Crop Cycle Management
![Crop Cycle Structure](images/crop-cycle-structure.png)

#### Sustainability Practices
![Sustainability Practices Structure](images/sustainability-practices-structure.png)

### Crop Type Registry

Comprehensive crop database with growing specifications:

| Field | Description | Validation |
|-------|-------------|------------|
| Name | Crop identifier | Non-empty string (64 chars) |
| Category | Classification | "grain", "vegetable", "fruit", "herb" |
| Growing Season | Days to harvest | Positive integer |
| Water Requirement | Irrigation needs | 1-10 scale |
| Soil pH Range | Optimal pH levels | Min < Max values |
| Climate Zone | Suitable regions | Geographic classification |
| Verification | Admin approval | Boolean status |

## Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks smart contract development tool
- [Stacks Wallet](https://www.hiro.so/wallet) - For blockchain transactions
- Basic understanding of agricultural practices
- Knowledge of Clarity smart contracts

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/cropchain-platform.git
cd cropchain-platform
```

2. **Install Clarinet**
```bash
curl -L https://github.com/hirosystems/clarinet/releases/download/v1.8.0/clarinet-linux-x64.tar.gz | tar xz
mv clarinet /usr/local/bin/
```

3. **Initialize project**
```bash
clarinet new cropchain-project
cd cropchain-project
# Copy contract to contracts/cropchain.clar
```

### Deployment

1. **Test the contract**
```bash
clarinet test
```

2. **Deploy to devnet**
```bash
clarinet integrate
```

3. **Deploy to testnet/mainnet**
```bash
clarinet deployment apply -p testnet
```

## Usage Examples

### Add a Crop Type
![Add Crop Type Function](images/add-crop-type-function.png)

### Register a Farm
![Register Farm Function](images/register-farm-function.png)

### Start Crop Cycle
![Start Crop Cycle Function](images/start-crop-cycle-function.png)

### Record Harvest
![Record Harvest Function](images/record-harvest-function.png)

### Register Sustainability Practice
![Register Sustainability Practice Function](images/register-sustainability-function.png)

### Conduct Farm Inspection
![Conduct Inspection Function](images/conduct-inspection-function.png)

### Report Weather Data
![Report Weather Function](images/report-weather-function.png)

### Share Farming Knowledge
![Share Farming Tip Function](images/share-farming-tip-function.png)

## Core Functions

### Farm Management
- `register-farm(...)` - Register new farming operation
- `start-crop-cycle(...)` - Begin new crop growing cycle
- `record-harvest(...)` - Document harvest results and yields
- `get-farm(farm-id)` - Retrieve farm information
- `get-crop-cycle(cycle-id)` - View crop cycle details

### Crop Type System
- `add-crop-type(...)` - Register new crop varieties
- `get-crop-type(crop-type-id)` - View crop specifications
- `verify-crop-type(crop-type-id)` - Admin verification of crop data

### Sustainability Tracking
- `register-sustainability-practice(...)` - Document eco-friendly methods
- `get-sustainability-practice(...)` - View practice details
- `award-organic-certification(farmer)` - Grant organic status

### Community Verification
- `conduct-inspection(...)` - Perform farm compliance checks
- `get-farm-inspection(inspection-id)` - View inspection results
- `report-weather(...)` - Contribute weather data

### Knowledge Sharing
- `share-farming-tip(...)` - Contribute agricultural knowledge
- `get-farming-tip(tip-id)` - Access community tips
- `update-username(username)` - Update farmer profile

### Token Operations
- `get-balance(user)` - Check CAT token balance
- `transfer(...)` - Send tokens between users
- `get-total-supply()` - View total token circulation

## Farmer Progression System

### Experience Tracking
- **Years of Experience**: Self-reported farming background
- **Farm Ownership**: Number of registered farming operations
- **Total Harvests**: Completed crop cycles across all farms
- **Yield Performance**: Cumulative production in kilograms

### Sustainability Ratings
- **Organic Practices Score**: 1-100 scale based on verified practices
- **Sustainability Rating**: 1-10 overall environmental impact score
- **Community Reputation**: Merit-based standing in farmer network
- **Practice Verification**: Evidence-backed sustainability claims

### Specialization System
- **Crop Expertise**: Up to 5 specialized crop types per farmer
- **Regional Knowledge**: Climate-specific farming expertise
- **Method Specialization**: Organic, hydroponic, or traditional focus
- **Knowledge Contribution**: Teaching and mentoring other farmers

## Access Controls & Requirements

### Farm Registration
- Open to all participants
- Location coordinates required for weather data
- Area specification for yield calculations

### Crop Cycle Management
- Restricted to farm owners
- Area validation against farm capacity
- Realistic yield estimation requirements

### Community Inspections
- Requires 150+ community reputation
- Cannot inspect own farms
- Compliance score validation (1-100)

### Sustainability Certification
- Requires 80+ organic practices score
- Evidence documentation encouraged
- Admin verification for organic certification

## Security Features

### Input Validation
- Location coordinate format verification
- Numeric range checking for all measurements
- Crop type validation against registry
- Weather data reasonableness checks

### Access Control
- Farm owner restrictions for crop cycles
- Inspector qualification requirements
- Self-inspection prevention
- Admin-only certification functions

### Anti-Gaming Measures
- Harvest timing validation (season completion required)
- Yield efficiency calculations for bonus rewards
- Reputation requirements for community functions
- Evidence requirements for sustainability claims

### Error Handling
![Error Codes Documentation](images/error-codes-reference.png)

## Agricultural Innovation Features

### Smart Farming Integration
- **Weather Pattern Analysis**: Historical weather data for crop planning
- **Yield Prediction Models**: AI-ready data structures for harvest forecasting
- **Resource Optimization**: Water and fertilizer usage tracking
- **Climate Adaptation**: Regional climate zone specifications for crop selection

### Supply Chain Transparency
- **Farm-to-Table Tracking**: Complete provenance from planting to harvest
- **Quality Assurance**: Multi-point quality verification system
- **Organic Certification**: Blockchain-verified organic status
- **Sustainability Metrics**: Quantified environmental impact data

### Community Knowledge Base
- **Best Practices Repository**: Crowd-sourced agricultural knowledge
- **Seasonal Planning**: Time-appropriate farming guidance
- **Problem-Solution Database**: Community-verified farming solutions
- **Mentor Network**: Experienced farmer knowledge sharing

## Development Roadmap

### Phase 1: Core Platform
- Smart contract deployment and testing
- Basic farm registration and crop tracking
- Token reward distribution system
- Community inspection framework

### Phase 2: Advanced Features
- Agricultural marketplace integration
- Advanced weather analytics
- Mobile app for farmers
- IoT sensor data integration

### Phase 3: Ecosystem Expansion
- Supply chain integration
- Retail partner connections
- Carbon credit marketplace
- International expansion

### Phase 4: Innovation Hub
- AI-powered crop recommendations
- Precision agriculture tools
- Research institution partnerships
- Sustainable farming certification standards

## Testing

```bash
# Run comprehensive tests
clarinet test

# Test specific modules
clarinet test tests/farm_management_test.ts
clarinet test tests/crop_cycle_test.ts
clarinet test tests/sustainability_test.ts
clarinet test tests/inspection_system_test.ts

# Validate contract integrity
clarinet check
```

## API Reference

### Read-Only Functions
- `get-farmer-profile(farmer)` - Farmer statistics and reputation
- `get-farm(farm-id)` - Farm details and certification status
- `get-crop-type(crop-type-id)` - Crop growing specifications
- `get-crop-cycle(cycle-id)` - Crop lifecycle and harvest data
- `get-sustainability-practice(farmer, practice-type)` - Sustainability records
- `get-farm-inspection(inspection-id)` - Inspection reports and compliance
- `get-weather-report(farm-id, date)` - Historical weather data
- `get-farming-tip(tip-id)` - Community knowledge and tips

### Write Functions
- Farm registration and management functions
- Crop cycle planning and harvest recording functions
- Sustainability practice documentation functions
- Community inspection and verification functions
- Weather reporting and knowledge sharing functions
- Profile and preference management functions

## Contributing

We welcome contributions from farmers, agricultural experts, developers, and sustainability advocates!

### Development Guidelines
1. Fork the repository and create feature branches
2. Write comprehensive tests for agricultural scenarios
3. Follow sustainable farming best practices in examples
4. Update documentation with farming context
5. Submit pull requests with detailed agricultural use cases

### Contribution Areas
- Smart contract agricultural logic enhancements
- Mobile farming application development
- IoT sensor integration features
- Sustainability metric improvements
- Community verification system enhancements

## Community Standards

### Farming Ethics
- Promote sustainable and regenerative agricultural practices
- Support small and medium-scale farming operations
- Encourage knowledge sharing and community collaboration
- Maintain transparency in farming methods and yields

### Environmental Responsibility
- Prioritize soil health and water conservation
- Reduce chemical input dependency
- Support biodiversity and ecosystem preservation
- Promote carbon sequestration and climate adaptation

### Community Guidelines
- Respectful interaction between all participants
- Evidence-based agricultural advice and recommendations
- Fair and unbiased inspection and certification processes
- Support for beginning farmers and agricultural education

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support & Community

- **Documentation**: [docs.cropchain.io](https://docs.cropchain.io)
- **Discord**: [Join our farming community](https://discord.gg/cropchain)
- **Twitter**: [@CropChainPlatform](https://twitter.com/cropchainplatform)
- **Email**: support@cropchain.io

## Acknowledgments

- Built on Stacks blockchain infrastructure
- Powered by Clarity smart contract language
- Inspired by sustainable agriculture movements worldwide
- Community-driven agricultural innovation
- Partnership with farming cooperatives and agricultural organizations

---

**Growing the future of sustainable agriculture through blockchain technology**
