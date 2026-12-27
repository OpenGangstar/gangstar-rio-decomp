/* _ZNK7Vehicle10isAirborneEv
 * Vehicle::isAirborne() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14780
 * Address: 0x00629170  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 14780
 * Status: analysis listing
 */

00629170 <_ZNK7Vehicle10isAirborneEv>:
  629170:	e590c2dc 	ldr	ip, [r0, #732]
  629174:	e35c0000 	cmp	ip, #0	; 0x0
  629178:	da00000b 	ble	6291ac <_ZNK7Vehicle10isAirborneEv+0x3c>
  62917c:	e59022e0 	ldr	r2, [r0, #736]
  629180:	e5d23034 	ldrb	r3, [r2, #52]
  629184:	e3530000 	cmp	r3, #0	; 0x0
  629188:	0a000003 	beq	62919c <_ZNK7Vehicle10isAirborneEv+0x2c>
  62918c:	ea000008 	b	6291b4 <_ZNK7Vehicle10isAirborneEv+0x44>
  629190:	e5d21034 	ldrb	r1, [r2, #52]
  629194:	e3510000 	cmp	r1, #0	; 0x0
  629198:	1a000005 	bne	6291b4 <_ZNK7Vehicle10isAirborneEv+0x44>
  62919c:	e2833001 	add	r3, r3, #1	; 0x1
  6291a0:	e2822050 	add	r2, r2, #80	; 0x50
  6291a4:	e153000c 	cmp	r3, ip
  6291a8:	1afffff8 	bne	629190 <_ZNK7Vehicle10isAirborneEv+0x20>
  6291ac:	e3a00001 	mov	r0, #1	; 0x1
  6291b0:	e12fff1e 	bx	lr
  6291b4:	e3a00000 	mov	r0, #0	; 0x0
  6291b8:	e12fff1e 	bx	lr
