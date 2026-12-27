/* _ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE
 * Skills::GetSkillsLevel(std::vector<int, GameAllocator<int> >&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22681
 * Address: 0x004c9c1c  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22681
 * Status: analysis listing
 */

004c9c1c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE>:
  4c9c1c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c9c20:	e59fa190 	ldr	sl, [pc, #400]	; 4c9db8 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x19c>
  4c9c24:	e24dd014 	sub	sp, sp, #20	; 0x14
  4c9c28:	e5905000 	ldr	r5, [r0]
  4c9c2c:	e1a07000 	mov	r7, r0
  4c9c30:	e1a04001 	mov	r4, r1
  4c9c34:	e28d800c 	add	r8, sp, #12	; 0xc
  4c9c38:	e08fa00a 	add	sl, pc, sl
  4c9c3c:	e28d9008 	add	r9, sp, #8	; 0x8
  4c9c40:	e5973004 	ldr	r3, [r7, #4]
  4c9c44:	e1530005 	cmp	r3, r5
  4c9c48:	0a00000d 	beq	4c9c84 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x68>
  4c9c4c:	e5943004 	ldr	r3, [r4, #4]
  4c9c50:	e5942008 	ldr	r2, [r4, #8]
  4c9c54:	e4956004 	ldr	r6, [r5], #4
  4c9c58:	e1530002 	cmp	r3, r2
  4c9c5c:	0a00000a 	beq	4c9c8c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x70>
  4c9c60:	e3530000 	cmp	r3, #0	; 0x0
  4c9c64:	15962004 	ldrne	r2, [r6, #4]
  4c9c68:	15832000 	strne	r2, [r3]
  4c9c6c:	15943004 	ldrne	r3, [r4, #4]
  4c9c70:	e2833004 	add	r3, r3, #4	; 0x4
  4c9c74:	e5843004 	str	r3, [r4, #4]
  4c9c78:	e5973004 	ldr	r3, [r7, #4]
  4c9c7c:	e1530005 	cmp	r3, r5
  4c9c80:	1afffff1 	bne	4c9c4c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x30>
  4c9c84:	e28dd014 	add	sp, sp, #20	; 0x14
  4c9c88:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c9c8c:	e3a01001 	mov	r1, #1	; 0x1
  4c9c90:	e1a0200a 	mov	r2, sl
  4c9c94:	e1a00004 	mov	r0, r4
  4c9c98:	e58d300c 	str	r3, [sp, #12]
  4c9c9c:	ebfd027a 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  4c9ca0:	e5943000 	ldr	r3, [r4]
  4c9ca4:	e1a01009 	mov	r1, r9
  4c9ca8:	e58d3008 	str	r3, [sp, #8]
  4c9cac:	e1a0b000 	mov	fp, r0
  4c9cb0:	e1a00008 	mov	r0, r8
  4c9cb4:	ebfcf107 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4c9cb8:	e35b0000 	cmp	fp, #0	; 0x0
  4c9cbc:	058db004 	streq	fp, [sp, #4]
  4c9cc0:	e1a03000 	mov	r3, r0
  4c9cc4:	1a000033 	bne	4c9d98 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x17c>
  4c9cc8:	e08b2103 	add	r2, fp, r3, lsl #2
  4c9ccc:	e3520000 	cmp	r2, #0	; 0x0
  4c9cd0:	15962004 	ldrne	r2, [r6, #4]
  4c9cd4:	178b2103 	strne	r2, [fp, r3, lsl #2]
  4c9cd8:	e5941000 	ldr	r1, [r4]
  4c9cdc:	e59dc00c 	ldr	ip, [sp, #12]
  4c9ce0:	e151000c 	cmp	r1, ip
  4c9ce4:	01a0300b 	moveq	r3, fp
  4c9ce8:	0a00000d 	beq	4c9d24 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x108>
  4c9cec:	e2810004 	add	r0, r1, #4	; 0x4
  4c9cf0:	e3a03000 	mov	r3, #0	; 0x0
  4c9cf4:	e060000c 	rsb	r0, r0, ip
  4c9cf8:	e3c00003 	bic	r0, r0, #3	; 0x3
  4c9cfc:	e2800004 	add	r0, r0, #4	; 0x4
  4c9d00:	e08b2003 	add	r2, fp, r3
  4c9d04:	e3520000 	cmp	r2, #0	; 0x0
  4c9d08:	17912003 	ldrne	r2, [r1, r3]
  4c9d0c:	178b2003 	strne	r2, [fp, r3]
  4c9d10:	e2833004 	add	r3, r3, #4	; 0x4
  4c9d14:	e1530000 	cmp	r3, r0
  4c9d18:	1afffff8 	bne	4c9d00 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0xe4>
  4c9d1c:	e59dc00c 	ldr	ip, [sp, #12]
  4c9d20:	e08b3003 	add	r3, fp, r3
  4c9d24:	e5940004 	ldr	r0, [r4, #4]
  4c9d28:	e2836004 	add	r6, r3, #4	; 0x4
  4c9d2c:	e15c0000 	cmp	ip, r0
  4c9d30:	0a00000d 	beq	4c9d6c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x150>
  4c9d34:	e1a0200c 	mov	r2, ip
  4c9d38:	e1a03006 	mov	r3, r6
  4c9d3c:	e3530000 	cmp	r3, #0	; 0x0
  4c9d40:	15921000 	ldrne	r1, [r2]
  4c9d44:	e2822004 	add	r2, r2, #4	; 0x4
  4c9d48:	15831000 	strne	r1, [r3]
  4c9d4c:	e1500002 	cmp	r0, r2
  4c9d50:	e2833004 	add	r3, r3, #4	; 0x4
  4c9d54:	1afffff8 	bne	4c9d3c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x120>
  4c9d58:	e28c3004 	add	r3, ip, #4	; 0x4
  4c9d5c:	e0633000 	rsb	r3, r3, r0
  4c9d60:	e3c33003 	bic	r3, r3, #3	; 0x3
  4c9d64:	e2833004 	add	r3, r3, #4	; 0x4
  4c9d68:	e0866003 	add	r6, r6, r3
  4c9d6c:	e5940000 	ldr	r0, [r4]
  4c9d70:	e3500000 	cmp	r0, #0	; 0x0
  4c9d74:	0a000001 	beq	4c9d80 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x164>
  4c9d78:	e3a01000 	mov	r1, #0	; 0x0
  4c9d7c:	ebfb097f 	bl	38c380 <_Z10CustomFreePvi>
  4c9d80:	e59d2004 	ldr	r2, [sp, #4]
  4c9d84:	e5846004 	str	r6, [r4, #4]
  4c9d88:	e08b3002 	add	r3, fp, r2
  4c9d8c:	e584b000 	str	fp, [r4]
  4c9d90:	e5843008 	str	r3, [r4, #8]
  4c9d94:	eaffffa9 	b	4c9c40 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0x24>
  4c9d98:	e1a0b10b 	lsl	fp, fp, #2
  4c9d9c:	e58d3000 	str	r3, [sp]
  4c9da0:	e1a0000b 	mov	r0, fp
  4c9da4:	e58db004 	str	fp, [sp, #4]
  4c9da8:	ebfb096e 	bl	38c368 <_Z11CustomAllocj>
  4c9dac:	e59d3000 	ldr	r3, [sp]
  4c9db0:	e1a0b000 	mov	fp, r0
  4c9db4:	eaffffc3 	b	4c9cc8 <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE+0xac>
  4c9db8:	00860264 	.word	0x00860264
