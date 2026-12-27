/* _ZNK7Vehicle14areDoorsClosedEv
 * Vehicle::areDoorsClosed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18377
 * Address: 0x00624af8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18377
 * Status: analysis listing
 */

00624af8 <_ZNK7Vehicle14areDoorsClosedEv>:
  624af8:	e590c7d4 	ldr	ip, [r0, #2004]
  624afc:	e35c0000 	cmp	ip, #0	; 0x0
  624b00:	da00000b 	ble	624b34 <_ZNK7Vehicle14areDoorsClosedEv+0x3c>
  624b04:	e59027e8 	ldr	r2, [r0, #2024]
  624b08:	e5923008 	ldr	r3, [r2, #8]
  624b0c:	e3530000 	cmp	r3, #0	; 0x0
  624b10:	0a000003 	beq	624b24 <_ZNK7Vehicle14areDoorsClosedEv+0x2c>
  624b14:	ea000008 	b	624b3c <_ZNK7Vehicle14areDoorsClosedEv+0x44>
  624b18:	e5921008 	ldr	r1, [r2, #8]
  624b1c:	e3510000 	cmp	r1, #0	; 0x0
  624b20:	1a000005 	bne	624b3c <_ZNK7Vehicle14areDoorsClosedEv+0x44>
  624b24:	e2833001 	add	r3, r3, #1	; 0x1
  624b28:	e282202c 	add	r2, r2, #44	; 0x2c
  624b2c:	e153000c 	cmp	r3, ip
  624b30:	1afffff8 	bne	624b18 <_ZNK7Vehicle14areDoorsClosedEv+0x20>
  624b34:	e3a00001 	mov	r0, #1	; 0x1
  624b38:	e12fff1e 	bx	lr
  624b3c:	e3a00000 	mov	r0, #0	; 0x0
  624b40:	e12fff1e 	bx	lr
