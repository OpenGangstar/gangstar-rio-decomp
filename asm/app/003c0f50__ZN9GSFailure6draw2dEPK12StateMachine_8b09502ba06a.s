/* _ZN9GSFailure6draw2dEPK12StateMachine
 * GSFailure::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19288
 * Address: 0x003c0f50  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19288
 * Status: analysis listing
 */

003c0f50 <_ZN9GSFailure6draw2dEPK12StateMachine>:
  3c0f50:	e59f3068 	ldr	r3, [pc, #104]	; 3c0fc0 <_ZN9GSFailure6draw2dEPK12StateMachine+0x70>
  3c0f54:	e92d4010 	push	{r4, lr}
  3c0f58:	e79f3003 	ldr	r3, [pc, r3]
  3c0f5c:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c0f60:	e1a04000 	mov	r4, r0
  3c0f64:	e28d1004 	add	r1, sp, #4	; 0x4
  3c0f68:	e1a0200d 	mov	r2, sp
  3c0f6c:	e5930000 	ldr	r0, [r3]
  3c0f70:	ebff5fbc 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  3c0f74:	eb065b05 	bl	557b90 <_ZN13ScriptManager15getFailureCauseEv>
  3c0f78:	e3100026 	tst	r0, #38	; 0x26
  3c0f7c:	0a000007 	beq	3c0fa0 <_ZN9GSFailure6draw2dEPK12StateMachine+0x50>
  3c0f80:	e5942008 	ldr	r2, [r4, #8]
  3c0f84:	e3520000 	cmp	r2, #0	; 0x0
  3c0f88:	da000003 	ble	3c0f9c <_ZN9GSFailure6draw2dEPK12StateMachine+0x4c>
  3c0f8c:	e30f33ff 	movw	r3, #62463	; 0xf3ff
  3c0f90:	e3403001 	movt	r3, #1	; 0x1
  3c0f94:	e1530382 	cmp	r3, r2, lsl #7
  3c0f98:	ba000000 	blt	3c0fa0 <_ZN9GSFailure6draw2dEPK12StateMachine+0x50>
  3c0f9c:	eb065afb 	bl	557b90 <_ZN13ScriptManager15getFailureCauseEv>
  3c0fa0:	ebff3e99 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c0fa4:	e5903020 	ldr	r3, [r0, #32]
  3c0fa8:	e1a00003 	mov	r0, r3
  3c0fac:	e5933000 	ldr	r3, [r3]
  3c0fb0:	e1a0e00f 	mov	lr, pc
  3c0fb4:	e593f00c 	ldr	pc, [r3, #12]
  3c0fb8:	e28dd008 	add	sp, sp, #8	; 0x8
  3c0fbc:	e8bd8010 	pop	{r4, pc}
  3c0fc0:	00ac8d2c 	.word	0x00ac8d2c
