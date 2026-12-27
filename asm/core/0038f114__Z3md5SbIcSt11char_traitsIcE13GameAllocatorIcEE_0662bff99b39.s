/* _Z3md5SbIcSt11char_traitsIcE13GameAllocatorIcEE
 * md5(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24863
 * Address: 0x0038f114  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:md5
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24863
 * Status: analysis listing
 */

0038f114 <_Z3md5SbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  38f114:	e92d4010 	push	{r4, lr}
  38f118:	e5913000 	ldr	r3, [r1]
  38f11c:	e24dd008 	sub	sp, sp, #8	; 0x8
  38f120:	e1a04000 	mov	r4, r0
  38f124:	e1a0100d 	mov	r1, sp
  38f128:	e28d2004 	add	r2, sp, #4	; 0x4
  38f12c:	e243000c 	sub	r0, r3, #12	; 0xc
  38f130:	eb01d7da 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  38f134:	e5840000 	str	r0, [r4]
  38f138:	e1a00004 	mov	r0, r4
  38f13c:	e28dd008 	add	sp, sp, #8	; 0x8
  38f140:	e8bd8010 	pop	{r4, pc}
