/* _ZN14ScriptCommands13ActorSetAnim25setupEv
 * ScriptCommands::ActorSetAnim2::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2845
 * Address: 0x005fe9e4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2845
 * Status: analysis listing
 */

005fe9e4 <_ZN14ScriptCommands13ActorSetAnim25setupEv>:
  5fe9e4:	e92d4070 	push	{r4, r5, r6, lr}
  5fe9e8:	e2801018 	add	r1, r0, #24	; 0x18
  5fe9ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fe9f0:	e1a04000 	mov	r4, r0
  5fe9f4:	e5900004 	ldr	r0, [r0, #4]
  5fe9f8:	ebfa101f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe9fc:	e5903000 	ldr	r3, [r0]
  5fea00:	e1a05000 	mov	r5, r0
  5fea04:	e1a0e00f 	mov	lr, pc
  5fea08:	e593f098 	ldr	pc, [r3, #152]
  5fea0c:	e250c000 	subs	ip, r0, #0	; 0x0
  5fea10:	1a00000e 	bne	5fea50 <_ZN14ScriptCommands13ActorSetAnim25setupEv+0x6c>
  5fea14:	e5941010 	ldr	r1, [r4, #16]
  5fea18:	e3a0307d 	mov	r3, #125	; 0x7d
  5fea1c:	e58dc004 	str	ip, [sp, #4]
  5fea20:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fea24:	e59fc02c 	ldr	ip, [pc, #44]	; 5fea58 <_ZN14ScriptCommands13ActorSetAnim25setupEv+0x74>
  5fea28:	e1a00005 	mov	r0, r5
  5fea2c:	e79f600c 	ldr	r6, [pc, ip]
  5fea30:	e58d6000 	str	r6, [sp]
  5fea34:	ebfde211 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fea38:	e5941014 	ldr	r1, [r4, #20]
  5fea3c:	e1a00005 	mov	r0, r5
  5fea40:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fea44:	e3a0307d 	mov	r3, #125	; 0x7d
  5fea48:	e58d6000 	str	r6, [sp]
  5fea4c:	ebfde30e 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  5fea50:	e28dd008 	add	sp, sp, #8	; 0x8
  5fea54:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fea58:	00888db8 	.word	0x00888db8
