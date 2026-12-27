/* _ZNK7Vehicle13hasAWheelDownEv
 * Vehicle::hasAWheelDown() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6974
 * Address: 0x0062920c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6974
 * Status: analysis listing
 */

0062920c <_ZNK7Vehicle13hasAWheelDownEv>:
  62920c:	e590c2dc 	ldr	ip, [r0, #732]
  629210:	e35c0000 	cmp	ip, #0	; 0x0
  629214:	da00000b 	ble	629248 <_ZNK7Vehicle13hasAWheelDownEv+0x3c>
  629218:	e59022e0 	ldr	r2, [r0, #736]
  62921c:	e5d23034 	ldrb	r3, [r2, #52]
  629220:	e3530000 	cmp	r3, #0	; 0x0
  629224:	0a000003 	beq	629238 <_ZNK7Vehicle13hasAWheelDownEv+0x2c>
  629228:	ea000008 	b	629250 <_ZNK7Vehicle13hasAWheelDownEv+0x44>
  62922c:	e5d21034 	ldrb	r1, [r2, #52]
  629230:	e3510000 	cmp	r1, #0	; 0x0
  629234:	1a000005 	bne	629250 <_ZNK7Vehicle13hasAWheelDownEv+0x44>
  629238:	e2833001 	add	r3, r3, #1	; 0x1
  62923c:	e2822050 	add	r2, r2, #80	; 0x50
  629240:	e153000c 	cmp	r3, ip
  629244:	1afffff8 	bne	62922c <_ZNK7Vehicle13hasAWheelDownEv+0x20>
  629248:	e3a00000 	mov	r0, #0	; 0x0
  62924c:	e12fff1e 	bx	lr
  629250:	e3a00001 	mov	r0, #1	; 0x1
  629254:	e12fff1e 	bx	lr
