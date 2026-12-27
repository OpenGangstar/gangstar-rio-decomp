/* _ZN11LevelObjectD2Ev
 * LevelObject::~LevelObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13717
 * Address: 0x003ca964  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 13717
 * Status: analysis listing
 */

003ca964 <_ZN11LevelObjectD2Ev>:
  3ca964:	e92d4070 	push	{r4, r5, r6, lr}
  3ca968:	e59f50ac 	ldr	r5, [pc, #172]	; 3caa1c <_ZN11LevelObjectD2Ev+0xb8>
  3ca96c:	e59f30ac 	ldr	r3, [pc, #172]	; 3caa20 <_ZN11LevelObjectD2Ev+0xbc>
  3ca970:	e1a04000 	mov	r4, r0
  3ca974:	e08f5005 	add	r5, pc, r5
  3ca978:	e590005c 	ldr	r0, [r0, #92]
  3ca97c:	e7953003 	ldr	r3, [r5, r3]
  3ca980:	e3500000 	cmp	r0, #0	; 0x0
  3ca984:	e2832f45 	add	r2, r3, #276	; 0x114
  3ca988:	e2833008 	add	r3, r3, #8	; 0x8
  3ca98c:	e5842004 	str	r2, [r4, #4]
  3ca990:	e5843000 	str	r3, [r4]
  3ca994:	0a000001 	beq	3ca9a0 <_ZN11LevelObjectD2Ev+0x3c>
  3ca998:	e3a01000 	mov	r1, #0	; 0x0
  3ca99c:	ebff0677 	bl	38c380 <_Z10CustomFreePvi>
  3ca9a0:	e59f307c 	ldr	r3, [pc, #124]	; 3caa24 <_ZN11LevelObjectD2Ev+0xc0>
  3ca9a4:	e5942030 	ldr	r2, [r4, #48]
  3ca9a8:	e7953003 	ldr	r3, [r5, r3]
  3ca9ac:	e242500c 	sub	r5, r2, #12	; 0xc
  3ca9b0:	e1550003 	cmp	r5, r3
  3ca9b4:	1a00000f 	bne	3ca9f8 <_ZN11LevelObjectD2Ev+0x94>
  3ca9b8:	e5943028 	ldr	r3, [r4, #40]
  3ca9bc:	e3530000 	cmp	r3, #0	; 0x0
  3ca9c0:	0a000003 	beq	3ca9d4 <_ZN11LevelObjectD2Ev+0x70>
  3ca9c4:	e5932000 	ldr	r2, [r3]
  3ca9c8:	e512000c 	ldr	r0, [r2, #-12]
  3ca9cc:	e0830000 	add	r0, r3, r0
  3ca9d0:	ebfefb01 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ca9d4:	e5943024 	ldr	r3, [r4, #36]
  3ca9d8:	e3530000 	cmp	r3, #0	; 0x0
  3ca9dc:	0a000003 	beq	3ca9f0 <_ZN11LevelObjectD2Ev+0x8c>
  3ca9e0:	e5932000 	ldr	r2, [r3]
  3ca9e4:	e512000c 	ldr	r0, [r2, #-12]
  3ca9e8:	e0830000 	add	r0, r3, r0
  3ca9ec:	ebfefafa 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ca9f0:	e1a00004 	mov	r0, r4
  3ca9f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ca9f8:	e2850008 	add	r0, r5, #8	; 0x8
  3ca9fc:	e3e01000 	mvn	r1, #0	; 0x0
  3caa00:	eb22e536 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3caa04:	e3500000 	cmp	r0, #0	; 0x0
  3caa08:	caffffea 	bgt	3ca9b8 <_ZN11LevelObjectD2Ev+0x54>
  3caa0c:	e1a00005 	mov	r0, r5
  3caa10:	e3a01000 	mov	r1, #0	; 0x0
  3caa14:	ebff0659 	bl	38c380 <_Z10CustomFreePvi>
  3caa18:	eaffffe6 	b	3ca9b8 <_ZN11LevelObjectD2Ev+0x54>
  3caa1c:	00abab30 	.word	0x00abab30
  3caa20:	000048b4 	.word	0x000048b4
  3caa24:	000041b8 	.word	0x000041b8
