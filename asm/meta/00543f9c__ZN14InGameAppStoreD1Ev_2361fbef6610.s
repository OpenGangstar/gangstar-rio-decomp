/* _ZN14InGameAppStoreD1Ev
 * InGameAppStore::~InGameAppStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26683
 * Address: 0x00543f9c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26683
 * Status: analysis listing
 */

00543f9c <_ZN14InGameAppStoreD1Ev>:
  543f9c:	e92d4070 	push	{r4, r5, r6, lr}
  543fa0:	e1a04000 	mov	r4, r0
  543fa4:	eb0ec1ba 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  543fa8:	e5903000 	ldr	r3, [r0]
  543fac:	e1a0e00f 	mov	lr, pc
  543fb0:	e593f010 	ldr	pc, [r3, #16]
  543fb4:	eb147401 	bl	a60fc0 <_ZN3iap10InAppStore20DestroyStoreInstanceEv>
  543fb8:	e5945018 	ldr	r5, [r4, #24]
  543fbc:	e59f3038 	ldr	r3, [pc, #56]	; 543ffc <_ZN14InGameAppStoreD1Ev+0x60>
  543fc0:	e245500c 	sub	r5, r5, #12	; 0xc
  543fc4:	e79f3003 	ldr	r3, [pc, r3]
  543fc8:	e1550003 	cmp	r5, r3
  543fcc:	1a000001 	bne	543fd8 <_ZN14InGameAppStoreD1Ev+0x3c>
  543fd0:	e1a00004 	mov	r0, r4
  543fd4:	e8bd8070 	pop	{r4, r5, r6, pc}
  543fd8:	e2850008 	add	r0, r5, #8	; 0x8
  543fdc:	e3e01000 	mvn	r1, #0	; 0x0
  543fe0:	eb1cffbe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543fe4:	e3500000 	cmp	r0, #0	; 0x0
  543fe8:	cafffff8 	bgt	543fd0 <_ZN14InGameAppStoreD1Ev+0x34>
  543fec:	e1a00005 	mov	r0, r5
  543ff0:	e3a01000 	mov	r1, #0	; 0x0
  543ff4:	ebf920e1 	bl	38c380 <_Z10CustomFreePvi>
  543ff8:	eafffff4 	b	543fd0 <_ZN14InGameAppStoreD1Ev+0x34>
  543ffc:	00945698 	.word	0x00945698
