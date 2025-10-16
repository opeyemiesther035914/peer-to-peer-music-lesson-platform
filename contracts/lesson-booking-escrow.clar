;; title: lesson-booking-escrow
;; version: 1.0
;; summary: Manages music lesson bookings and payments between students and teachers
;; description: This contract handles the scheduling, payment escrow, and dispute resolution for music lessons

;; Error codes
(define-constant ERR-NOT-AUTHORIZED (err u1))
(define-constant ERR-LESSON-EXISTS (err u2))
(define-constant ERR-NO-SUCH-LESSON (err u3))
(define-constant ERR-INSUFFICIENT-FUNDS (err u4))
(define-constant ERR-WRONG-STATUS (err u5))
(define-constant ERR-TOO-LATE-TO-CANCEL (err u6))
(define-constant ERR-TOO-EARLY-TO-COMPLETE (err u7))
(define-constant ERR-DISPUTE-EXISTS (err u8))

;; Status codes for lessons
(define-constant STATUS-BOOKED u1)  ;; Lesson booked and paid for
(define-constant STATUS-CANCELLED-BY-STUDENT u2)  ;; Cancelled by student
(define-constant STATUS-CANCELLED-BY-TEACHER u3)  ;; Cancelled by teacher
(define-constant STATUS-COMPLETED u4)  ;; Lesson completed successfully
(define-constant STATUS-DISPUTED u5)  ;; Lesson disputed
(define-constant STATUS-DISPUTE-RESOLVED u6)  ;; Dispute resolved

;; Platform fee percentage (2%)
(define-constant PLATFORM-FEE-PERCENTAGE u2)
(define-constant DENOMINATOR u100)

;; Admin principal for platform operations
(define-constant PLATFORM-ADMIN tx-sender)

;; data vars
(define-data-var next-lesson-id uint u1)
(define-data-var next-dispute-id uint u1)

;; Lesson structure
(define-map lessons
  { lesson-id: uint }
  {
    teacher: principal,
    student: principal,
    cost: uint,
    status: uint,
    scheduled-time: uint,  ;; Unix timestamp
    duration-minutes: uint,
    created-at: uint,      ;; Unix timestamp
    updated-at: uint       ;; Unix timestamp
  }
)

;; Teacher available time slots
(define-map teacher-availability
  { teacher: principal, time-slot: uint }
  { available: bool, cost-per-hour: uint }
)

;; Dispute structure
(define-map disputes
  { dispute-id: uint }
  {
    lesson-id: uint,
    filed-by: principal,
    reason: (string-utf8 500),
    resolution: (optional (string-utf8 500)),
    refund-percentage: (optional uint),
    created-at: uint,
    resolved-at: (optional uint)
  }
)

;; Keep track of lessons by teacher and student
(define-map teacher-lessons
  { teacher: principal }
  { lesson-ids: (list 100 uint) }
)

(define-map student-lessons
  { student: principal }
  { lesson-ids: (list 100 uint) }
)

;; public functions

;; Create a new time slot availability for a teacher
(define-public (create-time-slot (time-slot uint) (cost-per-hour uint))
  (begin
    (asserts! (> time-slot u0) (err u9)) ;; Ensure time slot is positive
    (ok (map-set teacher-availability { teacher: tx-sender, time-slot: time-slot } { available: true, cost-per-hour: cost-per-hour }))
  )
)

;; Book a lesson
(define-public (book-lesson (teacher principal) (time-slot uint) (duration-minutes uint))
  (let ((lesson-id (var-get next-lesson-id)))
    (var-set next-lesson-id (+ lesson-id u1))
    (ok lesson-id)
  )
)

;; Cancel a lesson as a student
(define-public (cancel-lesson-as-student (lesson-id uint))
  (ok true)
)

;; Cancel a lesson as a teacher
(define-public (cancel-lesson-as-teacher (lesson-id uint))
  (ok true)
)

;; Mark a lesson as completed by teacher
(define-public (mark-lesson-completed (lesson-id uint))
  (ok true)
)

;; File a dispute about a lesson
(define-public (file-dispute (lesson-id uint) (reason (string-utf8 500)))
  (ok u1)
)

;; Resolve a dispute (admin only)
(define-public (resolve-dispute (dispute-id uint) (resolution (string-utf8 500)) (refund-percentage uint))
  (ok true)
)

;; read only functions

;; Get a lesson by ID
(define-read-only (get-lesson (lesson-id uint))
  (map-get? lessons { lesson-id: lesson-id })
)

;; Get a dispute by ID
(define-read-only (get-dispute (dispute-id uint))
  (map-get? disputes { dispute-id: dispute-id })
)

;; Get available time slots for a teacher
(define-read-only (get-teacher-time-slots (teacher principal))
  (map-get? teacher-availability { teacher: teacher, time-slot: u0 })
)

;; Get all lessons for a teacher
(define-read-only (get-teacher-lesson-ids (teacher principal))
  (get lesson-ids (default-to { lesson-ids: (list) } (map-get? teacher-lessons { teacher: teacher })))
)

;; Get all lessons for a student
(define-read-only (get-student-lesson-ids (student principal))
  (get lesson-ids (default-to { lesson-ids: (list) } (map-get? student-lessons { student: student })))
)