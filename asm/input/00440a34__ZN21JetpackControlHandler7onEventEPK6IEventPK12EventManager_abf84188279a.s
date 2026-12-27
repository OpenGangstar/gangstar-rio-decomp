/* _ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager
 * JetpackControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12165
 * Address: 0x00440a34  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12165
 * Status: analysis listing
 */

00440a34 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager>:
  440a34:	e92d4070 	push	{r4, r5, r6, lr}
  440a38:	e1a06000 	mov	r6, r0
  440a3c:	e5913000 	ldr	r3, [r1]
  440a40:	e1a00001 	mov	r0, r1
  440a44:	e1a05001 	mov	r5, r1
  440a48:	e1a0e00f 	mov	lr, pc
  440a4c:	e593f008 	ldr	pc, [r3, #8]
  440a50:	e59f4124 	ldr	r4, [pc, #292]	; 440b7c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x148>
  440a54:	e08f4004 	add	r4, pc, r4
  440a58:	e350000d 	cmp	r0, #13	; 0xd
  440a5c:	0a00002a 	beq	440b0c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0xd8>
  440a60:	e5963004 	ldr	r3, [r6, #4]
  440a64:	e3530000 	cmp	r3, #0	; 0x0
  440a68:	08bd8070 	popeq	{r4, r5, r6, pc}
  440a6c:	e59f210c 	ldr	r2, [pc, #268]	; 440b80 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x14c>
  440a70:	e3073af4 	movw	r3, #31476	; 0x7af4
  440a74:	e3403001 	movt	r3, #1	; 0x1
  440a78:	e7942002 	ldr	r2, [r4, r2]
  440a7c:	e5922000 	ldr	r2, [r2]
  440a80:	e7920003 	ldr	r0, [r2, r3]
  440a84:	ebfff738 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  440a88:	e3500000 	cmp	r0, #0	; 0x0
  440a8c:	0a000005 	beq	440aa8 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x74>
  440a90:	e59f30ec 	ldr	r3, [pc, #236]	; 440b84 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x150>
  440a94:	e7943003 	ldr	r3, [r4, r3]
  440a98:	e5933000 	ldr	r3, [r3]
  440a9c:	e5d3377e 	ldrb	r3, [r3, #1918]
  440aa0:	e3530000 	cmp	r3, #0	; 0x0
  440aa4:	08bd8070 	popeq	{r4, r5, r6, pc}
  440aa8:	ebfd405c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  440aac:	eb045796 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  440ab0:	e3500000 	cmp	r0, #0	; 0x0
  440ab4:	18bd8070 	popne	{r4, r5, r6, pc}
  440ab8:	e59f30c8 	ldr	r3, [pc, #200]	; 440b88 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x154>
  440abc:	e7943003 	ldr	r3, [r4, r3]
  440ac0:	e5d33000 	ldrb	r3, [r3]
  440ac4:	e3530000 	cmp	r3, #0	; 0x0
  440ac8:	18bd8070 	popne	{r4, r5, r6, pc}
  440acc:	e5953000 	ldr	r3, [r5]
  440ad0:	e1a00005 	mov	r0, r5
  440ad4:	e1a0e00f 	mov	lr, pc
  440ad8:	e593f008 	ldr	pc, [r3, #8]
  440adc:	e2400006 	sub	r0, r0, #6	; 0x6
  440ae0:	e3500007 	cmp	r0, #7	; 0x7
  440ae4:	908ff100 	addls	pc, pc, r0, lsl #2
  440ae8:	ea000013 	b	440b3c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x108>
  440aec:	ea00001e 	b	440b6c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x138>
  440af0:	ea000019 	b	440b5c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x128>
  440af4:	ea000015 	b	440b50 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x11c>
  440af8:	ea00000f 	b	440b3c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x108>
  440afc:	ea00000e 	b	440b3c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x108>
  440b00:	ea00000d 	b	440b3c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x108>
  440b04:	ea00000c 	b	440b3c <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x108>
  440b08:	ea00000c 	b	440b40 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x10c>
  440b0c:	e595300c 	ldr	r3, [r5, #12]
  440b10:	e353000f 	cmp	r3, #15	; 0xf
  440b14:	1affffd1 	bne	440a60 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x2c>
  440b18:	e59f2060 	ldr	r2, [pc, #96]	; 440b80 <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x14c>
  440b1c:	e3073af4 	movw	r3, #31476	; 0x7af4
  440b20:	e3403001 	movt	r3, #1	; 0x1
  440b24:	e7942002 	ldr	r2, [r4, r2]
  440b28:	e5922000 	ldr	r2, [r2]
  440b2c:	e7920003 	ldr	r0, [r2, r3]
  440b30:	ebfff70d 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  440b34:	e3500000 	cmp	r0, #0	; 0x0
  440b38:	0affffe3 	beq	440acc <_ZN21JetpackControlHandler7onEventEPK6IEventPK12EventManager+0x98>
  440b3c:	e8bd8070 	pop	{r4, r5, r6, pc}
  440b40:	e1a00006 	mov	r0, r6
  440b44:	e1a01005 	mov	r1, r5
  440b48:	e8bd4070 	pop	{r4, r5, r6, lr}
  440b4c:	ea0000bc 	b	440e44 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  440b50:	e1a00006 	mov	r0, r6
  440b54:	e8bd4070 	pop	{r4, r5, r6, lr}
  440b58:	ea0000b8 	b	440e40 <_ZN21JetpackControlHandler19handleStickReleasedEv>
  440b5c:	e1a00006 	mov	r0, r6
  440b60:	e1a01005 	mov	r1, r5
  440b64:	e8bd4070 	pop	{r4, r5, r6, lr}
  440b68:	ea00009c 	b	440de0 <_ZN21JetpackControlHandler15handleStickMoveEPK11EvStickMove>
  440b6c:	e1a00006 	mov	r0, r6
  440b70:	e1a01005 	mov	r1, r5
  440b74:	e8bd4070 	pop	{r4, r5, r6, lr}
  440b78:	ea000003 	b	440b8c <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration>
  440b7c:	00a44a50 	.word	0x00a44a50
  440b80:	000047e0 	.word	0x000047e0
  440b84:	00003748 	.word	0x00003748
  440b88:	0000469c 	.word	0x0000469c
