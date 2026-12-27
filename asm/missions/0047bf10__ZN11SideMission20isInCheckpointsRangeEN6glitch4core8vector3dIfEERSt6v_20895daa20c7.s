/* _ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE
 * SideMission::isInCheckpointsRange(glitch::core::vector3d<float>, std::vector<Checkpoint*, GameAllocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1690
 * Address: 0x0047bf10  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1690
 * Status: analysis listing
 */

0047bf10 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE>:
  47bf10:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  47bf14:	e891000c 	ldm	r1, {r2, r3}
  47bf18:	e24dd014 	sub	sp, sp, #20	; 0x14
  47bf1c:	e1a06001 	mov	r6, r1
  47bf20:	e1a05000 	mov	r5, r0
  47bf24:	e0623003 	rsb	r3, r2, r3
  47bf28:	e1b03123 	lsrs	r3, r3, #2
  47bf2c:	0a000017 	beq	47bf90 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE+0x80>
  47bf30:	e3a03000 	mov	r3, #0	; 0x0
  47bf34:	e28d7004 	add	r7, sp, #4	; 0x4
  47bf38:	e1a04003 	mov	r4, r3
  47bf3c:	ea000004 	b	47bf54 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE+0x44>
  47bf40:	e5961004 	ldr	r1, [r6, #4]
  47bf44:	e5962000 	ldr	r2, [r6]
  47bf48:	e0621001 	rsb	r1, r2, r1
  47bf4c:	e1540141 	cmp	r4, r1, asr #2
  47bf50:	2a00000e 	bcs	47bf90 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE+0x80>
  47bf54:	edd57a00 	flds	s15, [r5]
  47bf58:	e1a00007 	mov	r0, r7
  47bf5c:	edcd7a01 	fsts	s15, [sp, #4]
  47bf60:	edd57a01 	flds	s15, [r5, #4]
  47bf64:	edcd7a02 	fsts	s15, [sp, #8]
  47bf68:	edd57a02 	flds	s15, [r5, #8]
  47bf6c:	edcd7a03 	fsts	s15, [sp, #12]
  47bf70:	e7921103 	ldr	r1, [r2, r3, lsl #2]
  47bf74:	ebffffc8 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47bf78:	e2844001 	add	r4, r4, #1	; 0x1
  47bf7c:	e1a03004 	mov	r3, r4
  47bf80:	e3500000 	cmp	r0, #0	; 0x0
  47bf84:	0affffed 	beq	47bf40 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE+0x30>
  47bf88:	e3a00001 	mov	r0, #1	; 0x1
  47bf8c:	ea000000 	b	47bf94 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE+0x84>
  47bf90:	e3a00000 	mov	r0, #0	; 0x0
  47bf94:	e28dd014 	add	sp, sp, #20	; 0x14
  47bf98:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
