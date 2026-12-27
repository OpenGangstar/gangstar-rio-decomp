/* _ZN19DeliverySideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * DeliverySideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7590
 * Address: 0x0047b3ec  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7590
 * Status: analysis listing
 */

0047b3ec <_ZN19DeliverySideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  47b3ec:	e92d4010 	push	{r4, lr}
  47b3f0:	e1a0e000 	mov	lr, r0
  47b3f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  47b3f8:	e1a0c001 	mov	ip, r1
  47b3fc:	e58e2008 	str	r2, [lr, #8]
  47b400:	e1a04003 	mov	r4, r3
  47b404:	e2800028 	add	r0, r0, #40	; 0x28
  47b408:	e28d1004 	add	r1, sp, #4	; 0x4
  47b40c:	eddc7a02 	flds	s15, [ip, #8]
  47b410:	edcd7a03 	fsts	s15, [sp, #12]
  47b414:	eddc7a00 	flds	s15, [ip]
  47b418:	edcd7a01 	fsts	s15, [sp, #4]
  47b41c:	eddc7a01 	flds	s15, [ip, #4]
  47b420:	edcd7a02 	fsts	s15, [sp, #8]
  47b424:	eb00019a 	bl	47ba94 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE>
  47b428:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47b42c:	e34f3fff 	movt	r3, #65535	; 0xffff
  47b430:	e5843000 	str	r3, [r4]
  47b434:	eddf7a03 	flds	s15, [pc, #12]
  47b438:	e59d3018 	ldr	r3, [sp, #24]
  47b43c:	edc37a00 	fsts	s15, [r3]
  47b440:	e28dd010 	add	sp, sp, #16	; 0x10
  47b444:	e8bd8010 	pop	{r4, pc}
  47b448:	00000000 	.word	0x00000000
