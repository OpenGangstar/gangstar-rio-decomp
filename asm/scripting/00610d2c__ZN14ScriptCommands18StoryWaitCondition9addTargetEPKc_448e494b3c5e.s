/* _ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc
 * ScriptCommands::StoryWaitCondition::addTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25950
 * Address: 0x00610d2c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25950
 * Status: analysis listing
 */

00610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>:
  610d2c:	e92d4070 	push	{r4, r5, r6, lr}
  610d30:	e1d130d0 	ldrsb	r3, [r1]
  610d34:	e24dd010 	sub	sp, sp, #16	; 0x10
  610d38:	e1a04000 	mov	r4, r0
  610d3c:	e3530000 	cmp	r3, #0	; 0x0
  610d40:	0a000011 	beq	610d8c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc+0x60>
  610d44:	e28d5004 	add	r5, sp, #4	; 0x4
  610d48:	e5906004 	ldr	r6, [r0, #4]
  610d4c:	e28d200c 	add	r2, sp, #12	; 0xc
  610d50:	e1a00005 	mov	r0, r5
  610d54:	ebf790bb 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  610d58:	e1a01005 	mov	r1, r5
  610d5c:	e1a00006 	mov	r0, r6
  610d60:	ebf9c745 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610d64:	e28d1008 	add	r1, sp, #8	; 0x8
  610d68:	e1a05000 	mov	r5, r0
  610d6c:	e59d0004 	ldr	r0, [sp, #4]
  610d70:	e240000c 	sub	r0, r0, #12	; 0xc
  610d74:	ebf7d0b9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  610d78:	e594303c 	ldr	r3, [r4, #60]
  610d7c:	e2832010 	add	r2, r3, #16	; 0x10
  610d80:	e2833001 	add	r3, r3, #1	; 0x1
  610d84:	e7845102 	str	r5, [r4, r2, lsl #2]
  610d88:	e584303c 	str	r3, [r4, #60]
  610d8c:	e28dd010 	add	sp, sp, #16	; 0x10
  610d90:	e8bd8070 	pop	{r4, r5, r6, pc}
