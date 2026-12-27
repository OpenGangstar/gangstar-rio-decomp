/* _ZN13GhettoBlaster8lockTuneEPKc
 * GhettoBlaster::lockTune(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9266
 * Address: 0x004f85fc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9266
 * Status: analysis listing
 */

004f85fc <_ZN13GhettoBlaster8lockTuneEPKc>:
  4f85fc:	e92d4070 	push	{r4, r5, r6, lr}
  4f8600:	e1a04000 	mov	r4, r0
  4f8604:	e1a05001 	mov	r5, r1
  4f8608:	ebffffdc 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f860c:	e3a03001 	mov	r3, #1	; 0x1
  4f8610:	e2840f63 	add	r0, r4, #396	; 0x18c
  4f8614:	e1a01005 	mov	r1, r5
  4f8618:	e5c43189 	strb	r3, [r4, #393]
  4f861c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4f8620:	eafbf694 	b	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
