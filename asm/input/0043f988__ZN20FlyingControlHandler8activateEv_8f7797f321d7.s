/* _ZN20FlyingControlHandler8activateEv
 * FlyingControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31945
 * Address: 0x0043f988  Size: 0x218
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31945
 * Status: analysis listing
 */

0043f988 <_ZN20FlyingControlHandler8activateEv>:
  43f988:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43f98c:	eddf7a78 	flds	s15, [pc, #480]
  43f990:	e5903004 	ldr	r3, [r0, #4]
  43f994:	edc07a08 	fsts	s15, [r0, #32]
  43f998:	edc07a03 	fsts	s15, [r0, #12]
  43f99c:	edc07a04 	fsts	s15, [r0, #16]
  43f9a0:	edc07a05 	fsts	s15, [r0, #20]
  43f9a4:	edc07a06 	fsts	s15, [r0, #24]
  43f9a8:	edc07a07 	fsts	s15, [r0, #28]
  43f9ac:	e593304c 	ldr	r3, [r3, #76]
  43f9b0:	e59f51c0 	ldr	r5, [pc, #448]	; 43fb78 <_ZN20FlyingControlHandler8activateEv+0x1f0>
  43f9b4:	e1a04000 	mov	r4, r0
  43f9b8:	e5933010 	ldr	r3, [r3, #16]
  43f9bc:	e08f5005 	add	r5, pc, r5
  43f9c0:	e2433007 	sub	r3, r3, #7	; 0x7
  43f9c4:	e3530001 	cmp	r3, #1	; 0x1
  43f9c8:	8a000040 	bhi	43fad0 <_ZN20FlyingControlHandler8activateEv+0x148>
  43f9cc:	ebfd2c49 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43f9d0:	ebff8a09 	bl	4221fc <_ZN11CHudManager6flyingEv>
  43f9d4:	e59f31a0 	ldr	r3, [pc, #416]	; 43fb7c <_ZN20FlyingControlHandler8activateEv+0x1f4>
  43f9d8:	e7957003 	ldr	r7, [r5, r3]
  43f9dc:	e5973000 	ldr	r3, [r7]
  43f9e0:	e3130001 	tst	r3, #1	; 0x1
  43f9e4:	0a000040 	beq	43faec <_ZN20FlyingControlHandler8activateEv+0x164>
  43f9e8:	e59f6190 	ldr	r6, [pc, #400]	; 43fb80 <_ZN20FlyingControlHandler8activateEv+0x1f8>
  43f9ec:	e7956006 	ldr	r6, [r5, r6]
  43f9f0:	e3a01007 	mov	r1, #7	; 0x7
  43f9f4:	e1a02004 	mov	r2, r4
  43f9f8:	e1a00006 	mov	r0, r6
  43f9fc:	eb062507 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa00:	e3a01009 	mov	r1, #9	; 0x9
  43fa04:	e1a02004 	mov	r2, r4
  43fa08:	e1a00006 	mov	r0, r6
  43fa0c:	eb062503 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa10:	e3a0100b 	mov	r1, #11	; 0xb
  43fa14:	e1a02004 	mov	r2, r4
  43fa18:	e1a00006 	mov	r0, r6
  43fa1c:	eb0624ff 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa20:	e3a0100e 	mov	r1, #14	; 0xe
  43fa24:	e1a02004 	mov	r2, r4
  43fa28:	e1a00006 	mov	r0, r6
  43fa2c:	eb0624fb 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa30:	e3a0100d 	mov	r1, #13	; 0xd
  43fa34:	e1a02004 	mov	r2, r4
  43fa38:	e1a00006 	mov	r0, r6
  43fa3c:	eb0624f7 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa40:	e1a02004 	mov	r2, r4
  43fa44:	e3a01006 	mov	r1, #6	; 0x6
  43fa48:	e1a00006 	mov	r0, r6
  43fa4c:	eb0624f3 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43fa50:	eb03a520 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  43fa54:	e3a01003 	mov	r1, #3	; 0x3
  43fa58:	eb03a66e 	bl	529418 <_ZN12DebugConsole15activateProfileEi>
  43fa5c:	e59f3120 	ldr	r3, [pc, #288]	; 43fb84 <_ZN20FlyingControlHandler8activateEv+0x1fc>
  43fa60:	e3a01001 	mov	r1, #1	; 0x1
  43fa64:	e7957003 	ldr	r7, [r5, r3]
  43fa68:	e59f3118 	ldr	r3, [pc, #280]	; 43fb88 <_ZN20FlyingControlHandler8activateEv+0x200>
  43fa6c:	e7952003 	ldr	r2, [r5, r3]
  43fa70:	e5973000 	ldr	r3, [r7]
  43fa74:	e3130001 	tst	r3, #1	; 0x1
  43fa78:	e5821000 	str	r1, [r2]
  43fa7c:	0a00002b 	beq	43fb30 <_ZN20FlyingControlHandler8activateEv+0x1a8>
  43fa80:	e59f6104 	ldr	r6, [pc, #260]	; 43fb8c <_ZN20FlyingControlHandler8activateEv+0x204>
  43fa84:	e7953006 	ldr	r3, [r5, r6]
  43fa88:	e5933020 	ldr	r3, [r3, #32]
  43fa8c:	e3530502 	cmp	r3, #8388608	; 0x800000
  43fa90:	e5843024 	str	r3, [r4, #36]
  43fa94:	0a000002 	beq	43faa4 <_ZN20FlyingControlHandler8activateEv+0x11c>
  43fa98:	ebfd2c16 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43fa9c:	e3a01502 	mov	r1, #8388608	; 0x800000
  43faa0:	ebff7e1a 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  43faa4:	e59f20e4 	ldr	r2, [pc, #228]	; 43fb90 <_ZN20FlyingControlHandler8activateEv+0x208>
  43faa8:	e30038b8 	movw	r3, #2232	; 0x8b8
  43faac:	e3a04b02 	mov	r4, #2048	; 0x800
  43fab0:	e7952002 	ldr	r2, [r5, r2]
  43fab4:	e3a05000 	mov	r5, #0	; 0x0
  43fab8:	e5922000 	ldr	r2, [r2]
  43fabc:	e18260d3 	ldrd	r6, [r2, r3]
  43fac0:	e1860004 	orr	r0, r6, r4
  43fac4:	e1871005 	orr	r1, r7, r5
  43fac8:	e18200f3 	strd	r0, [r2, r3]
  43facc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43fad0:	ebfd2c08 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43fad4:	ebff89ae 	bl	422194 <_ZN11CHudManager7drivingEv>
  43fad8:	e59f309c 	ldr	r3, [pc, #156]	; 43fb7c <_ZN20FlyingControlHandler8activateEv+0x1f4>
  43fadc:	e7957003 	ldr	r7, [r5, r3]
  43fae0:	e5973000 	ldr	r3, [r7]
  43fae4:	e3130001 	tst	r3, #1	; 0x1
  43fae8:	1affffbe 	bne	43f9e8 <_ZN20FlyingControlHandler8activateEv+0x60>
  43faec:	e1a00007 	mov	r0, r7
  43faf0:	ebfcc4f0 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43faf4:	e3500000 	cmp	r0, #0	; 0x0
  43faf8:	0affffba 	beq	43f9e8 <_ZN20FlyingControlHandler8activateEv+0x60>
  43fafc:	e59f607c 	ldr	r6, [pc, #124]	; 43fb80 <_ZN20FlyingControlHandler8activateEv+0x1f8>
  43fb00:	e7958006 	ldr	r8, [r5, r6]
  43fb04:	e1a00008 	mov	r0, r8
  43fb08:	eb062199 	bl	5c8174 <_ZN12EventManagerC1Ev>
  43fb0c:	e1a00007 	mov	r0, r7
  43fb10:	ebfcc596 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43fb14:	e59f3078 	ldr	r3, [pc, #120]	; 43fb94 <_ZN20FlyingControlHandler8activateEv+0x20c>
  43fb18:	e1a00008 	mov	r0, r8
  43fb1c:	e7951003 	ldr	r1, [r5, r3]
  43fb20:	e59f3070 	ldr	r3, [pc, #112]	; 43fb98 <_ZN20FlyingControlHandler8activateEv+0x210>
  43fb24:	e7952003 	ldr	r2, [r5, r3]
  43fb28:	ebfcc3bc 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43fb2c:	eaffffae 	b	43f9ec <_ZN20FlyingControlHandler8activateEv+0x64>
  43fb30:	e1a00007 	mov	r0, r7
  43fb34:	ebfcc4df 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43fb38:	e3500000 	cmp	r0, #0	; 0x0
  43fb3c:	0affffcf 	beq	43fa80 <_ZN20FlyingControlHandler8activateEv+0xf8>
  43fb40:	e59f6044 	ldr	r6, [pc, #68]	; 43fb8c <_ZN20FlyingControlHandler8activateEv+0x204>
  43fb44:	e7958006 	ldr	r8, [r5, r6]
  43fb48:	e1a00008 	mov	r0, r8
  43fb4c:	ebff81e9 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  43fb50:	e1a00007 	mov	r0, r7
  43fb54:	ebfcc585 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43fb58:	e59f303c 	ldr	r3, [pc, #60]	; 43fb9c <_ZN20FlyingControlHandler8activateEv+0x214>
  43fb5c:	e1a00008 	mov	r0, r8
  43fb60:	e7951003 	ldr	r1, [r5, r3]
  43fb64:	e59f302c 	ldr	r3, [pc, #44]	; 43fb98 <_ZN20FlyingControlHandler8activateEv+0x210>
  43fb68:	e7952003 	ldr	r2, [r5, r3]
  43fb6c:	ebfcc3ab 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43fb70:	eaffffc3 	b	43fa84 <_ZN20FlyingControlHandler8activateEv+0xfc>
  43fb74:	00000000 	.word	0x00000000
  43fb78:	00a45ae8 	.word	0x00a45ae8
  43fb7c:	000045cc 	.word	0x000045cc
  43fb80:	000007b0 	.word	0x000007b0
  43fb84:	00002200 	.word	0x00002200
  43fb88:	00002d64 	.word	0x00002d64
  43fb8c:	00002558 	.word	0x00002558
  43fb90:	00003748 	.word	0x00003748
  43fb94:	000039e0 	.word	0x000039e0
  43fb98:	00001838 	.word	0x00001838
  43fb9c:	00002714 	.word	0x00002714
