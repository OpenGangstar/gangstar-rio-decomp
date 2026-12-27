/* _ZN9FPSCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * FPSCamera::scroll(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20251
 * Address: 0x00507d44  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20251
 * Status: analysis listing
 */

00507d44 <_ZN9FPSCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  507d44:	e5913000 	ldr	r3, [r1]
  507d48:	e5933008 	ldr	r3, [r3, #8]
  507d4c:	e1d320f0 	ldrsh	r2, [r3]
  507d50:	e1d330f2 	ldrsh	r3, [r3, #2]
  507d54:	e580205c 	str	r2, [r0, #92]
  507d58:	e5803060 	str	r3, [r0, #96]
  507d5c:	e12fff1e 	bx	lr
