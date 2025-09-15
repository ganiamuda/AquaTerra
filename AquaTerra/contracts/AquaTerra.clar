;; AquaTerra - Deep Ocean Mining Colony DeFi Ecosystem (Security Enhanced)
;; Underwater-themed DeFi ecosystem with reef cultivation, pearl harvesting, and maritime governance

;; Constants
(define-constant ocean-commander tx-sender)
(define-constant ERR-NOT-COMMANDER (err u4000))
(define-constant ERR-INVALID-REEF (err u4001))
(define-constant ERR-INVALID-DEPTH-LEVEL (err u4002))
(define-constant ERR-INSUFFICIENT-CURRENT (err u4003))
(define-constant ERR-DIVE-LOCKED (err u4004))
(define-constant ERR-NO-CORAL (err u4005))
(define-constant ERR-SURFACE-BREACH (err u4006))
(define-constant ERR-KRAKEN-ATTACK (err u4007))
(define-constant ERR-INVALID-PROTECTION-DURATION (err u4008))
(define-constant ERR-INVALID-VOYAGE-DURATION (err u4009))
(define-constant ERR-VOYAGE-CHARTER-TOO-LONG (err u4010))
(define-constant ERR-PROTECTION-TOO-LONG (err u4011))

;; Security bounds
(define-constant MAX-PROTECTION-DURATION u144000) ;; ~100 days in blocks
(define-constant MAX-VOYAGE-DURATION u1440000)    ;; ~1000 days in blocks  
(define-constant MIN-VOYAGE-DURATION u1440)       ;; 1 day minimum
(define-constant MAX-REEF-SIZE u100000000000)     ;; 1M STX maximum per reef

;; Define ocean token
(define-fungible-token PEARL-ESSENCE)

;; Ocean Status
(define-data-var kraken-threat bool false)
(define-data-var storm-warning bool false)

;; Aquatic Ecosystem Configuration
(define-data-var tidal-pool uint u0)
(define-data-var base-flow-rate uint u500) ;; 5% base current rate
(define-data-var depth-bonus uint u100) ;; 1% bonus for deeper reefs
(define-data-var minimum-seedcoral uint u1000000) ;; Minimum cultivation cost
(define-data-var tide-cycle uint u1440) ;; 24 hour tidal cycle in blocks

;; Maritime Council
(define-map DeepProposals
    uint  ;; proposal-id
    {
        fleet-admiral: principal,
        voyage-charter: (string-utf8 256),
        departure-block: uint,
        voyage-end: uint,
        executed: bool,
        support-crews: uint,
        oppose-crews: uint,
        required-treasure: uint
    }
)

(define-data-var expedition-count uint u0)

;; Enhanced Aquatic Data
(define-map MarinerProfiles
    principal
    {
        total-experience: uint,
        ocean-affinity: uint,
        diving-mastery: uint,
        last-surfaced: uint,
        current-depth: uint,
        pearl-vault: uint,
        fleet-command: uint,
        depth-tier: uint,
        pressure-resistance: uint
    }
)

(define-map CoralReefs
    principal
    {
        reef-size: uint,
        cultivated-block: uint,
        last-feeding: uint,
        protection-duration: uint,
        tide-start: (optional uint),
        bio-luminescence: uint
    }
)

(define-map DepthZones
    uint  ;; depth tier
    {
        minimum-depth: uint,
        pressure-multiplier: uint,
        ocean-currents: (list 10 bool)
    }
)

;; Input validation functions
(define-private (validate-protection-duration (duration uint))
    (and 
        (> duration u0)
        (<= duration MAX-PROTECTION-DURATION)
    )
)

(define-private (validate-voyage-duration (duration uint))
    (and
        (>= duration MIN-VOYAGE-DURATION)
        (<= duration MAX-VOYAGE-DURATION)
    )
)

(define-private (validate-reef-size (size uint))
    (and
        (>= size (var-get minimum-seedcoral))
        (<= size MAX-REEF-SIZE)
    )
)

(define-private (validate-voyage-charter (charter (string-utf8 256)))
    ;; Check that charter is not empty and has reasonable length
    (let ((charter-len (len charter)))
        (and 
            (> charter-len u0)
            (<= charter-len u256)
        )
    )
)

;; Initialize underwater sanctuary
(define-public (awaken-ocean-depths)
    (begin
        (asserts! (is-eq tx-sender ocean-commander) ERR-NOT-COMMANDER)
        
        ;; Set up depth zones
        (map-set DepthZones u1 
            {
                minimum-depth: u1000000,  ;; Shallow waters
                pressure-multiplier: u100,
                ocean-currents: (list true false false false false false false false false false)
            })
        (map-set DepthZones u2
            {
                minimum-depth: u5000000,  ;; Mid depths
                pressure-multiplier: u150,
                ocean-currents: (list true true true false false false false false false false)
            })
        (map-set DepthZones u3
            {
                minimum-depth: u10000000, ;; Abyssal zone
                pressure-multiplier: u200,
                ocean-currents: (list true true true true true false false false false false)
            })
        (ok true)
    )
)

;; Enhanced Aquatic Functions

;; Cultivate coral reef with protective barriers (SECURITY ENHANCED)
(define-public (cultivate-coral-reef (reef-size uint) (protection-duration uint))
    (let
        (
            (current-profile (default-to 
                {
                    total-experience: u0,
                    ocean-affinity: u0,
                    diving-mastery: u0,
                    last-surfaced: u0,
                    current-depth: u0,
                    pearl-vault: u0,
                    fleet-command: u0,
                    depth-tier: u0,
                    pressure-resistance: u100
                }
                (map-get? MarinerProfiles tx-sender)))
        )
        ;; SECURITY: Validate all inputs
        (asserts! (validate-reef-size reef-size) ERR-SURFACE-BREACH)
        (asserts! (validate-protection-duration protection-duration) ERR-INVALID-PROTECTION-DURATION)
        (asserts! (not (var-get kraken-threat)) ERR-KRAKEN-ATTACK)
        
        ;; Transfer STX to ocean floor
        (try! (stx-transfer? reef-size tx-sender (as-contract tx-sender)))
        
        ;; Calculate depth zone and pressure resistance
        (let
            (
                (new-total-depth (+ (get current-depth current-profile) reef-size))
                (zone-info (get-depth-zone-info new-total-depth))
                ;; SECURITY: Use validated protection-duration
                (barrier-multiplier (calculate-barrier-multiplier protection-duration))
            )
            
            ;; Update coral reef
            (map-set CoralReefs
                tx-sender
                {
                    reef-size: reef-size,
                    cultivated-block: stacks-block-height,
                    last-feeding: stacks-block-height,
                    ;; SECURITY: Store validated protection-duration
                    protection-duration: protection-duration,
                    tide-start: none,
                    bio-luminescence: u0
                }
            )
            
            ;; Update mariner profile with new zone info
            (map-set MarinerProfiles
                tx-sender
                (merge current-profile
                    {
                        current-depth: new-total-depth,
                        depth-tier: (get zone-level zone-info),
                        pressure-resistance: (* (get pressure-multiplier zone-info) barrier-multiplier)
                    }
                )
            )
            
            ;; Update tidal pool
            (var-set tidal-pool (+ (var-get tidal-pool) reef-size))
            (ok true)
        )
    )
)

;; Get depth zone info based on reef depth
(define-private (get-depth-zone-info (depth uint))
    (if (>= depth u10000000)
        {zone-level: u3, pressure-multiplier: u200}
        (if (>= depth u5000000)
            {zone-level: u2, pressure-multiplier: u150}
            {zone-level: u1, pressure-multiplier: u100}
        )
    )
)

;; Calculate barrier protection multiplier (SECURITY ENHANCED)
(define-private (calculate-barrier-multiplier (protection-duration uint))
    ;; Input should already be validated, but add defensive check
    (if (<= protection-duration MAX-PROTECTION-DURATION)
        (if (>= protection-duration u8640)     ;; Ancient barriers
            u150                               ;; 1.5x pressure multiplier
            (if (>= protection-duration u4320) ;; Sacred barriers
                u125                           ;; 1.25x pressure multiplier
                u100                           ;; 1x pressure multiplier (no barriers)
            )
        )
        u100 ;; Default to no bonus if somehow invalid duration passed
    )
)

;; Begin tidal diving for harvest
(define-public (begin-tidal-dive (depth uint))
    (let
        (
            (coral-reef (unwrap! (map-get? CoralReefs tx-sender) ERR-NO-CORAL))
            (current-depth (get reef-size coral-reef))
        )
        (asserts! (>= current-depth depth) ERR-INSUFFICIENT-CURRENT)
        (asserts! (is-none (get tide-start coral-reef)) ERR-DIVE-LOCKED)
        
        ;; Update coral reef with tidal dive
        (map-set CoralReefs
            tx-sender
            (merge coral-reef
                {
                    tide-start: (some stacks-block-height)
                }
            )
        )
        (ok true)
    )
)

;; Complete harvest after tidal cycle
(define-public (complete-pearl-harvest)
    (let
        (
            (coral-reef (unwrap! (map-get? CoralReefs tx-sender) ERR-NO-CORAL))
            (tide-start (unwrap! (get tide-start coral-reef) ERR-NOT-COMMANDER))
        )
        (asserts! (>= (- stacks-block-height tide-start) (var-get tide-cycle)) ERR-DIVE-LOCKED)

        ;; Transfer STX back to mariner
        (try! (as-contract (stx-transfer? (get reef-size coral-reef) tx-sender tx-sender)))
        
        ;; Clear coral reef
        (map-delete CoralReefs tx-sender)
        
        (ok true)
    )
)

;; Enhanced bio-luminescence calculation with pressure resistance
(define-private (calculate-bio-luminescence (mariner principal) (blocks uint))
    (let
        (
            (coral-reef (unwrap! (map-get? CoralReefs mariner) u0))
            (mariner-profile (unwrap! (map-get? MarinerProfiles mariner) u0))
            (reef-size (get reef-size coral-reef))
            (base-rate (var-get base-flow-rate))
            (resistance (get pressure-resistance mariner-profile))
        )
        (/ (* (* (* reef-size base-rate) resistance) blocks) u14400000)
    )
)

;; Maritime Council Functions

;; Create voyage charter (SECURITY ENHANCED)
(define-public (create-voyage-charter (voyage-charter (string-utf8 256)) (voyage-moons uint))
    (let
        (
            (mariner-profile (unwrap! (map-get? MarinerProfiles tx-sender) ERR-NOT-COMMANDER))
            (proposal-id (+ (var-get expedition-count) u1))
            ;; SECURITY: Calculate safe voyage end block
            (safe-voyage-end (+ stacks-block-height voyage-moons))
        )
        ;; SECURITY: Validate all inputs
        (asserts! (validate-voyage-charter voyage-charter) ERR-VOYAGE-CHARTER-TOO-LONG)
        (asserts! (validate-voyage-duration voyage-moons) ERR-INVALID-VOYAGE-DURATION)
        (asserts! (>= (get fleet-command mariner-profile) u1000000) ERR-NOT-COMMANDER)
        
        ;; SECURITY: Check for overflow in voyage-end calculation
        (asserts! (> safe-voyage-end stacks-block-height) ERR-INVALID-VOYAGE-DURATION)
        
        (map-set DeepProposals proposal-id
            {
                fleet-admiral: tx-sender,
                ;; SECURITY: Store validated voyage-charter
                voyage-charter: voyage-charter,
                departure-block: stacks-block-height,
                ;; SECURITY: Use safely calculated voyage-end
                voyage-end: safe-voyage-end,
                executed: false,
                support-crews: u0,
                oppose-crews: u0,
                required-treasure: u1000000
            }
        )
        
        (var-set expedition-count proposal-id)
        (ok proposal-id)
    )
)

;; Vote on voyage charter
(define-public (cast-crew-vote (proposal-id uint) (support-voyage bool))
    (let
        (
            (proposal (unwrap! (map-get? DeepProposals proposal-id) ERR-INVALID-REEF))
            (mariner-profile (unwrap! (map-get? MarinerProfiles tx-sender) ERR-NOT-COMMANDER))
            (current-command (get fleet-command mariner-profile))
        )
        (asserts! (<= stacks-block-height (get voyage-end proposal)) ERR-NOT-COMMANDER)

        (map-set DeepProposals proposal-id
            (merge proposal
                {
                    support-crews: (if support-voyage (+ (get support-crews proposal) current-command) (get support-crews proposal)),
                    oppose-crews: (if support-voyage (get oppose-crews proposal) (+ (get oppose-crews proposal) current-command))
                }
            )
        )
        (ok true)
    )
)

;; Emergency Functions

;; Summon kraken threat
(define-public (summon-kraken-threat)
    (begin
        (asserts! (is-eq tx-sender ocean-commander) ERR-NOT-COMMANDER)
        (var-set kraken-threat true)
        (ok true)
    )
)

;; Banish kraken threat
(define-public (banish-kraken-threat)
    (begin
        (asserts! (is-eq tx-sender ocean-commander) ERR-NOT-COMMANDER)
        (var-set kraken-threat false)
        (ok true)
    )
)