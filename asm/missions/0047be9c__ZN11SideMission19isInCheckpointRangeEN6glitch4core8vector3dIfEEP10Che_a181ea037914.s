/* _ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint
 * SideMission::isInCheckpointRange(glitch::core::vector3d<float>, Checkpoint*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24321
 * Address: 0x0047be9c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24321
 * Status: analysis listing
 */

0047be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>:
  47be9c:	e92d4030 	push	{r4, r5, lr}
  47bea0:	e24dd014 	sub	sp, sp, #20	; 0x14
  47bea4:	e1a04000 	mov	r4, r0
  47bea8:	e5913000 	ldr	r3, [r1]
  47beac:	e28d0004 	add	r0, sp, #4	; 0x4
  47beb0:	e1a05001 	mov	r5, r1
  47beb4:	e1a0e00f 	mov	lr, pc
  47beb8:	e593f06c 	ldr	pc, [r3, #108]
  47bebc:	ed947a01 	flds	s14, [r4, #4]
  47bec0:	eddd7a02 	flds	s15, [sp, #8]
  47bec4:	ee777a67 	fsubs	s15, s14, s15
  47bec8:	edd46a00 	flds	s13, [r4]
  47becc:	ed9d7a01 	flds	s14, [sp, #4]
  47bed0:	edd45a02 	flds	s11, [r4, #8]
  47bed4:	ed956a22 	flds	s12, [r5, #136]
  47bed8:	ee677aa7 	fmuls	s15, s15, s15
  47bedc:	ee766ac7 	fsubs	s13, s13, s14
  47bee0:	ed9d7a03 	flds	s14, [sp, #12]
  47bee4:	ee467aa6 	fmacs	s15, s13, s13
  47bee8:	ee357ac7 	fsubs	s14, s11, s14
  47beec:	ee477a07 	fmacs	s15, s14, s14
  47bef0:	eef17ae7 	fsqrts	s15, s15
  47bef4:	eeb87ac6 	fsitos	s14, s12
  47bef8:	eeb47ae7 	fcmpes	s14, s15
  47befc:	eef1fa10 	fmstat
  47bf00:	b3a00000 	movlt	r0, #0	; 0x0
  47bf04:	a3a00001 	movge	r0, #1	; 0x1
  47bf08:	e28dd014 	add	sp, sp, #20	; 0x14
  47bf0c:	e8bd8030 	pop	{r4, r5, pc}
