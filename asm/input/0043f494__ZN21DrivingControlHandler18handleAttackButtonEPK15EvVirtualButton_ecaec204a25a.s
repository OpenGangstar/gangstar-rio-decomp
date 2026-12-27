/* _ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24603
 * Address: 0x0043f494  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24603
 * Status: analysis listing
 */

0043f494 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  43f494:	e92d4070 	push	{r4, r5, r6, lr}
  43f498:	e5913008 	ldr	r3, [r1, #8]
  43f49c:	e59f4050 	ldr	r4, [pc, #80]	; 43f4f4 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x60>
  43f4a0:	e3530001 	cmp	r3, #1	; 0x1
  43f4a4:	e08f4004 	add	r4, pc, r4
  43f4a8:	0a00000f 	beq	43f4ec <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x58>
  43f4ac:	ba000001 	blt	43f4b8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x24>
  43f4b0:	e3530003 	cmp	r3, #3	; 0x3
  43f4b4:	da000007 	ble	43f4d8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x44>
  43f4b8:	e59f5038 	ldr	r5, [pc, #56]	; 43f4f8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  43f4bc:	e7943005 	ldr	r3, [r4, r5]
  43f4c0:	e5930000 	ldr	r0, [r3]
  43f4c4:	eb01e419 	bl	4b8530 <_ZN6Player13attackPressedEv>
  43f4c8:	e7943005 	ldr	r3, [r4, r5]
  43f4cc:	e5930000 	ldr	r0, [r3]
  43f4d0:	e8bd4070 	pop	{r4, r5, r6, lr}
  43f4d4:	ea01e48a 	b	4b8704 <_ZN6Player10attackHeldEv>
  43f4d8:	e59f3018 	ldr	r3, [pc, #24]	; 43f4f8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  43f4dc:	e7943003 	ldr	r3, [r4, r3]
  43f4e0:	e5930000 	ldr	r0, [r3]
  43f4e4:	e8bd4070 	pop	{r4, r5, r6, lr}
  43f4e8:	ea01e4a9 	b	4b8794 <_ZN6Player14attackReleasedEv>
  43f4ec:	e59f5004 	ldr	r5, [pc, #4]	; 43f4f8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x64>
  43f4f0:	eafffff4 	b	43f4c8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x34>
  43f4f4:	00a46000 	.word	0x00a46000
  43f4f8:	00003748 	.word	0x00003748
