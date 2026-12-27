/* _ZN25MissionConditionSneakFrom8evaluateEi
 * MissionConditionSneakFrom::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31540
 * Address: 0x0047ecc0  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31540
 * Status: analysis listing
 */

0047ecc0 <_ZN25MissionConditionSneakFrom8evaluateEi>:
  47ecc0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47ecc4:	e5903004 	ldr	r3, [r0, #4]
  47ecc8:	e59f4104 	ldr	r4, [pc, #260]	; 47edd4 <_ZN25MissionConditionSneakFrom8evaluateEi+0x114>
  47eccc:	e1a05000 	mov	r5, r0
  47ecd0:	e3530000 	cmp	r3, #0	; 0x0
  47ecd4:	e1a06001 	mov	r6, r1
  47ecd8:	e08f4004 	add	r4, pc, r4
  47ecdc:	0a000005 	beq	47ecf8 <_ZN25MissionConditionSneakFrom8evaluateEi+0x38>
  47ece0:	e1a00003 	mov	r0, r3
  47ece4:	e5933000 	ldr	r3, [r3]
  47ece8:	e1a0e00f 	mov	lr, pc
  47ecec:	e593f098 	ldr	pc, [r3, #152]
  47ecf0:	e3500000 	cmp	r0, #0	; 0x0
  47ecf4:	0a000001 	beq	47ed00 <_ZN25MissionConditionSneakFrom8evaluateEi+0x40>
  47ecf8:	e3a00000 	mov	r0, #0	; 0x0
  47ecfc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47ed00:	e5d5300c 	ldrb	r3, [r5, #12]
  47ed04:	e3530000 	cmp	r3, #0	; 0x0
  47ed08:	0a00000a 	beq	47ed38 <_ZN25MissionConditionSneakFrom8evaluateEi+0x78>
  47ed0c:	e5952008 	ldr	r2, [r5, #8]
  47ed10:	e3530000 	cmp	r3, #0	; 0x0
  47ed14:	03a00001 	moveq	r0, #1	; 0x1
  47ed18:	e0666002 	rsb	r6, r6, r2
  47ed1c:	e5856008 	str	r6, [r5, #8]
  47ed20:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  47ed24:	e5950008 	ldr	r0, [r5, #8]
  47ed28:	e3500000 	cmp	r0, #0	; 0x0
  47ed2c:	d3a00000 	movle	r0, #0	; 0x0
  47ed30:	c3a00001 	movgt	r0, #1	; 0x1
  47ed34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47ed38:	e59f7098 	ldr	r7, [pc, #152]	; 47edd8 <_ZN25MissionConditionSneakFrom8evaluateEi+0x118>
  47ed3c:	e5952004 	ldr	r2, [r5, #4]
  47ed40:	e7943007 	ldr	r3, [r4, r7]
  47ed44:	e5926960 	ldr	r6, [r2, #2400]
  47ed48:	e5933000 	ldr	r3, [r3]
  47ed4c:	e1530006 	cmp	r3, r6
  47ed50:	0a00001a 	beq	47edc0 <_ZN25MissionConditionSneakFrom8evaluateEi+0x100>
  47ed54:	e3560000 	cmp	r6, #0	; 0x0
  47ed58:	0a000005 	beq	47ed74 <_ZN25MissionConditionSneakFrom8evaluateEi+0xb4>
  47ed5c:	e1a00003 	mov	r0, r3
  47ed60:	e5933000 	ldr	r3, [r3]
  47ed64:	e1a0e00f 	mov	lr, pc
  47ed68:	e593f140 	ldr	pc, [r3, #320]
  47ed6c:	e1560000 	cmp	r6, r0
  47ed70:	0a000012 	beq	47edc0 <_ZN25MissionConditionSneakFrom8evaluateEi+0x100>
  47ed74:	e5d5300d 	ldrb	r3, [r5, #13]
  47ed78:	e3530000 	cmp	r3, #0	; 0x0
  47ed7c:	1a000004 	bne	47ed94 <_ZN25MissionConditionSneakFrom8evaluateEi+0xd4>
  47ed80:	e5d5300c 	ldrb	r3, [r5, #12]
  47ed84:	e3530000 	cmp	r3, #0	; 0x0
  47ed88:	03a00001 	moveq	r0, #1	; 0x1
  47ed8c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  47ed90:	eaffffe3 	b	47ed24 <_ZN25MissionConditionSneakFrom8evaluateEi+0x64>
  47ed94:	e7944007 	ldr	r4, [r4, r7]
  47ed98:	e5950004 	ldr	r0, [r5, #4]
  47ed9c:	e5941000 	ldr	r1, [r4]
  47eda0:	eb04007f 	bl	57efa4 <_ZN9Character15canDetectTargetEPS_>
  47eda4:	e3500000 	cmp	r0, #0	; 0x0
  47eda8:	0afffff4 	beq	47ed80 <_ZN25MissionConditionSneakFrom8evaluateEi+0xc0>
  47edac:	e5941000 	ldr	r1, [r4]
  47edb0:	e5950004 	ldr	r0, [r5, #4]
  47edb4:	eb03feda 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  47edb8:	e3500000 	cmp	r0, #0	; 0x0
  47edbc:	0affffef 	beq	47ed80 <_ZN25MissionConditionSneakFrom8evaluateEi+0xc0>
  47edc0:	e3a03001 	mov	r3, #1	; 0x1
  47edc4:	e5c5300c 	strb	r3, [r5, #12]
  47edc8:	e3a03e7d 	mov	r3, #2000	; 0x7d0
  47edcc:	e5853008 	str	r3, [r5, #8]
  47edd0:	eaffffd3 	b	47ed24 <_ZN25MissionConditionSneakFrom8evaluateEi+0x64>
  47edd4:	00a067cc 	.word	0x00a067cc
  47edd8:	00003748 	.word	0x00003748
