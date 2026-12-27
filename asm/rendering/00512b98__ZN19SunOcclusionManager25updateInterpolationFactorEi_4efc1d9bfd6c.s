/* _ZN19SunOcclusionManager25updateInterpolationFactorEi
 * SunOcclusionManager::updateInterpolationFactor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17860
 * Address: 0x00512b98  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 17860
 * Status: analysis listing
 */

00512b98 <_ZN19SunOcclusionManager25updateInterpolationFactorEi>:
  512b98:	e5903014 	ldr	r3, [r0, #20]
  512b9c:	e3530000 	cmp	r3, #0	; 0x0
  512ba0:	d12fff1e 	bxle	lr
  512ba4:	e0613003 	rsb	r3, r1, r3
  512ba8:	ee073a90 	fmsr	s15, r3
  512bac:	eeb87ae7 	fsitos	s14, s15
  512bb0:	eddf7a03 	flds	s15, [pc, #12]
  512bb4:	e5803014 	str	r3, [r0, #20]
  512bb8:	eec77a27 	fdivs	s15, s14, s15
  512bbc:	edc07a06 	fsts	s15, [r0, #24]
  512bc0:	e12fff1e 	bx	lr
  512bc4:	447a0000 	.word	0x447a0000
