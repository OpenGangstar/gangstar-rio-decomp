/* _ZNK7Vehicle16isSeatAccessibleEi
 * Vehicle::isSeatAccessible(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24188
 * Address: 0x0061fb74  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24188
 * Status: analysis listing
 */

0061fb74 <_ZNK7Vehicle16isSeatAccessibleEi>:
  61fb74:	e3510000 	cmp	r1, #0	; 0x0
  61fb78:	ba000018 	blt	61fbe0 <_ZNK7Vehicle16isSeatAccessibleEi+0x6c>
  61fb7c:	e59037d0 	ldr	r3, [r0, #2000]
  61fb80:	e1510003 	cmp	r1, r3
  61fb84:	aa000015 	bge	61fbe0 <_ZNK7Vehicle16isSeatAccessibleEi+0x6c>
  61fb88:	e0811101 	add	r1, r1, r1, lsl #2
  61fb8c:	e59037dc 	ldr	r3, [r0, #2012]
  61fb90:	e0832101 	add	r2, r3, r1, lsl #2
  61fb94:	e592200c 	ldr	r2, [r2, #12]
  61fb98:	e3520000 	cmp	r2, #0	; 0x0
  61fb9c:	ba000011 	blt	61fbe8 <_ZNK7Vehicle16isSeatAccessibleEi+0x74>
  61fba0:	e590c7d4 	ldr	ip, [r0, #2004]
  61fba4:	e152000c 	cmp	r2, ip
  61fba8:	aa00000e 	bge	61fbe8 <_ZNK7Vehicle16isSeatAccessibleEi+0x74>
  61fbac:	e59007e8 	ldr	r0, [r0, #2024]
  61fbb0:	e3a0c02c 	mov	ip, #44	; 0x2c
  61fbb4:	e022029c 	mla	r2, ip, r2, r0
  61fbb8:	e5920014 	ldr	r0, [r2, #20]
  61fbbc:	e0800100 	add	r0, r0, r0, lsl #2
  61fbc0:	e1a00100 	lsl	r0, r0, #2
  61fbc4:	e7932101 	ldr	r2, [r3, r1, lsl #2]
  61fbc8:	e7930000 	ldr	r0, [r3, r0]
  61fbcc:	e3520000 	cmp	r2, #0	; 0x0
  61fbd0:	1a000002 	bne	61fbe0 <_ZNK7Vehicle16isSeatAccessibleEi+0x6c>
  61fbd4:	e2700001 	rsbs	r0, r0, #1	; 0x1
  61fbd8:	33a00000 	movcc	r0, #0	; 0x0
  61fbdc:	e12fff1e 	bx	lr
  61fbe0:	e3a00000 	mov	r0, #0	; 0x0
  61fbe4:	e12fff1e 	bx	lr
  61fbe8:	e3e00013 	mvn	r0, #19	; 0x13
  61fbec:	eafffff4 	b	61fbc4 <_ZNK7Vehicle16isSeatAccessibleEi+0x50>
