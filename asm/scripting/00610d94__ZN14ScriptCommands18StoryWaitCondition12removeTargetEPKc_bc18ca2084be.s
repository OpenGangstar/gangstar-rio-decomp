/* _ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc
 * ScriptCommands::StoryWaitCondition::removeTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30808
 * Address: 0x00610d94  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30808
 * Status: analysis listing
 */

00610d94 <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc>:
  610d94:	e92d4070 	push	{r4, r5, r6, lr}
  610d98:	e1d130d0 	ldrsb	r3, [r1]
  610d9c:	e24dd010 	sub	sp, sp, #16	; 0x10
  610da0:	e1a04000 	mov	r4, r0
  610da4:	e3530000 	cmp	r3, #0	; 0x0
  610da8:	0a000023 	beq	610e3c <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc+0xa8>
  610dac:	e28d5004 	add	r5, sp, #4	; 0x4
  610db0:	e5906004 	ldr	r6, [r0, #4]
  610db4:	e28d200c 	add	r2, sp, #12	; 0xc
  610db8:	e1a00005 	mov	r0, r5
  610dbc:	ebf790a1 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  610dc0:	e1a01005 	mov	r1, r5
  610dc4:	e1a00006 	mov	r0, r6
  610dc8:	ebf9c72b 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610dcc:	e28d1008 	add	r1, sp, #8	; 0x8
  610dd0:	e1a05000 	mov	r5, r0
  610dd4:	e59d0004 	ldr	r0, [sp, #4]
  610dd8:	e240000c 	sub	r0, r0, #12	; 0xc
  610ddc:	ebf7d09f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  610de0:	e594003c 	ldr	r0, [r4, #60]
  610de4:	e3500000 	cmp	r0, #0	; 0x0
  610de8:	da000013 	ble	610e3c <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc+0xa8>
  610dec:	e3a02000 	mov	r2, #0	; 0x0
  610df0:	e2841040 	add	r1, r4, #64	; 0x40
  610df4:	e1a03000 	mov	r3, r0
  610df8:	e1a06002 	mov	r6, r2
  610dfc:	e491c004 	ldr	ip, [r1], #4
  610e00:	e2822001 	add	r2, r2, #1	; 0x1
  610e04:	e155000c 	cmp	r5, ip
  610e08:	02833010 	addeq	r3, r3, #16	; 0x10
  610e0c:	11a03000 	movne	r3, r0
  610e10:	07943103 	ldreq	r3, [r4, r3, lsl #2]
  610e14:	05013004 	streq	r3, [r1, #-4]
  610e18:	0594303c 	ldreq	r3, [r4, #60]
  610e1c:	02833010 	addeq	r3, r3, #16	; 0x10
  610e20:	07846103 	streq	r6, [r4, r3, lsl #2]
  610e24:	0594303c 	ldreq	r3, [r4, #60]
  610e28:	02433001 	subeq	r3, r3, #1	; 0x1
  610e2c:	0584303c 	streq	r3, [r4, #60]
  610e30:	e1520003 	cmp	r2, r3
  610e34:	e1a00003 	mov	r0, r3
  610e38:	baffffef 	blt	610dfc <_ZN14ScriptCommands18StoryWaitCondition12removeTargetEPKc+0x68>
  610e3c:	e28dd010 	add	sp, sp, #16	; 0x10
  610e40:	e8bd8070 	pop	{r4, r5, r6, pc}
