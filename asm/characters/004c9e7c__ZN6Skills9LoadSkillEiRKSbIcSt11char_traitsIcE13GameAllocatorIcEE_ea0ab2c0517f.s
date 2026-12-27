/* _ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Skills::LoadSkill(int, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9916
 * Address: 0x004c9e7c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9916
 * Status: analysis listing
 */

004c9e7c <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  4c9e7c:	e92d4070 	push	{r4, r5, r6, lr}
  4c9e80:	e1a04001 	mov	r4, r1
  4c9e84:	e1a01002 	mov	r1, r2
  4c9e88:	ebfffdd0 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9e8c:	e2506000 	subs	r6, r0, #0	; 0x0
  4c9e90:	08bd8070 	popeq	{r4, r5, r6, pc}
  4c9e94:	e3540000 	cmp	r4, #0	; 0x0
  4c9e98:	d8bd8070 	pople	{r4, r5, r6, pc}
  4c9e9c:	e3a05000 	mov	r5, #0	; 0x0
  4c9ea0:	e5963004 	ldr	r3, [r6, #4]
  4c9ea4:	e2855001 	add	r5, r5, #1	; 0x1
  4c9ea8:	e353000e 	cmp	r3, #14	; 0xe
  4c9eac:	ca000009 	bgt	4c9ed8 <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5c>
  4c9eb0:	e2833001 	add	r3, r3, #1	; 0x1
  4c9eb4:	e1a00006 	mov	r0, r6
  4c9eb8:	e5863004 	str	r3, [r6, #4]
  4c9ebc:	e5963000 	ldr	r3, [r6]
  4c9ec0:	e1a0e00f 	mov	lr, pc
  4c9ec4:	e593f000 	ldr	pc, [r3]
  4c9ec8:	e5963000 	ldr	r3, [r6]
  4c9ecc:	e1a00006 	mov	r0, r6
  4c9ed0:	e1a0e00f 	mov	lr, pc
  4c9ed4:	e593f004 	ldr	pc, [r3, #4]
  4c9ed8:	e1550004 	cmp	r5, r4
  4c9edc:	1affffef 	bne	4c9ea0 <_ZN6Skills9LoadSkillEiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x24>
  4c9ee0:	e8bd8070 	pop	{r4, r5, r6, pc}
