/* _ZN14InGameAppStoreC2Ev
 * InGameAppStore::InGameAppStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12339
 * Address: 0x00543e78  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12339
 * Status: analysis listing
 */

00543e78 <_ZN14InGameAppStoreC2Ev>:
  543e78:	e59f2050 	ldr	r2, [pc, #80]	; 543ed0 <_ZN14InGameAppStoreC2Ev+0x58>
  543e7c:	e3a03000 	mov	r3, #0	; 0x0
  543e80:	e59f104c 	ldr	r1, [pc, #76]	; 543ed4 <_ZN14InGameAppStoreC2Ev+0x5c>
  543e84:	e08f2002 	add	r2, pc, r2
  543e88:	e92d4010 	push	{r4, lr}
  543e8c:	e7921001 	ldr	r1, [r2, r1]
  543e90:	e5803014 	str	r3, [r0, #20]
  543e94:	e1a04000 	mov	r4, r0
  543e98:	e281100c 	add	r1, r1, #12	; 0xc
  543e9c:	e5c03000 	strb	r3, [r0]
  543ea0:	e5801018 	str	r1, [r0, #24]
  543ea4:	e5c03001 	strb	r3, [r0, #1]
  543ea8:	e5803008 	str	r3, [r0, #8]
  543eac:	e580300c 	str	r3, [r0, #12]
  543eb0:	e5803010 	str	r3, [r0, #16]
  543eb4:	eb000765 	bl	545c50 <_ZN14InGameAppStore15InitializeStoreEv>
  543eb8:	eb0ec1f5 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  543ebc:	e5903000 	ldr	r3, [r0]
  543ec0:	e1a0e00f 	mov	lr, pc
  543ec4:	e593f00c 	ldr	pc, [r3, #12]
  543ec8:	e1a00004 	mov	r0, r4
  543ecc:	e8bd8010 	pop	{r4, pc}
  543ed0:	00941620 	.word	0x00941620
  543ed4:	000041b8 	.word	0x000041b8
