/* _ZN11TrackingLogC2Ev
 * TrackingLog::TrackingLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33887
 * Address: 0x0055bd34  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 33887
 * Status: analysis listing
 */

0055bd34 <_ZN11TrackingLogC2Ev>:
  55bd34:	e92d4070 	push	{r4, r5, r6, lr}
  55bd38:	e59f5084 	ldr	r5, [pc, #132]	; 55bdc4 <_ZN11TrackingLogC2Ev+0x90>
  55bd3c:	e59f1084 	ldr	r1, [pc, #132]	; 55bdc8 <_ZN11TrackingLogC2Ev+0x94>
  55bd40:	e3a03000 	mov	r3, #0	; 0x0
  55bd44:	e08f5005 	add	r5, pc, r5
  55bd48:	e59f207c 	ldr	r2, [pc, #124]	; 55bdcc <_ZN11TrackingLogC2Ev+0x98>
  55bd4c:	e5803004 	str	r3, [r0, #4]
  55bd50:	e1a04000 	mov	r4, r0
  55bd54:	e7951001 	ldr	r1, [r5, r1]
  55bd58:	e7952002 	ldr	r2, [r5, r2]
  55bd5c:	e5803008 	str	r3, [r0, #8]
  55bd60:	e580300c 	str	r3, [r0, #12]
  55bd64:	e282200c 	add	r2, r2, #12	; 0xc
  55bd68:	e5802000 	str	r2, [r0]
  55bd6c:	e5c13000 	strb	r3, [r1]
  55bd70:	e5803010 	str	r3, [r0, #16]
  55bd74:	eb0000d1 	bl	55c0c0 <_ZN11TrackingLog4InitEv>
  55bd78:	e59f1050 	ldr	r1, [pc, #80]	; 55bdd0 <_ZN11TrackingLogC2Ev+0x9c>
  55bd7c:	e3a020e8 	mov	r2, #232	; 0xe8
  55bd80:	e3a03001 	mov	r3, #1	; 0x1
  55bd84:	e08f1001 	add	r1, pc, r1
  55bd88:	e3a00004 	mov	r0, #4	; 0x4
  55bd8c:	ebf8c146 	bl	38c2ac <_Z11CustomAllocjPKcii>
  55bd90:	e59f203c 	ldr	r2, [pc, #60]	; 55bdd4 <_ZN11TrackingLogC2Ev+0xa0>
  55bd94:	e59f303c 	ldr	r3, [pc, #60]	; 55bdd8 <_ZN11TrackingLogC2Ev+0xa4>
  55bd98:	e7952002 	ldr	r2, [r5, r2]
  55bd9c:	e08f3003 	add	r3, pc, r3
  55bda0:	e2822008 	add	r2, r2, #8	; 0x8
  55bda4:	e5802000 	str	r2, [r0]
  55bda8:	e5830000 	str	r0, [r3]
  55bdac:	eb0e6238 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  55bdb0:	e5903000 	ldr	r3, [r0]
  55bdb4:	e1a0e00f 	mov	lr, pc
  55bdb8:	e593f00c 	ldr	pc, [r3, #12]
  55bdbc:	e1a00004 	mov	r0, r4
  55bdc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  55bdc4:	00929760 	.word	0x00929760
  55bdc8:	00003068 	.word	0x00003068
  55bdcc:	00004b4c 	.word	0x00004b4c
  55bdd0:	007f0580 	.word	0x007f0580
  55bdd4:	00003388 	.word	0x00003388
  55bdd8:	00ad4338 	.word	0x00ad4338
