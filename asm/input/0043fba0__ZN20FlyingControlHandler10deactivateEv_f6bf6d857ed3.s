/* _ZN20FlyingControlHandler10deactivateEv
 * FlyingControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16953
 * Address: 0x0043fba0  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16953
 * Status: analysis listing
 */

0043fba0 <_ZN20FlyingControlHandler10deactivateEv>:
  43fba0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43fba4:	e59f50fc 	ldr	r5, [pc, #252]	; 43fca8 <_ZN20FlyingControlHandler10deactivateEv+0x108>
  43fba8:	e59f30fc 	ldr	r3, [pc, #252]	; 43fcac <_ZN20FlyingControlHandler10deactivateEv+0x10c>
  43fbac:	e1a04000 	mov	r4, r0
  43fbb0:	e08f5005 	add	r5, pc, r5
  43fbb4:	e7957003 	ldr	r7, [r5, r3]
  43fbb8:	e5973000 	ldr	r3, [r7]
  43fbbc:	e3130001 	tst	r3, #1	; 0x1
  43fbc0:	0a000027 	beq	43fc64 <_ZN20FlyingControlHandler10deactivateEv+0xc4>
  43fbc4:	e59f60e4 	ldr	r6, [pc, #228]	; 43fcb0 <_ZN20FlyingControlHandler10deactivateEv+0x110>
  43fbc8:	e7956006 	ldr	r6, [r5, r6]
  43fbcc:	e3a01007 	mov	r1, #7	; 0x7
  43fbd0:	e1a02004 	mov	r2, r4
  43fbd4:	e1a00006 	mov	r0, r6
  43fbd8:	eb06249f 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fbdc:	e3a01009 	mov	r1, #9	; 0x9
  43fbe0:	e1a02004 	mov	r2, r4
  43fbe4:	e1a00006 	mov	r0, r6
  43fbe8:	eb06249b 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fbec:	e3a0100b 	mov	r1, #11	; 0xb
  43fbf0:	e1a02004 	mov	r2, r4
  43fbf4:	e1a00006 	mov	r0, r6
  43fbf8:	eb062497 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fbfc:	e3a0100e 	mov	r1, #14	; 0xe
  43fc00:	e1a02004 	mov	r2, r4
  43fc04:	e1a00006 	mov	r0, r6
  43fc08:	eb062493 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fc0c:	e3a0100d 	mov	r1, #13	; 0xd
  43fc10:	e1a02004 	mov	r2, r4
  43fc14:	e1a00006 	mov	r0, r6
  43fc18:	eb06248f 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fc1c:	e3a01006 	mov	r1, #6	; 0x6
  43fc20:	e1a02004 	mov	r2, r4
  43fc24:	e1a00006 	mov	r0, r6
  43fc28:	eb06248b 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  43fc2c:	e59f3080 	ldr	r3, [pc, #128]	; 43fcb4 <_ZN20FlyingControlHandler10deactivateEv+0x114>
  43fc30:	e3a02000 	mov	r2, #0	; 0x0
  43fc34:	e7953003 	ldr	r3, [r5, r3]
  43fc38:	e5832000 	str	r2, [r3]
  43fc3c:	eb03a4a5 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  43fc40:	e3a01003 	mov	r1, #3	; 0x3
  43fc44:	eb03a5f3 	bl	529418 <_ZN12DebugConsole15activateProfileEi>
  43fc48:	e5943024 	ldr	r3, [r4, #36]
  43fc4c:	e3530502 	cmp	r3, #8388608	; 0x800000
  43fc50:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  43fc54:	ebfd2ba7 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43fc58:	e5941024 	ldr	r1, [r4, #36]
  43fc5c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43fc60:	eaff7daa 	b	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  43fc64:	e1a00007 	mov	r0, r7
  43fc68:	ebfcc492 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43fc6c:	e3500000 	cmp	r0, #0	; 0x0
  43fc70:	0affffd3 	beq	43fbc4 <_ZN20FlyingControlHandler10deactivateEv+0x24>
  43fc74:	e59f6034 	ldr	r6, [pc, #52]	; 43fcb0 <_ZN20FlyingControlHandler10deactivateEv+0x110>
  43fc78:	e7958006 	ldr	r8, [r5, r6]
  43fc7c:	e1a00008 	mov	r0, r8
  43fc80:	eb06213b 	bl	5c8174 <_ZN12EventManagerC1Ev>
  43fc84:	e1a00007 	mov	r0, r7
  43fc88:	ebfcc538 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43fc8c:	e59f3024 	ldr	r3, [pc, #36]	; 43fcb8 <_ZN20FlyingControlHandler10deactivateEv+0x118>
  43fc90:	e1a00008 	mov	r0, r8
  43fc94:	e7951003 	ldr	r1, [r5, r3]
  43fc98:	e59f301c 	ldr	r3, [pc, #28]	; 43fcbc <_ZN20FlyingControlHandler10deactivateEv+0x11c>
  43fc9c:	e7952003 	ldr	r2, [r5, r3]
  43fca0:	ebfcc35e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43fca4:	eaffffc7 	b	43fbc8 <_ZN20FlyingControlHandler10deactivateEv+0x28>
  43fca8:	00a458f4 	.word	0x00a458f4
  43fcac:	000045cc 	.word	0x000045cc
  43fcb0:	000007b0 	.word	0x000007b0
  43fcb4:	00002d64 	.word	0x00002d64
  43fcb8:	000039e0 	.word	0x000039e0
  43fcbc:	00001838 	.word	0x00001838
