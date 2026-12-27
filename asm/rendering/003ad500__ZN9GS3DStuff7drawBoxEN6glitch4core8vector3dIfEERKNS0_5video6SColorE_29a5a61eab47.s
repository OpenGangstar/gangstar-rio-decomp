/* _ZN9GS3DStuff7drawBoxEN6glitch4core8vector3dIfEERKNS0_5video6SColorE
 * GS3DStuff::drawBox(glitch::core::vector3d<float>, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17604
 * Address: 0x003ad500  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 17604
 * Status: analysis listing
 */

003ad500 <_ZN9GS3DStuff7drawBoxEN6glitch4core8vector3dIfEERKNS0_5video6SColorE>:
  3ad500:	eef17a04 	fconsts	s15, #20
  3ad504:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  3ad508:	ed907a02 	flds	s14, [r0, #8]
  3ad50c:	ed906a00 	flds	s12, [r0]
  3ad510:	edd06a01 	flds	s13, [r0, #4]
  3ad514:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3ad518:	e1a0000d 	mov	r0, sp
  3ad51c:	ee775a27 	fadds	s11, s14, s15
  3ad520:	ee365a27 	fadds	s10, s12, s15
  3ad524:	edcd5a05 	fsts	s11, [sp, #20]
  3ad528:	ee366a67 	fsubs	s12, s12, s15
  3ad52c:	ed8d5a03 	fsts	s10, [sp, #12]
  3ad530:	ee765aa7 	fadds	s11, s13, s15
  3ad534:	ed8d6a00 	fsts	s12, [sp]
  3ad538:	ee766ae7 	fsubs	s13, s13, s15
  3ad53c:	edcd5a04 	fsts	s11, [sp, #16]
  3ad540:	ee777a67 	fsubs	s15, s14, s15
  3ad544:	edcd6a01 	fsts	s13, [sp, #4]
  3ad548:	edcd7a02 	fsts	s15, [sp, #8]
  3ad54c:	ebffff8e 	bl	3ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>
  3ad550:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3ad554:	e8bd8000 	pop	{pc}
