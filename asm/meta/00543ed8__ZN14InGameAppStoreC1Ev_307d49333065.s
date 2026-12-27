/* _ZN14InGameAppStoreC1Ev
 * InGameAppStore::InGameAppStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14347
 * Address: 0x00543ed8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14347
 * Status: analysis listing
 */

00543ed8 <_ZN14InGameAppStoreC1Ev>:
  543ed8:	e59f2050 	ldr	r2, [pc, #80]	; 543f30 <_ZN14InGameAppStoreC1Ev+0x58>
  543edc:	e3a03000 	mov	r3, #0	; 0x0
  543ee0:	e59f104c 	ldr	r1, [pc, #76]	; 543f34 <_ZN14InGameAppStoreC1Ev+0x5c>
  543ee4:	e08f2002 	add	r2, pc, r2
  543ee8:	e92d4010 	push	{r4, lr}
  543eec:	e7921001 	ldr	r1, [r2, r1]
  543ef0:	e5803014 	str	r3, [r0, #20]
  543ef4:	e1a04000 	mov	r4, r0
  543ef8:	e281100c 	add	r1, r1, #12	; 0xc
  543efc:	e5c03000 	strb	r3, [r0]
  543f00:	e5801018 	str	r1, [r0, #24]
  543f04:	e5c03001 	strb	r3, [r0, #1]
  543f08:	e5803008 	str	r3, [r0, #8]
  543f0c:	e580300c 	str	r3, [r0, #12]
  543f10:	e5803010 	str	r3, [r0, #16]
  543f14:	eb00074d 	bl	545c50 <_ZN14InGameAppStore15InitializeStoreEv>
  543f18:	eb0ec1dd 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  543f1c:	e5903000 	ldr	r3, [r0]
  543f20:	e1a0e00f 	mov	lr, pc
  543f24:	e593f00c 	ldr	pc, [r3, #12]
  543f28:	e1a00004 	mov	r0, r4
  543f2c:	e8bd8010 	pop	{r4, pc}
  543f30:	009415c0 	.word	0x009415c0
  543f34:	000041b8 	.word	0x000041b8
