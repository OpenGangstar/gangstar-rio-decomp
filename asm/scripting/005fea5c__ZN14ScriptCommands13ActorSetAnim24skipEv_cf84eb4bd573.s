/* _ZN14ScriptCommands13ActorSetAnim24skipEv
 * ScriptCommands::ActorSetAnim2::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20614
 * Address: 0x005fea5c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20614
 * Status: analysis listing
 */

005fea5c <_ZN14ScriptCommands13ActorSetAnim24skipEv>:
  5fea5c:	e92d4030 	push	{r4, r5, lr}
  5fea60:	e2801018 	add	r1, r0, #24	; 0x18
  5fea64:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fea68:	e1a04000 	mov	r4, r0
  5fea6c:	e5900004 	ldr	r0, [r0, #4]
  5fea70:	ebfa1001 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fea74:	e5903000 	ldr	r3, [r0]
  5fea78:	e1a05000 	mov	r5, r0
  5fea7c:	e1a0e00f 	mov	lr, pc
  5fea80:	e593f098 	ldr	pc, [r3, #152]
  5fea84:	e250c000 	subs	ip, r0, #0	; 0x0
  5fea88:	1a000008 	bne	5feab0 <_ZN14ScriptCommands13ActorSetAnim24skipEv+0x54>
  5fea8c:	e5941014 	ldr	r1, [r4, #20]
  5fea90:	e1a00005 	mov	r0, r5
  5fea94:	e58dc004 	str	ip, [sp, #4]
  5fea98:	e3a0307d 	mov	r3, #125	; 0x7d
  5fea9c:	e59fc014 	ldr	ip, [pc, #20]	; 5feab8 <_ZN14ScriptCommands13ActorSetAnim24skipEv+0x5c>
  5feaa0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5feaa4:	e79fc00c 	ldr	ip, [pc, ip]
  5feaa8:	e58dc000 	str	ip, [sp]
  5feaac:	ebfde1f3 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5feab0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5feab4:	e8bd8030 	pop	{r4, r5, pc}
  5feab8:	00888d40 	.word	0x00888d40
