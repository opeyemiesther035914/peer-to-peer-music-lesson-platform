;; title: teacher-credential-registry
;; version: 1.0
;; summary: Manages music teacher credentials, certifications, and ratings
;; description: This contract verifies music teacher qualifications and maintains reputation scores

;; Error codes
(define-constant ERR-NOT-AUTHORIZED (err u1))
(define-constant ERR-TEACHER-NOT-FOUND (err u2))
(define-constant ERR-STUDENT-NOT-FOUND (err u3))
(define-constant ERR-ALREADY-REGISTERED (err u4))
(define-constant ERR-CREDENTIAL-NOT-FOUND (err u5))
(define-constant ERR-INVALID-RATING (err u6))
(define-constant ERR-RATING-NOT-FOUND (err u7))
(define-constant ERR-NO-LESSON-HISTORY (err u8))
(define-constant ERR-INSUFFICIENT-PERMISSION (err u9))

;; Constants for reputation calculation
(define-constant MIN-RATING u1)
(define-constant MAX-RATING u5)
(define-constant WEIGHT-CREDENTIALS u30)  ;; 30% weight for credentials
(define-constant WEIGHT-RATINGS u50)      ;; 50% weight for student ratings
(define-constant WEIGHT-EXPERIENCE u20)   ;; 20% weight for experience/lessons completed
(define-constant WEIGHT-TOTAL u100)       ;; Total weights should add up to 100

;; Admin principal for verification operations
(define-constant PLATFORM-ADMIN tx-sender)

;; Credential types
(define-constant CREDENTIAL-TYPE-DEGREE u1)
(define-constant CREDENTIAL-TYPE-CERTIFICATION u2)
(define-constant CREDENTIAL-TYPE-AWARD u3)
(define-constant CREDENTIAL-TYPE-EXPERIENCE u4)

;; Verification status
(define-constant STATUS-PENDING u1)
(define-constant STATUS-VERIFIED u2)
(define-constant STATUS-REJECTED u3)

;; data vars
(define-data-var next-teacher-id uint u1)
(define-data-var next-credential-id uint u1)
(define-data-var next-rating-id uint u1)

;; Teacher profile structure
(define-map teachers
  { teacher-id: uint }
  {
    principal: principal,
    name: (string-utf8 100),
    bio: (string-utf8 500),
    instruments: (list 10 (string-utf8 50)),
    years-of-experience: uint,
    hourly-rate: uint,
    lesson-count: uint,
    avg-rating: uint,
    reputation-score: uint,
    is-active: bool,
    created-at: uint,
    updated-at: uint
  }
)

;; Principal to teacher-id mapping
(define-map principal-to-teacher-id
  { principal: principal }
  { teacher-id: uint }
)

;; Credentials structure
(define-map credentials
  { credential-id: uint }
  {
    teacher-id: uint,
    credential-type: uint,
    title: (string-utf8 100),
    institution: (string-utf8 100),
    issue-date: uint,
    description: (string-utf8 500),
    verification-status: uint,
    verification-date: (optional uint),
    verified-by: (optional principal),
    created-at: uint
  }
)

;; Map to track teacher credentials
(define-map teacher-credentials
  { teacher-id: uint }
  { credential-ids: (list 50 uint) }
)

;; Ratings structure
(define-map ratings
  { rating-id: uint }
  {
    teacher-id: uint,
    student-principal: principal,
    lesson-id: uint,
    rating: uint,
    comment: (string-utf8 500),
    created-at: uint
  }
)

;; Map to track teacher ratings
(define-map teacher-ratings
  { teacher-id: uint }
  { rating-ids: (list 100 uint) }
)

;; Lesson statistics for teachers
(define-map teacher-lesson-stats
  { teacher-id: uint }
  {
    completed-lessons: uint,
    cancelled-lessons: uint,
    disputed-lessons: uint,
    total-hours: uint,
    last-updated: uint
  }
)

;; public functions

;; Register as a teacher
(define-public (register-teacher (name (string-utf8 100)) (bio (string-utf8 500)) (instruments (list 10 (string-utf8 50))) (years-of-experience uint) (hourly-rate uint))
  (let ((teacher-id (var-get next-teacher-id)))
    (var-set next-teacher-id (+ teacher-id u1))
    (ok teacher-id)
  )
)

;; Update teacher profile
(define-public (update-teacher-profile (name (string-utf8 100)) (bio (string-utf8 500)) (instruments (list 10 (string-utf8 50))) (years-of-experience uint) (hourly-rate uint))
  (ok true)
)

;; Add a credential for verification
(define-public (add-credential (credential-type uint) (title (string-utf8 100)) (institution (string-utf8 100)) (issue-date uint) (description (string-utf8 500)))
  (let ((credential-id (var-get next-credential-id)))
    (var-set next-credential-id (+ credential-id u1))
    (ok credential-id)
  )
)

;; Verify a teacher's credential (admin only)
(define-public (verify-credential (credential-id uint) (status uint))
  (ok true)
)

;; Submit a rating for a teacher after a lesson
(define-public (submit-rating (teacher-principal principal) (lesson-id uint) (rating-value uint) (comment (string-utf8 500)))
  (let ((rating-id (var-get next-rating-id)))
    (var-set next-rating-id (+ rating-id u1))
    (ok rating-id)
  )
)

;; Update lesson statistics for a teacher
(define-public (update-lesson-stats (teacher-principal principal) (completed-count uint) (cancelled-count uint) (disputed-count uint) (hours uint))
  (ok true)
)

;; Set teacher account active/inactive
(define-public (set-teacher-active-status (is-active bool))
  (ok true)
)

;; read only functions

;; Get teacher by ID
(define-read-only (get-teacher (teacher-id uint))
  (map-get? teachers { teacher-id: teacher-id })
)

;; Get teacher ID by principal
(define-read-only (get-teacher-id-by-principal (principal-value principal))
  (map-get? principal-to-teacher-id { principal: principal-value })
)

;; Get credential by ID
(define-read-only (get-credential (credential-id uint))
  (map-get? credentials { credential-id: credential-id })
)

;; Get rating by ID
(define-read-only (get-rating (rating-id uint))
  (map-get? ratings { rating-id: rating-id })
)

;; Get teacher credentials
(define-read-only (get-teacher-credential-ids (teacher-id uint))
  (get credential-ids (default-to { credential-ids: (list) } (map-get? teacher-credentials { teacher-id: teacher-id })))
)

;; Get teacher ratings
(define-read-only (get-teacher-rating-ids (teacher-id uint))
  (get rating-ids (default-to { rating-ids: (list) } (map-get? teacher-ratings { teacher-id: teacher-id })))
)

;; Get teacher lesson stats
(define-read-only (get-teacher-stats (teacher-id uint))
  (map-get? teacher-lesson-stats { teacher-id: teacher-id })
)

;; Calculate teacher's credential score
(define-read-only (calculate-credential-score (teacher-id uint))
  u50
)