/* _ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26502
 * Address: 0x00440f58  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26502
 * Status: analysis listing
 */

00440f58 <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  440f58:	e92d4070 	push	{r4, r5, r6, lr}
  440f5c:	e5913008 	ldr	r3, [r1, #8]
  440f60:	e59f4050 	ldr	r4, [pc, #80]	; 440fb8 <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x60>
  440f64:	e3530001 	cmp	r3, #1	; 0x1
  440f68:	e08f4004 	add	r4, pc, r4
  440f6c:	0a00000f 	beq	440fb0 <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x58>
  440f70:	ba000001 	blt	440f7c <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x24>
  440f74:	e3530003 	cmp	r3, #3	; 0x3
  440f78:	da000007 	ble	440f9c <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x44>
  440f7c:	e59f5038 	ldr	r5, [pc, #56]	; 440fbc <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  440f80:	e7943005 	ldr	r3, [r4, r5]
  440f84:	e5930000 	ldr	r0, [r3]
  440f88:	eb01dd68 	bl	4b8530 <_ZN6Player13attackPressedEv>
  440f8c:	e7943005 	ldr	r3, [r4, r5]
  440f90:	e5930000 	ldr	r0, [r3]
  440f94:	e8bd4070 	pop	{r4, r5, r6, lr}
  440f98:	ea01ddd9 	b	4b8704 <_ZN6Player10attackHeldEv>
  440f9c:	e59f3018 	ldr	r3, [pc, #24]	; 440fbc <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  440fa0:	e7943003 	ldr	r3, [r4, r3]
  440fa4:	e5930000 	ldr	r0, [r3]
  440fa8:	e8bd4070 	pop	{r4, r5, r6, lr}
  440fac:	ea01ddf8 	b	4b8794 <_ZN6Player14attackReleasedEv>
  440fb0:	e59f5004 	ldr	r5, [pc, #4]	; 440fbc <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  440fb4:	eafffff4 	b	440f8c <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton+0x34>
  440fb8:	00a4453c 	.word	0x00a4453c
  440fbc:	00003748 	.word	0x00003748
