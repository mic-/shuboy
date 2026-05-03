! event.s
! shuboy event handling
! sh2 assembly version
! /mic 2009

.global _event_init
.global _event_add
.global _event_get

.section .data

! ###########################################################################################################

.include "shuboy.inc"

! ###########################################################################################################


_event_init:
	mov.l	_num_events,r0
	mov	#0,r1
	mov.l	r1,@r0
	mov.l	_events,r1
	mov	#EVENT_NULL,r2
	mov	#0,r3
	mov	#12,r4
_ei_clear_event_list:
	mov.w	r3,@r1
	add	#2,r1
	mov.w	r2,@r1
	dt	r4
	bf/s	_ei_clear_event_list
	add	#2,r1
	rts
	nop
	

_event_add:
	rts
	nop



_event_get:
	rts
	nop
	

.align 2
events:
	.long 0,0,0,0,0,0,0,0,0,0,0,0
num_events:
	.long 0
_events:
	.long events
_num_events:
	.long num_events
	