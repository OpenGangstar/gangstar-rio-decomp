/* _ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Skills::DowngradeSkill(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22092
 * Address: 0x004c9e24  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22092
 * Status: analysis listing
 */

004c9e24 <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  4c9e24:	e92d4070 	push	{r4, r5, r6, lr}
  4c9e28:	e1a04000 	mov	r4, r0
  4c9e2c:	ebfffde7 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9e30:	e2505000 	subs	r5, r0, #0	; 0x0
  4c9e34:	01a00005 	moveq	r0, r5
  4c9e38:	08bd8070 	popeq	{r4, r5, r6, pc}
  4c9e3c:	e5953004 	ldr	r3, [r5, #4]
  4c9e40:	e3530000 	cmp	r3, #0	; 0x0
  4c9e44:	da000008 	ble	4c9e6c <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x48>
  4c9e48:	e2433001 	sub	r3, r3, #1	; 0x1
  4c9e4c:	e5853004 	str	r3, [r5, #4]
  4c9e50:	e5953000 	ldr	r3, [r5]
  4c9e54:	e1a0e00f 	mov	lr, pc
  4c9e58:	e593f000 	ldr	pc, [r3]
  4c9e5c:	e1a00005 	mov	r0, r5
  4c9e60:	e5953000 	ldr	r3, [r5]
  4c9e64:	e1a0e00f 	mov	lr, pc
  4c9e68:	e593f008 	ldr	pc, [r3, #8]
  4c9e6c:	e1a00004 	mov	r0, r4
  4c9e70:	eb00002a 	bl	4c9f20 <_ZN6Skills13AddSkillPointEv>
  4c9e74:	e3a00001 	mov	r0, #1	; 0x1
  4c9e78:	e8bd8070 	pop	{r4, r5, r6, pc}
