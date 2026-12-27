/* _ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Skills::UpgradeSkill(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20311
 * Address: 0x004c9dbc  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20311
 * Status: analysis listing
 */

004c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  4c9dbc:	e92d4070 	push	{r4, r5, r6, lr}
  4c9dc0:	e1a04000 	mov	r4, r0
  4c9dc4:	ebfffe01 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9dc8:	e2505000 	subs	r5, r0, #0	; 0x0
  4c9dcc:	0a000002 	beq	4c9ddc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x20>
  4c9dd0:	e1d432b0 	ldrh	r3, [r4, #32]
  4c9dd4:	e3530000 	cmp	r3, #0	; 0x0
  4c9dd8:	1a000001 	bne	4c9de4 <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  4c9ddc:	e3a00000 	mov	r0, #0	; 0x0
  4c9de0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c9de4:	e5953004 	ldr	r3, [r5, #4]
  4c9de8:	e353000e 	cmp	r3, #14	; 0xe
  4c9dec:	ca000008 	bgt	4c9e14 <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x58>
  4c9df0:	e2833001 	add	r3, r3, #1	; 0x1
  4c9df4:	e5853004 	str	r3, [r5, #4]
  4c9df8:	e5953000 	ldr	r3, [r5]
  4c9dfc:	e1a0e00f 	mov	lr, pc
  4c9e00:	e593f000 	ldr	pc, [r3]
  4c9e04:	e1a00005 	mov	r0, r5
  4c9e08:	e5953000 	ldr	r3, [r5]
  4c9e0c:	e1a0e00f 	mov	lr, pc
  4c9e10:	e593f004 	ldr	pc, [r3, #4]
  4c9e14:	e1a00004 	mov	r0, r4
  4c9e18:	eb000053 	bl	4c9f6c <_ZN6Skills15MinusSkillPointEv>
  4c9e1c:	e3a00001 	mov	r0, #1	; 0x1
  4c9e20:	e8bd8070 	pop	{r4, r5, r6, pc}
