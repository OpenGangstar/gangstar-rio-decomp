/* _ZN11TrackingLogC1Ev
 * TrackingLog::TrackingLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25945
 * Address: 0x0055bddc  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 25945
 * Status: analysis listing
 */

0055bddc <_ZN11TrackingLogC1Ev>:
  55bddc:	e92d4070 	push	{r4, r5, r6, lr}
  55bde0:	e59f5084 	ldr	r5, [pc, #132]	; 55be6c <_ZN11TrackingLogC1Ev+0x90>
  55bde4:	e59f1084 	ldr	r1, [pc, #132]	; 55be70 <_ZN11TrackingLogC1Ev+0x94>
  55bde8:	e3a03000 	mov	r3, #0	; 0x0
  55bdec:	e08f5005 	add	r5, pc, r5
  55bdf0:	e59f207c 	ldr	r2, [pc, #124]	; 55be74 <_ZN11TrackingLogC1Ev+0x98>
  55bdf4:	e5803004 	str	r3, [r0, #4]
  55bdf8:	e1a04000 	mov	r4, r0
  55bdfc:	e7951001 	ldr	r1, [r5, r1]
  55be00:	e7952002 	ldr	r2, [r5, r2]
  55be04:	e5803008 	str	r3, [r0, #8]
  55be08:	e580300c 	str	r3, [r0, #12]
  55be0c:	e282200c 	add	r2, r2, #12	; 0xc
  55be10:	e5802000 	str	r2, [r0]
  55be14:	e5c13000 	strb	r3, [r1]
  55be18:	e5803010 	str	r3, [r0, #16]
  55be1c:	eb0000a7 	bl	55c0c0 <_ZN11TrackingLog4InitEv>
  55be20:	e59f1050 	ldr	r1, [pc, #80]	; 55be78 <_ZN11TrackingLogC1Ev+0x9c>
  55be24:	e3a020e8 	mov	r2, #232	; 0xe8
  55be28:	e3a03001 	mov	r3, #1	; 0x1
  55be2c:	e08f1001 	add	r1, pc, r1
  55be30:	e3a00004 	mov	r0, #4	; 0x4
  55be34:	ebf8c11c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  55be38:	e59f203c 	ldr	r2, [pc, #60]	; 55be7c <_ZN11TrackingLogC1Ev+0xa0>
  55be3c:	e59f303c 	ldr	r3, [pc, #60]	; 55be80 <_ZN11TrackingLogC1Ev+0xa4>
  55be40:	e7952002 	ldr	r2, [r5, r2]
  55be44:	e08f3003 	add	r3, pc, r3
  55be48:	e2822008 	add	r2, r2, #8	; 0x8
  55be4c:	e5802000 	str	r2, [r0]
  55be50:	e5830000 	str	r0, [r3]
  55be54:	eb0e620e 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  55be58:	e5903000 	ldr	r3, [r0]
  55be5c:	e1a0e00f 	mov	lr, pc
  55be60:	e593f00c 	ldr	pc, [r3, #12]
  55be64:	e1a00004 	mov	r0, r4
  55be68:	e8bd8070 	pop	{r4, r5, r6, pc}
  55be6c:	009296b8 	.word	0x009296b8
  55be70:	00003068 	.word	0x00003068
  55be74:	00004b4c 	.word	0x00004b4c
  55be78:	007f04d8 	.word	0x007f04d8
  55be7c:	00003388 	.word	0x00003388
  55be80:	00ad4290 	.word	0x00ad4290
