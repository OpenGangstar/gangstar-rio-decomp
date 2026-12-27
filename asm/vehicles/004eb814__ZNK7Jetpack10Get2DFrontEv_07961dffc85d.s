/* _ZNK7Jetpack10Get2DFrontEv
 * Jetpack::Get2DFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5703
 * Address: 0x004eb814  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 5703
 * Status: analysis listing
 */

004eb814 <_ZNK7Jetpack10Get2DFrontEv>:
  4eb814:	e2812e8a 	add	r2, r1, #2208	; 0x8a0
  4eb818:	e2822008 	add	r2, r2, #8	; 0x8
  4eb81c:	edd27a00 	flds	s15, [r2]
  4eb820:	e2812e8a 	add	r2, r1, #2208	; 0x8a0
  4eb824:	edc07a00 	fsts	s15, [r0]
  4eb828:	e282200c 	add	r2, r2, #12	; 0xc
  4eb82c:	e2811e8b 	add	r1, r1, #2224	; 0x8b0
  4eb830:	edd27a00 	flds	s15, [r2]
  4eb834:	edc07a01 	fsts	s15, [r0, #4]
  4eb838:	edd17a00 	flds	s15, [r1]
  4eb83c:	edc07a02 	fsts	s15, [r0, #8]
  4eb840:	e12fff1e 	bx	lr
