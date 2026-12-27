/* _ZNK7Vehicle20isCompletelyGroundedEv
 * Vehicle::isCompletelyGrounded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31497
 * Address: 0x006291bc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31497
 * Status: analysis listing
 */

006291bc <_ZNK7Vehicle20isCompletelyGroundedEv>:
  6291bc:	e590c2dc 	ldr	ip, [r0, #732]
  6291c0:	e35c0000 	cmp	ip, #0	; 0x0
  6291c4:	da00000c 	ble	6291fc <_ZNK7Vehicle20isCompletelyGroundedEv+0x40>
  6291c8:	e59022e0 	ldr	r2, [r0, #736]
  6291cc:	e5d23034 	ldrb	r3, [r2, #52]
  6291d0:	e3530000 	cmp	r3, #0	; 0x0
  6291d4:	13a03000 	movne	r3, #0	; 0x0
  6291d8:	1a000003 	bne	6291ec <_ZNK7Vehicle20isCompletelyGroundedEv+0x30>
  6291dc:	ea000008 	b	629204 <_ZNK7Vehicle20isCompletelyGroundedEv+0x48>
  6291e0:	e5d21034 	ldrb	r1, [r2, #52]
  6291e4:	e3510000 	cmp	r1, #0	; 0x0
  6291e8:	0a000005 	beq	629204 <_ZNK7Vehicle20isCompletelyGroundedEv+0x48>
  6291ec:	e2833001 	add	r3, r3, #1	; 0x1
  6291f0:	e2822050 	add	r2, r2, #80	; 0x50
  6291f4:	e153000c 	cmp	r3, ip
  6291f8:	1afffff8 	bne	6291e0 <_ZNK7Vehicle20isCompletelyGroundedEv+0x24>
  6291fc:	e3a00001 	mov	r0, #1	; 0x1
  629200:	e12fff1e 	bx	lr
  629204:	e3a00000 	mov	r0, #0	; 0x0
  629208:	e12fff1e 	bx	lr
