/* _ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager
 * FlyingControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20010
 * Address: 0x0043fd04  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20010
 * Status: analysis listing
 */

0043fd04 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager>:
  43fd04:	e92d4070 	push	{r4, r5, r6, lr}
  43fd08:	e1a06000 	mov	r6, r0
  43fd0c:	e5913000 	ldr	r3, [r1]
  43fd10:	e1a00001 	mov	r0, r1
  43fd14:	e1a04001 	mov	r4, r1
  43fd18:	e1a0e00f 	mov	lr, pc
  43fd1c:	e593f008 	ldr	pc, [r3, #8]
  43fd20:	e59f5140 	ldr	r5, [pc, #320]	; 43fe68 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x164>
  43fd24:	e08f5005 	add	r5, pc, r5
  43fd28:	e350000d 	cmp	r0, #13	; 0xd
  43fd2c:	0a000028 	beq	43fdd4 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0xd0>
  43fd30:	e5963004 	ldr	r3, [r6, #4]
  43fd34:	e3530000 	cmp	r3, #0	; 0x0
  43fd38:	08bd8070 	popeq	{r4, r5, r6, pc}
  43fd3c:	e5933008 	ldr	r3, [r3, #8]
  43fd40:	e3130001 	tst	r3, #1	; 0x1
  43fd44:	08bd8070 	popeq	{r4, r5, r6, pc}
  43fd48:	e59f211c 	ldr	r2, [pc, #284]	; 43fe6c <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x168>
  43fd4c:	e3073af4 	movw	r3, #31476	; 0x7af4
  43fd50:	e3403001 	movt	r3, #1	; 0x1
  43fd54:	e7952002 	ldr	r2, [r5, r2]
  43fd58:	e5922000 	ldr	r2, [r2]
  43fd5c:	e7920003 	ldr	r0, [r2, r3]
  43fd60:	ebfffa81 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  43fd64:	e3500000 	cmp	r0, #0	; 0x0
  43fd68:	18bd8070 	popne	{r4, r5, r6, pc}
  43fd6c:	ebfd43ab 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43fd70:	eb045ae5 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43fd74:	e3500000 	cmp	r0, #0	; 0x0
  43fd78:	18bd8070 	popne	{r4, r5, r6, pc}
  43fd7c:	e59f30ec 	ldr	r3, [pc, #236]	; 43fe70 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x16c>
  43fd80:	e7953003 	ldr	r3, [r5, r3]
  43fd84:	e5d33000 	ldrb	r3, [r3]
  43fd88:	e3530000 	cmp	r3, #0	; 0x0
  43fd8c:	18bd8070 	popne	{r4, r5, r6, pc}
  43fd90:	e5943000 	ldr	r3, [r4]
  43fd94:	e1a00004 	mov	r0, r4
  43fd98:	e1a0e00f 	mov	lr, pc
  43fd9c:	e593f008 	ldr	pc, [r3, #8]
  43fda0:	e2400006 	sub	r0, r0, #6	; 0x6
  43fda4:	e3500008 	cmp	r0, #8	; 0x8
  43fda8:	908ff100 	addls	pc, pc, r0, lsl #2
  43fdac:	ea000014 	b	43fe04 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43fdb0:	ea000028 	b	43fe58 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x154>
  43fdb4:	ea000023 	b	43fe48 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x144>
  43fdb8:	ea000011 	b	43fe04 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43fdbc:	ea00001d 	b	43fe38 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x134>
  43fdc0:	ea00000f 	b	43fe04 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43fdc4:	ea000017 	b	43fe28 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x124>
  43fdc8:	ea00000d 	b	43fe04 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  43fdcc:	ea000011 	b	43fe18 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x114>
  43fdd0:	ea00000c 	b	43fe08 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x104>
  43fdd4:	e594300c 	ldr	r3, [r4, #12]
  43fdd8:	e353000f 	cmp	r3, #15	; 0xf
  43fddc:	1affffd3 	bne	43fd30 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2c>
  43fde0:	e59f2084 	ldr	r2, [pc, #132]	; 43fe6c <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x168>
  43fde4:	e3073af4 	movw	r3, #31476	; 0x7af4
  43fde8:	e3403001 	movt	r3, #1	; 0x1
  43fdec:	e7952002 	ldr	r2, [r5, r2]
  43fdf0:	e5922000 	ldr	r2, [r2]
  43fdf4:	e7920003 	ldr	r0, [r2, r3]
  43fdf8:	ebfffa5b 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  43fdfc:	e3500000 	cmp	r0, #0	; 0x0
  43fe00:	0affffe2 	beq	43fd90 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x8c>
  43fe04:	e8bd8070 	pop	{r4, r5, r6, pc}
  43fe08:	e1a00006 	mov	r0, r6
  43fe0c:	e1a01004 	mov	r1, r4
  43fe10:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe14:	ea000052 	b	43ff64 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn>
  43fe18:	e1a00006 	mov	r0, r6
  43fe1c:	e1a01004 	mov	r1, r4
  43fe20:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe24:	ea0000f3 	b	4401f8 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  43fe28:	e1a00006 	mov	r0, r6
  43fe2c:	e1a01004 	mov	r1, r4
  43fe30:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe34:	ea000032 	b	43ff04 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>
  43fe38:	e1a00006 	mov	r0, r6
  43fe3c:	e1a01004 	mov	r1, r4
  43fe40:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe44:	ea000022 	b	43fed4 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>
  43fe48:	e1a00006 	mov	r0, r6
  43fe4c:	e1a01004 	mov	r1, r4
  43fe50:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe54:	ea000006 	b	43fe74 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove>
  43fe58:	e1a00006 	mov	r0, r6
  43fe5c:	e1a01004 	mov	r1, r4
  43fe60:	e8bd4070 	pop	{r4, r5, r6, lr}
  43fe64:	ea00004a 	b	43ff94 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration>
  43fe68:	00a45780 	.word	0x00a45780
  43fe6c:	000047e0 	.word	0x000047e0
  43fe70:	0000469c 	.word	0x0000469c
