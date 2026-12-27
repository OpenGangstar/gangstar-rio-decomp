/* _ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager
 * DrivingControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32796
 * Address: 0x0043ed80  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32796
 * Status: analysis listing
 */

0043ed80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager>:
  43ed80:	e92d4070 	push	{r4, r5, r6, lr}
  43ed84:	e1a06000 	mov	r6, r0
  43ed88:	e5913000 	ldr	r3, [r1]
  43ed8c:	e1a00001 	mov	r0, r1
  43ed90:	e1a04001 	mov	r4, r1
  43ed94:	e1a0e00f 	mov	lr, pc
  43ed98:	e593f008 	ldr	pc, [r3, #8]
  43ed9c:	e59f515c 	ldr	r5, [pc, #348]	; 43ef00 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x180>
  43eda0:	e08f5005 	add	r5, pc, r5
  43eda4:	e350000d 	cmp	r0, #13	; 0xd
  43eda8:	0a000028 	beq	43ee50 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0xd0>
  43edac:	e5963004 	ldr	r3, [r6, #4]
  43edb0:	e3530000 	cmp	r3, #0	; 0x0
  43edb4:	08bd8070 	popeq	{r4, r5, r6, pc}
  43edb8:	e5933008 	ldr	r3, [r3, #8]
  43edbc:	e3130001 	tst	r3, #1	; 0x1
  43edc0:	08bd8070 	popeq	{r4, r5, r6, pc}
  43edc4:	e59f2138 	ldr	r2, [pc, #312]	; 43ef04 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x184>
  43edc8:	e3073af4 	movw	r3, #31476	; 0x7af4
  43edcc:	e3403001 	movt	r3, #1	; 0x1
  43edd0:	e7952002 	ldr	r2, [r5, r2]
  43edd4:	e5922000 	ldr	r2, [r2]
  43edd8:	e7920003 	ldr	r0, [r2, r3]
  43eddc:	ebfffe62 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  43ede0:	e3500000 	cmp	r0, #0	; 0x0
  43ede4:	18bd8070 	popne	{r4, r5, r6, pc}
  43ede8:	ebfd478c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43edec:	eb045ec6 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43edf0:	e3500000 	cmp	r0, #0	; 0x0
  43edf4:	18bd8070 	popne	{r4, r5, r6, pc}
  43edf8:	e59f3108 	ldr	r3, [pc, #264]	; 43ef08 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x188>
  43edfc:	e7953003 	ldr	r3, [r5, r3]
  43ee00:	e5d33000 	ldrb	r3, [r3]
  43ee04:	e3530000 	cmp	r3, #0	; 0x0
  43ee08:	18bd8070 	popne	{r4, r5, r6, pc}
  43ee0c:	e5943000 	ldr	r3, [r4]
  43ee10:	e1a00004 	mov	r0, r4
  43ee14:	e1a0e00f 	mov	lr, pc
  43ee18:	e593f008 	ldr	pc, [r3, #8]
  43ee1c:	e2400006 	sub	r0, r0, #6	; 0x6
  43ee20:	e3500008 	cmp	r0, #8	; 0x8
  43ee24:	908ff100 	addls	pc, pc, r0, lsl #2
  43ee28:	ea000014 	b	43ee80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43ee2c:	ea000024 	b	43eec4 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x144>
  43ee30:	ea000012 	b	43ee80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43ee34:	ea000011 	b	43ee80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43ee38:	ea00001d 	b	43eeb4 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x134>
  43ee3c:	ea00000f 	b	43ee80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43ee40:	ea000017 	b	43eea4 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x124>
  43ee44:	ea00000d 	b	43ee80 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43ee48:	ea000011 	b	43ee94 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x114>
  43ee4c:	ea00000c 	b	43ee84 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x104>
  43ee50:	e594300c 	ldr	r3, [r4, #12]
  43ee54:	e353000f 	cmp	r3, #15	; 0xf
  43ee58:	1affffd3 	bne	43edac <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x2c>
  43ee5c:	e59f20a0 	ldr	r2, [pc, #160]	; 43ef04 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x184>
  43ee60:	e3073af4 	movw	r3, #31476	; 0x7af4
  43ee64:	e3403001 	movt	r3, #1	; 0x1
  43ee68:	e7952002 	ldr	r2, [r5, r2]
  43ee6c:	e5922000 	ldr	r2, [r2]
  43ee70:	e7920003 	ldr	r0, [r2, r3]
  43ee74:	ebfffe3c 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  43ee78:	e3500000 	cmp	r0, #0	; 0x0
  43ee7c:	0affffe2 	beq	43ee0c <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x8c>
  43ee80:	e8bd8070 	pop	{r4, r5, r6, pc}
  43ee84:	e1a00006 	mov	r0, r6
  43ee88:	e1a01004 	mov	r1, r4
  43ee8c:	e8bd4070 	pop	{r4, r5, r6, lr}
  43ee90:	ea000042 	b	43efa0 <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn>
  43ee94:	e1a00006 	mov	r0, r6
  43ee98:	e1a01004 	mov	r1, r4
  43ee9c:	e8bd4070 	pop	{r4, r5, r6, lr}
  43eea0:	ea000123 	b	43f334 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  43eea4:	e1a00006 	mov	r0, r6
  43eea8:	e1a01004 	mov	r1, r4
  43eeac:	e8bd4070 	pop	{r4, r5, r6, lr}
  43eeb0:	ea000022 	b	43ef40 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>
  43eeb4:	e1a00006 	mov	r0, r6
  43eeb8:	e1a01004 	mov	r1, r4
  43eebc:	e8bd4070 	pop	{r4, r5, r6, lr}
  43eec0:	ea000012 	b	43ef10 <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>
  43eec4:	e5963004 	ldr	r3, [r6, #4]
  43eec8:	e59327d0 	ldr	r2, [r3, #2000]
  43eecc:	e3520000 	cmp	r2, #0	; 0x0
  43eed0:	e59f2034 	ldr	r2, [pc, #52]	; 43ef0c <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x18c>
  43eed4:	d3a03000 	movle	r3, #0	; 0x0
  43eed8:	c59337dc 	ldrgt	r3, [r3, #2012]
  43eedc:	e7952002 	ldr	r2, [r5, r2]
  43eee0:	c5933000 	ldrgt	r3, [r3]
  43eee4:	e5922000 	ldr	r2, [r2]
  43eee8:	e1520003 	cmp	r2, r3
  43eeec:	18bd8070 	popne	{r4, r5, r6, pc}
  43eef0:	e1a00006 	mov	r0, r6
  43eef4:	e1a01004 	mov	r1, r4
  43eef8:	e8bd4070 	pop	{r4, r5, r6, lr}
  43eefc:	ea000033 	b	43efd0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration>
  43ef00:	00a46704 	.word	0x00a46704
  43ef04:	000047e0 	.word	0x000047e0
  43ef08:	0000469c 	.word	0x0000469c
  43ef0c:	00003748 	.word	0x00003748
