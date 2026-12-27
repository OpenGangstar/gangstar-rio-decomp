/* _ZN14InGameAppStoreD2Ev
 * InGameAppStore::~InGameAppStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32576
 * Address: 0x00543f38  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32576
 * Status: analysis listing
 */

00543f38 <_ZN14InGameAppStoreD2Ev>:
  543f38:	e92d4070 	push	{r4, r5, r6, lr}
  543f3c:	e1a04000 	mov	r4, r0
  543f40:	eb0ec1d3 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  543f44:	e5903000 	ldr	r3, [r0]
  543f48:	e1a0e00f 	mov	lr, pc
  543f4c:	e593f010 	ldr	pc, [r3, #16]
  543f50:	eb14741a 	bl	a60fc0 <_ZN3iap10InAppStore20DestroyStoreInstanceEv>
  543f54:	e5945018 	ldr	r5, [r4, #24]
  543f58:	e59f3038 	ldr	r3, [pc, #56]	; 543f98 <_ZN14InGameAppStoreD2Ev+0x60>
  543f5c:	e245500c 	sub	r5, r5, #12	; 0xc
  543f60:	e79f3003 	ldr	r3, [pc, r3]
  543f64:	e1550003 	cmp	r5, r3
  543f68:	1a000001 	bne	543f74 <_ZN14InGameAppStoreD2Ev+0x3c>
  543f6c:	e1a00004 	mov	r0, r4
  543f70:	e8bd8070 	pop	{r4, r5, r6, pc}
  543f74:	e2850008 	add	r0, r5, #8	; 0x8
  543f78:	e3e01000 	mvn	r1, #0	; 0x0
  543f7c:	eb1cffd7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543f80:	e3500000 	cmp	r0, #0	; 0x0
  543f84:	cafffff8 	bgt	543f6c <_ZN14InGameAppStoreD2Ev+0x34>
  543f88:	e1a00005 	mov	r0, r5
  543f8c:	e3a01000 	mov	r1, #0	; 0x0
  543f90:	ebf920fa 	bl	38c380 <_Z10CustomFreePvi>
  543f94:	eafffff4 	b	543f6c <_ZN14InGameAppStoreD2Ev+0x34>
  543f98:	009456fc 	.word	0x009456fc
