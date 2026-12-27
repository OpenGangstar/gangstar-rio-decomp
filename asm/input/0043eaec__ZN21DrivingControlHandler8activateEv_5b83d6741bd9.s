/* _ZN21DrivingControlHandler8activateEv
 * DrivingControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2487
 * Address: 0x0043eaec  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2487
 * Status: analysis listing
 */

0043eaec <_ZN21DrivingControlHandler8activateEv>:
  43eaec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43eaf0:	eddf7a51 	flds	s15, [pc, #324]
  43eaf4:	e5903004 	ldr	r3, [r0, #4]
  43eaf8:	edc07a08 	fsts	s15, [r0, #32]
  43eafc:	edc07a03 	fsts	s15, [r0, #12]
  43eb00:	edc07a04 	fsts	s15, [r0, #16]
  43eb04:	edc07a05 	fsts	s15, [r0, #20]
  43eb08:	edc07a06 	fsts	s15, [r0, #24]
  43eb0c:	edc07a07 	fsts	s15, [r0, #28]
  43eb10:	e593304c 	ldr	r3, [r3, #76]
  43eb14:	e59f5124 	ldr	r5, [pc, #292]	; 43ec40 <_ZN21DrivingControlHandler8activateEv+0x154>
  43eb18:	e1a04000 	mov	r4, r0
  43eb1c:	e5933010 	ldr	r3, [r3, #16]
  43eb20:	e08f5005 	add	r5, pc, r5
  43eb24:	e2433007 	sub	r3, r3, #7	; 0x7
  43eb28:	e3530001 	cmp	r3, #1	; 0x1
  43eb2c:	8a00002a 	bhi	43ebdc <_ZN21DrivingControlHandler8activateEv+0xf0>
  43eb30:	ebfd2ff0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43eb34:	ebff8db0 	bl	4221fc <_ZN11CHudManager6flyingEv>
  43eb38:	e59f3104 	ldr	r3, [pc, #260]	; 43ec44 <_ZN21DrivingControlHandler8activateEv+0x158>
  43eb3c:	e7957003 	ldr	r7, [r5, r3]
  43eb40:	e5973000 	ldr	r3, [r7]
  43eb44:	e3130001 	tst	r3, #1	; 0x1
  43eb48:	0a00002a 	beq	43ebf8 <_ZN21DrivingControlHandler8activateEv+0x10c>
  43eb4c:	e59f60f4 	ldr	r6, [pc, #244]	; 43ec48 <_ZN21DrivingControlHandler8activateEv+0x15c>
  43eb50:	e7956006 	ldr	r6, [r5, r6]
  43eb54:	e1a02004 	mov	r2, r4
  43eb58:	e3a01009 	mov	r1, #9	; 0x9
  43eb5c:	e1a00006 	mov	r0, r6
  43eb60:	eb0628ae 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43eb64:	e1a02004 	mov	r2, r4
  43eb68:	e1a00006 	mov	r0, r6
  43eb6c:	e3a0100b 	mov	r1, #11	; 0xb
  43eb70:	eb0628aa 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43eb74:	e1a02004 	mov	r2, r4
  43eb78:	e1a00006 	mov	r0, r6
  43eb7c:	e3a0100e 	mov	r1, #14	; 0xe
  43eb80:	eb0628a6 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43eb84:	e1a02004 	mov	r2, r4
  43eb88:	e1a00006 	mov	r0, r6
  43eb8c:	e3a0100d 	mov	r1, #13	; 0xd
  43eb90:	eb0628a2 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43eb94:	e1a02004 	mov	r2, r4
  43eb98:	e3a01006 	mov	r1, #6	; 0x6
  43eb9c:	e1a00006 	mov	r0, r6
  43eba0:	eb06289e 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  43eba4:	e3a04b02 	mov	r4, #2048	; 0x800
  43eba8:	eb03a8ca 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  43ebac:	e3a01003 	mov	r1, #3	; 0x3
  43ebb0:	eb03aa18 	bl	529418 <_ZN12DebugConsole15activateProfileEi>
  43ebb4:	e59f2090 	ldr	r2, [pc, #144]	; 43ec4c <_ZN21DrivingControlHandler8activateEv+0x160>
  43ebb8:	e30038b8 	movw	r3, #2232	; 0x8b8
  43ebbc:	e7952002 	ldr	r2, [r5, r2]
  43ebc0:	e3a05000 	mov	r5, #0	; 0x0
  43ebc4:	e5922000 	ldr	r2, [r2]
  43ebc8:	e18260d3 	ldrd	r6, [r2, r3]
  43ebcc:	e1860004 	orr	r0, r6, r4
  43ebd0:	e1871005 	orr	r1, r7, r5
  43ebd4:	e18200f3 	strd	r0, [r2, r3]
  43ebd8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43ebdc:	ebfd2fc5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43ebe0:	ebff8d6b 	bl	422194 <_ZN11CHudManager7drivingEv>
  43ebe4:	e59f3058 	ldr	r3, [pc, #88]	; 43ec44 <_ZN21DrivingControlHandler8activateEv+0x158>
  43ebe8:	e7957003 	ldr	r7, [r5, r3]
  43ebec:	e5973000 	ldr	r3, [r7]
  43ebf0:	e3130001 	tst	r3, #1	; 0x1
  43ebf4:	1affffd4 	bne	43eb4c <_ZN21DrivingControlHandler8activateEv+0x60>
  43ebf8:	e1a00007 	mov	r0, r7
  43ebfc:	ebfcc8ad 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43ec00:	e3500000 	cmp	r0, #0	; 0x0
  43ec04:	0affffd0 	beq	43eb4c <_ZN21DrivingControlHandler8activateEv+0x60>
  43ec08:	e59f6038 	ldr	r6, [pc, #56]	; 43ec48 <_ZN21DrivingControlHandler8activateEv+0x15c>
  43ec0c:	e7958006 	ldr	r8, [r5, r6]
  43ec10:	e1a00008 	mov	r0, r8
  43ec14:	eb062556 	bl	5c8174 <_ZN12EventManagerC1Ev>
  43ec18:	e1a00007 	mov	r0, r7
  43ec1c:	ebfcc953 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43ec20:	e59f3028 	ldr	r3, [pc, #40]	; 43ec50 <_ZN21DrivingControlHandler8activateEv+0x164>
  43ec24:	e1a00008 	mov	r0, r8
  43ec28:	e7951003 	ldr	r1, [r5, r3]
  43ec2c:	e59f3020 	ldr	r3, [pc, #32]	; 43ec54 <_ZN21DrivingControlHandler8activateEv+0x168>
  43ec30:	e7952003 	ldr	r2, [r5, r3]
  43ec34:	ebfcc779 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43ec38:	eaffffc4 	b	43eb50 <_ZN21DrivingControlHandler8activateEv+0x64>
  43ec3c:	00000000 	.word	0x00000000
  43ec40:	00a46984 	.word	0x00a46984
  43ec44:	000045cc 	.word	0x000045cc
  43ec48:	000007b0 	.word	0x000007b0
  43ec4c:	00003748 	.word	0x00003748
  43ec50:	000039e0 	.word	0x000039e0
  43ec54:	00001838 	.word	0x00001838
