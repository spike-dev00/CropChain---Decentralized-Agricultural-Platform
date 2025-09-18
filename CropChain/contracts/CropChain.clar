;; CropChain - Decentralized Agricultural Platform
;; A comprehensive blockchain-based farming platform that tracks crop production,
;; verifies sustainable practices, and rewards agricultural innovation

;; Contract constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-unauthorized (err u103))
(define-constant err-invalid-input (err u104))
(define-constant err-insufficient-tokens (err u105))
(define-constant err-harvest-not-ready (err u106))
(define-constant err-season-ended (err u107))
(define-constant err-invalid-coordinates (err u108))

;; Token constants
(define-constant token-name "CropChain Agricultural Token")
(define-constant token-symbol "CAT")
(define-constant token-decimals u6)
(define-constant token-max-supply u10000000000000) ;; 10 million tokens with 6 decimals

;; Reward amounts (in micro-tokens)
(define-constant reward-crop-harvest u200000000) ;; 200 CAT
(define-constant reward-organic-certification u400000000) ;; 400 CAT
(define-constant reward-sustainable-practice u150000000) ;; 150 CAT
(define-constant reward-yield-excellence u300000000) ;; 300 CAT
(define-constant reward-community-inspection u100000000) ;; 100 CAT

;; Data variables
(define-data-var total-supply uint u0)
(define-data-var next-farm-id uint u1)
(define-data-var next-crop-cycle-id uint u1)
(define-data-var next-inspection-id uint u1)
(define-data-var platform-fee-rate uint u250) ;; 2.5% in basis points

;; Token balances
(define-map token-balances principal uint)

;; Crop type registry
(define-map crop-types
  uint
  {
    name: (string-ascii 64),
    category: (string-ascii 32), ;; "grain", "vegetable", "fruit", "herb"
    growing-season-days: uint,
    water-requirement: uint, ;; 1-10 scale
    soil-ph-min: uint,
    soil-ph-max: uint,
    climate-zone: (string-ascii 32),
    added-by: principal,
    verified: bool
  }
)

;; Farm registry
(define-map farms
  uint
  {
    owner: principal,
    farm-name: (string-ascii 128),
    location-coordinates: (string-ascii 64), ;; "lat,long"
    total-area-hectares: uint,
    soil-type: (string-ascii 32),
    irrigation-system: (string-ascii 32),
    organic-certified: bool,
    certification-date: (optional uint),
    registration-date: uint,
    active: bool
  }
)

;; Farmer profiles
(define-map farmer-profiles
  principal
  {
    username: (string-ascii 32),
    experience-years: uint,
    farms-owned: uint,
    total-harvests: uint,
    organic-practices-score: uint, ;; 1-100
    sustainability-rating: uint, ;; 1-10
    community-reputation: uint,
    total-yield-kg: uint,
    join-date: uint,
    last-activity: uint,
    specializations: (list 5 uint) ;; crop type IDs
  }
)

;; Crop growing cycles
(define-map crop-cycles
  uint
  {
    farm-id: uint,
    farmer: principal,
    crop-type-id: uint,
    planted-area-hectares: uint,
    planting-date: uint,
    expected-harvest-date: uint,
    actual-harvest-date: (optional uint),
    seeds-used-kg: uint,
    water-used-liters: uint,
    fertilizer-type: (string-ascii 64),
    pesticide-used: bool,
    organic-methods: bool,
    estimated-yield-kg: uint,
    actual-yield-kg: (optional uint),
    harvest-quality: (optional uint), ;; 1-10
    cycle-status: (string-ascii 32), ;; "planted", "growing", "harvested", "failed"
    weather-conditions: (string-ascii 128)
  }
)

;; Sustainability practices
(define-map sustainability-practices
  { farmer: principal, practice-type: (string-ascii 32) }
  {
    practice-name: (string-ascii 128),
    implementation-date: uint,
    impact-score: uint, ;; 1-100
    verified: bool,
    verifier: (optional principal),
    evidence-hash: (optional (buff 32)),
    annual-savings: uint ;; in tokens or resources
  }
)

;; Community inspections
(define-map farm-inspections
  uint
  {
    farm-id: uint,
    inspector: principal,
    inspection-date: uint,
    inspection-type: (string-ascii 32), ;; "organic", "quality", "safety", "sustainability"
    compliance-score: uint, ;; 1-100
    findings: (string-ascii 500),
    recommendations: (string-ascii 500),
    photos-hash: (optional (buff 32)),
    verified: bool,
    follow-up-required: bool
  }
)

;; Agricultural marketplace
(define-map crop-listings
  uint
  {
    farmer: principal,
    crop-cycle-id: uint,
    quantity-kg: uint,
    price-per-kg: uint,
    quality-grade: uint, ;; 1-5
    organic-certified: bool,
    harvest-date: uint,
    location: (string-ascii 64),
    available: bool,
    buyer: (optional principal),
    sale-date: (optional uint)
  }
)

;; Weather data tracking
(define-map weather-reports
  { farm-id: uint, date: uint }
  {
    temperature-avg: uint,
    rainfall-mm: uint,
    humidity-percent: uint,
    wind-speed-kmh: uint,
    reported-by: principal,
    verified: bool
  }
)

;; Agricultural knowledge sharing
(define-map farming-tips
  uint
  {
    author: principal,
    title: (string-ascii 128),
    content: (string-ascii 1000),
    crop-type-id: (optional uint),
    difficulty-level: uint, ;; 1-5
    effectiveness-rating: uint,
    votes-count: uint,
    publication-date: uint,
    seasonal-relevance: (string-ascii 32)
  }
)

;; Helper function to get or create farmer profile
(define-private (get-or-create-profile (farmer principal))
  (match (map-get? farmer-profiles farmer)
    profile profile
    {
      username: "",
      experience-years: u0,
      farms-owned: u0,
      total-harvests: u0,
      organic-practices-score: u50,
      sustainability-rating: u5,
      community-reputation: u100,
      total-yield-kg: u0,
      join-date: stacks-block-height,
      last-activity: stacks-block-height,
      specializations: (list)
    }
  )
)

;; Token functions
(define-read-only (get-name)
  (ok token-name)
)

(define-read-only (get-symbol)
  (ok token-symbol)
)

(define-read-only (get-decimals)
  (ok token-decimals)
)

(define-read-only (get-balance (user principal))
  (ok (default-to u0 (map-get? token-balances user)))
)

(define-read-only (get-total-supply)
  (ok (var-get total-supply))
)

(define-private (mint-tokens (recipient principal) (amount uint))
  (let (
    (current-balance (default-to u0 (map-get? token-balances recipient)))
    (new-balance (+ current-balance amount))
    (new-total-supply (+ (var-get total-supply) amount))
  )
    (asserts! (<= new-total-supply token-max-supply) err-invalid-input)
    (map-set token-balances recipient new-balance)
    (var-set total-supply new-total-supply)
    (ok amount)
  )
)

(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (let (
    (sender-balance (default-to u0 (map-get? token-balances sender)))
  )
    (asserts! (is-eq tx-sender sender) err-unauthorized)
    (asserts! (>= sender-balance amount) err-insufficient-tokens)
    (try! (mint-tokens recipient amount))
    (map-set token-balances sender (- sender-balance amount))
    (print {action: "transfer", sender: sender, recipient: recipient, amount: amount, memo: memo})
    (ok true)
  )
)

;; Crop type management
(define-public (add-crop-type (name (string-ascii 64)) (category (string-ascii 32)) 
                             (growing-season-days uint) (water-requirement uint)
                             (soil-ph-min uint) (soil-ph-max uint) (climate-zone (string-ascii 32)))
  (let (
    (crop-type-id (var-get next-crop-cycle-id))
  )
    (asserts! (> (len name) u0) err-invalid-input)
    (asserts! (> (len category) u0) err-invalid-input)
    (asserts! (> growing-season-days u0) err-invalid-input)
    (asserts! (and (>= water-requirement u1) (<= water-requirement u10)) err-invalid-input)
    (asserts! (< soil-ph-min soil-ph-max) err-invalid-input)
    
    (map-set crop-types crop-type-id {
      name: name,
      category: category,
      growing-season-days: growing-season-days,
      water-requirement: water-requirement,
      soil-ph-min: soil-ph-min,
      soil-ph-max: soil-ph-max,
      climate-zone: climate-zone,
      added-by: tx-sender,
      verified: false
    })
    
    (var-set next-crop-cycle-id (+ crop-type-id u1))
    (print {action: "crop-type-added", crop-type-id: crop-type-id, name: name})
    (ok crop-type-id)
  )
)

;; Farm registration
(define-public (register-farm (farm-name (string-ascii 128)) (location-coordinates (string-ascii 64))
                             (total-area-hectares uint) (soil-type (string-ascii 32)) 
                             (irrigation-system (string-ascii 32)))
  (let (
    (farm-id (var-get next-farm-id))
    (profile (get-or-create-profile tx-sender))
  )
    (asserts! (> (len farm-name) u0) err-invalid-input)
    (asserts! (> (len location-coordinates) u0) err-invalid-input)
    (asserts! (> total-area-hectares u0) err-invalid-input)
    
    (map-set farms farm-id {
      owner: tx-sender,
      farm-name: farm-name,
      location-coordinates: location-coordinates,
      total-area-hectares: total-area-hectares,
      soil-type: soil-type,
      irrigation-system: irrigation-system,
      organic-certified: false,
      certification-date: none,
      registration-date: stacks-block-height,
      active: true
    })
    
    ;; Update farmer profile
    (map-set farmer-profiles tx-sender
      (merge profile {
        farms-owned: (+ (get farms-owned profile) u1),
        last-activity: stacks-block-height
      })
    )
    
    (var-set next-farm-id (+ farm-id u1))
    (print {action: "farm-registered", farm-id: farm-id, owner: tx-sender, farm-name: farm-name})
    (ok farm-id)
  )
)

;; Crop cycle management
(define-public (start-crop-cycle (farm-id uint) (crop-type-id uint) (planted-area-hectares uint)
                                (seeds-used-kg uint) (fertilizer-type (string-ascii 64)) 
                                (organic-methods bool) (estimated-yield-kg uint))
  (let (
    (farm (unwrap! (map-get? farms farm-id) err-not-found))
    (crop-type (unwrap! (map-get? crop-types crop-type-id) err-not-found))
    (cycle-id (var-get next-crop-cycle-id))
    (profile (get-or-create-profile tx-sender))
    (expected-harvest (+ stacks-block-height (get growing-season-days crop-type)))
  )
    (asserts! (is-eq tx-sender (get owner farm)) err-unauthorized)
    (asserts! (<= planted-area-hectares (get total-area-hectares farm)) err-invalid-input)
    (asserts! (> seeds-used-kg u0) err-invalid-input)
    (asserts! (> estimated-yield-kg u0) err-invalid-input)
    
    (map-set crop-cycles cycle-id {
      farm-id: farm-id,
      farmer: tx-sender,
      crop-type-id: crop-type-id,
      planted-area-hectares: planted-area-hectares,
      planting-date: stacks-block-height,
      expected-harvest-date: expected-harvest,
      actual-harvest-date: none,
      seeds-used-kg: seeds-used-kg,
      water-used-liters: u0,
      fertilizer-type: fertilizer-type,
      pesticide-used: false,
      organic-methods: organic-methods,
      estimated-yield-kg: estimated-yield-kg,
      actual-yield-kg: none,
      harvest-quality: none,
      cycle-status: "planted",
      weather-conditions: ""
    })
    
    ;; Update farmer profile
    (map-set farmer-profiles tx-sender (merge profile {last-activity: stacks-block-height}))
    
    (var-set next-crop-cycle-id (+ cycle-id u1))
    (print {action: "crop-cycle-started", cycle-id: cycle-id, farmer: tx-sender, crop-type-id: crop-type-id})
    (ok cycle-id)
  )
)

;; Harvest recording
(define-public (record-harvest (cycle-id uint) (actual-yield-kg uint) (harvest-quality uint) (water-used-liters uint))
  (let (
    (cycle (unwrap! (map-get? crop-cycles cycle-id) err-not-found))
    (profile (get-or-create-profile tx-sender))
    (yield-efficiency (/ (* actual-yield-kg u100) (get estimated-yield-kg cycle)))
  )
    (asserts! (is-eq tx-sender (get farmer cycle)) err-unauthorized)
    (asserts! (>= stacks-block-height (get expected-harvest-date cycle)) err-harvest-not-ready)
    (asserts! (and (>= harvest-quality u1) (<= harvest-quality u10)) err-invalid-input)
    (asserts! (> actual-yield-kg u0) err-invalid-input)
    
    ;; Update crop cycle
    (map-set crop-cycles cycle-id
      (merge cycle {
        actual-harvest-date: (some stacks-block-height),
        actual-yield-kg: (some actual-yield-kg),
        harvest-quality: (some harvest-quality),
        water-used-liters: water-used-liters,
        cycle-status: "harvested"
      })
    )
    
    ;; Update farmer profile
    (map-set farmer-profiles tx-sender
      (merge profile {
        total-harvests: (+ (get total-harvests profile) u1),
        total-yield-kg: (+ (get total-yield-kg profile) actual-yield-kg),
        last-activity: stacks-block-height
      })
    )
    
    ;; Award harvest reward
    (try! (mint-tokens tx-sender reward-crop-harvest))
    
    ;; Award excellence bonus for high efficiency
    (if (>= yield-efficiency u120) ;; 20% above estimate
      (begin
        (try! (mint-tokens tx-sender reward-yield-excellence))
        true
      )
      true
    )
    
    ;; Award organic bonus
    (if (get organic-methods cycle)
      (begin
        (try! (mint-tokens tx-sender reward-sustainable-practice))
        true
      )
      true
    )
    
    (print {action: "harvest-recorded", cycle-id: cycle-id, farmer: tx-sender, yield-kg: actual-yield-kg})
    (ok true)
  )
)

;; Sustainability practice tracking
(define-public (register-sustainability-practice (practice-type (string-ascii 32)) (practice-name (string-ascii 128))
                                                 (impact-score uint) (annual-savings uint) (evidence-hash (optional (buff 32))))
  (let (
    (profile (get-or-create-profile tx-sender))
  )
    (asserts! (> (len practice-type) u0) err-invalid-input)
    (asserts! (> (len practice-name) u0) err-invalid-input)
    (asserts! (and (>= impact-score u1) (<= impact-score u100)) err-invalid-input)
    
    (map-set sustainability-practices {farmer: tx-sender, practice-type: practice-type} {
      practice-name: practice-name,
      implementation-date: stacks-block-height,
      impact-score: impact-score,
      verified: false,
      verifier: none,
      evidence-hash: evidence-hash,
      annual-savings: annual-savings
    })
    
    ;; Award sustainability reward
    (try! (mint-tokens tx-sender reward-sustainable-practice))
    
    ;; Update farmer sustainability rating
    (let (
      (current-rating (get sustainability-rating profile))
      (new-rating (+ current-rating (/ impact-score u20)))
    )
      (map-set farmer-profiles tx-sender
        (merge profile {
          sustainability-rating: (if (<= new-rating u10) new-rating u10),
          organic-practices-score: (+ (get organic-practices-score profile) (/ impact-score u5)),
          last-activity: stacks-block-height
        })
      )
    )
    
    (print {action: "sustainability-practice-registered", farmer: tx-sender, practice-type: practice-type})
    (ok true)
  )
)

;; Farm inspection system
(define-public (conduct-inspection (farm-id uint) (inspection-type (string-ascii 32)) 
                                  (compliance-score uint) (findings (string-ascii 500))
                                  (recommendations (string-ascii 500)))
  (let (
    (farm (unwrap! (map-get? farms farm-id) err-not-found))
    (inspection-id (var-get next-inspection-id))
    (inspector-profile (get-or-create-profile tx-sender))
  )
    (asserts! (not (is-eq tx-sender (get owner farm))) err-unauthorized)
    (asserts! (>= (get community-reputation inspector-profile) u150) err-unauthorized)
    (asserts! (and (>= compliance-score u1) (<= compliance-score u100)) err-invalid-input)
    (asserts! (> (len findings) u0) err-invalid-input)
    
    (map-set farm-inspections inspection-id {
      farm-id: farm-id,
      inspector: tx-sender,
      inspection-date: stacks-block-height,
      inspection-type: inspection-type,
      compliance-score: compliance-score,
      findings: findings,
      recommendations: recommendations,
      photos-hash: none,
      verified: false,
      follow-up-required: (< compliance-score u80)
    })
    
    ;; Award inspection reward
    (try! (mint-tokens tx-sender reward-community-inspection))
    
    ;; Update inspector reputation
    (map-set farmer-profiles tx-sender
      (merge inspector-profile {
        community-reputation: (+ (get community-reputation inspector-profile) u10),
        last-activity: stacks-block-height
      })
    )
    
    ;; Update farm organic certification if applicable
    (if (and (is-eq inspection-type "organic") (>= compliance-score u90))
      (map-set farms farm-id
        (merge farm {
          organic-certified: true,
          certification-date: (some stacks-block-height)
        }))
      true
    )
    
    (var-set next-inspection-id (+ inspection-id u1))
    (print {action: "inspection-conducted", inspection-id: inspection-id, farm-id: farm-id, score: compliance-score})
    (ok inspection-id)
  )
)

;; Weather data reporting
(define-public (report-weather (farm-id uint) (temperature-avg uint) (rainfall-mm uint) 
                              (humidity-percent uint) (wind-speed-kmh uint))
  (let (
    (farm (unwrap! (map-get? farms farm-id) err-not-found))
    (today (/ stacks-block-height u144)) ;; Simplified daily grouping
    (profile (get-or-create-profile tx-sender))
  )
    (asserts! (<= temperature-avg u50) err-invalid-input) ;; Max 50C
    (asserts! (<= rainfall-mm u500) err-invalid-input) ;; Max 500mm per day
    (asserts! (<= humidity-percent u100) err-invalid-input)
    (asserts! (<= wind-speed-kmh u200) err-invalid-input) ;; Max 200 km/h
    
    (map-set weather-reports {farm-id: farm-id, date: today} {
      temperature-avg: temperature-avg,
      rainfall-mm: rainfall-mm,
      humidity-percent: humidity-percent,
      wind-speed-kmh: wind-speed-kmh,
      reported-by: tx-sender,
      verified: false
    })
    
    ;; Small reward for weather reporting
    (try! (mint-tokens tx-sender u10000000)) ;; 10 CAT
    
    ;; Update profile
    (map-set farmer-profiles tx-sender
      (merge profile {
        community-reputation: (+ (get community-reputation profile) u2),
        last-activity: stacks-block-height
      })
    )
    
    (print {action: "weather-reported", farm-id: farm-id, reporter: tx-sender})
    (ok true)
  )
)

;; Knowledge sharing
(define-public (share-farming-tip (title (string-ascii 128)) (content (string-ascii 1000))
                                 (crop-type-id (optional uint)) (difficulty-level uint)
                                 (seasonal-relevance (string-ascii 32)))
  (let (
    (tip-id (var-get next-inspection-id)) ;; Reuse counter
    (profile (get-or-create-profile tx-sender))
  )
    (asserts! (> (len title) u0) err-invalid-input)
    (asserts! (> (len content) u0) err-invalid-input)
    (asserts! (and (>= difficulty-level u1) (<= difficulty-level u5)) err-invalid-input)
    
    (map-set farming-tips tip-id {
      author: tx-sender,
      title: title,
      content: content,
      crop-type-id: crop-type-id,
      difficulty-level: difficulty-level,
      effectiveness-rating: u50,
      votes-count: u0,
      publication-date: stacks-block-height,
      seasonal-relevance: seasonal-relevance
    })
    
    ;; Small reward for knowledge sharing
    (try! (mint-tokens tx-sender u50000000)) ;; 50 CAT
    
    ;; Update profile reputation
    (map-set farmer-profiles tx-sender
      (merge profile {
        community-reputation: (+ (get community-reputation profile) u5),
        last-activity: stacks-block-height
      })
    )
    
    (var-set next-inspection-id (+ tip-id u1))
    (print {action: "farming-tip-shared", tip-id: tip-id, author: tx-sender})
    (ok tip-id)
  )
)

;; Read-only functions
(define-read-only (get-farmer-profile (farmer principal))
  (map-get? farmer-profiles farmer)
)

(define-read-only (get-farm (farm-id uint))
  (map-get? farms farm-id)
)

(define-read-only (get-crop-type (crop-type-id uint))
  (map-get? crop-types crop-type-id)
)

(define-read-only (get-crop-cycle (cycle-id uint))
  (map-get? crop-cycles cycle-id)
)

(define-read-only (get-sustainability-practice (farmer principal) (practice-type (string-ascii 32)))
  (map-get? sustainability-practices {farmer: farmer, practice-type: practice-type})
)

(define-read-only (get-farm-inspection (inspection-id uint))
  (map-get? farm-inspections inspection-id)
)

(define-read-only (get-weather-report (farm-id uint) (date uint))
  (map-get? weather-reports {farm-id: farm-id, date: date})
)

(define-read-only (get-farming-tip (tip-id uint))
  (map-get? farming-tips tip-id)
)

;; Admin functions
(define-public (verify-crop-type (crop-type-id uint))
  (let (
    (crop-type (unwrap! (map-get? crop-types crop-type-id) err-not-found))
  )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (map-set crop-types crop-type-id (merge crop-type {verified: true}))
    (print {action: "crop-type-verified", crop-type-id: crop-type-id})
    (ok true)
  )
)

(define-public (set-platform-fee-rate (new-rate uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= new-rate u1000) err-invalid-input) ;; Max 10%
    (var-set platform-fee-rate new-rate)
    (ok true)
  )
)

(define-public (update-username (new-username (string-ascii 32)))
  (let (
    (profile (get-or-create-profile tx-sender))
  )
    (asserts! (> (len new-username) u0) err-invalid-input)
    (map-set farmer-profiles tx-sender (merge profile {username: new-username}))
    (print {action: "username-updated", farmer: tx-sender, username: new-username})
    (ok true)
  )
)

(define-public (award-organic-certification (farmer principal))
  (let (
    (profile (get-or-create-profile farmer))
  )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (>= (get organic-practices-score profile) u80) err-unauthorized)
    
    ;; Award organic certification reward
    (try! (mint-tokens farmer reward-organic-certification))
    
    ;; Update farmer profile
    (map-set farmer-profiles farmer
      (merge profile {
        community-reputation: (+ (get community-reputation profile) u50),
        sustainability-rating: u10
      })
    )
    
    (print {action: "organic-certification-awarded", farmer: farmer})
    (ok true)
  )
)