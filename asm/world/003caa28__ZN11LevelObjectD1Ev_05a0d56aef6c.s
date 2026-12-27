/* _ZN11LevelObjectD1Ev
 * LevelObject::~LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6231
 * Address: 0x003caa28  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 6231
 * Status: analysis listing
 */

003caa28 <_ZN11LevelObjectD1Ev>:
  3caa28:	e92d4070 	push	{r4, r5, r6, lr}
  3caa2c:	e59f50ac 	ldr	r5, [pc, #172]	; 3caae0 <_ZN11LevelObjectD1Ev+0xb8>
  3caa30:	e59f30ac 	ldr	r3, [pc, #172]	; 3caae4 <_ZN11LevelObjectD1Ev+0xbc>
  3caa34:	e1a04000 	mov	r4, r0
  3caa38:	e08f5005 	add	r5, pc, r5
  3caa3c:	e590005c 	ldr	r0, [r0, #92]
  3caa40:	e7953003 	ldr	r3, [r5, r3]
  3caa44:	e3500000 	cmp	r0, #0	; 0x0
  3caa48:	e2832f45 	add	r2, r3, #276	; 0x114
  3caa4c:	e2833008 	add	r3, r3, #8	; 0x8
  3caa50:	e5842004 	str	r2, [r4, #4]
  3caa54:	e5843000 	str	r3, [r4]
  3caa58:	0a000001 	beq	3caa64 <_ZN11LevelObjectD1Ev+0x3c>
  3caa5c:	e3a01000 	mov	r1, #0	; 0x0
  3caa60:	ebff0646 	bl	38c380 <_Z10CustomFreePvi>
  3caa64:	e59f307c 	ldr	r3, [pc, #124]	; 3caae8 <_ZN11LevelObjectD1Ev+0xc0>
  3caa68:	e5942030 	ldr	r2, [r4, #48]
  3caa6c:	e7953003 	ldr	r3, [r5, r3]
  3caa70:	e242500c 	sub	r5, r2, #12	; 0xc
  3caa74:	e1550003 	cmp	r5, r3
  3caa78:	1a00000f 	bne	3caabc <_ZN11LevelObjectD1Ev+0x94>
  3caa7c:	e5943028 	ldr	r3, [r4, #40]
  3caa80:	e3530000 	cmp	r3, #0	; 0x0
  3caa84:	0a000003 	beq	3caa98 <_ZN11LevelObjectD1Ev+0x70>
  3caa88:	e5932000 	ldr	r2, [r3]
  3caa8c:	e512000c 	ldr	r0, [r2, #-12]
  3caa90:	e0830000 	add	r0, r3, r0
  3caa94:	ebfefad0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3caa98:	e5943024 	ldr	r3, [r4, #36]
  3caa9c:	e3530000 	cmp	r3, #0	; 0x0
  3caaa0:	0a000003 	beq	3caab4 <_ZN11LevelObjectD1Ev+0x8c>
  3caaa4:	e5932000 	ldr	r2, [r3]
  3caaa8:	e512000c 	ldr	r0, [r2, #-12]
  3caaac:	e0830000 	add	r0, r3, r0
  3caab0:	ebfefac9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3caab4:	e1a00004 	mov	r0, r4
  3caab8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3caabc:	e2850008 	add	r0, r5, #8	; 0x8
  3caac0:	e3e01000 	mvn	r1, #0	; 0x0
  3caac4:	eb22e505 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3caac8:	e3500000 	cmp	r0, #0	; 0x0
  3caacc:	caffffea 	bgt	3caa7c <_ZN11LevelObjectD1Ev+0x54>
  3caad0:	e1a00005 	mov	r0, r5
  3caad4:	e3a01000 	mov	r1, #0	; 0x0
  3caad8:	ebff0628 	bl	38c380 <_Z10CustomFreePvi>
  3caadc:	eaffffe6 	b	3caa7c <_ZN11LevelObjectD1Ev+0x54>
  3caae0:	00abaa6c 	.word	0x00abaa6c
  3caae4:	000048b4 	.word	0x000048b4
  3caae8:	000041b8 	.word	0x000041b8
