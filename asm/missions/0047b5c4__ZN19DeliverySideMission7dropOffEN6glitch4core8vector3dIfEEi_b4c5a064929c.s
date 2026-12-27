/* _ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi
 * DeliverySideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31032
 * Address: 0x0047b5c4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31032
 * Status: analysis listing
 */

0047b5c4 <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  47b5c4:	e92d4010 	push	{r4, lr}
  47b5c8:	e1a03001 	mov	r3, r1
  47b5cc:	e5901034 	ldr	r1, [r0, #52]
  47b5d0:	e24dd010 	sub	sp, sp, #16	; 0x10
  47b5d4:	e1a04000 	mov	r4, r0
  47b5d8:	e3510000 	cmp	r1, #0	; 0x0
  47b5dc:	0a000009 	beq	47b608 <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi+0x44>
  47b5e0:	e28d0004 	add	r0, sp, #4	; 0x4
  47b5e4:	edd37a02 	flds	s15, [r3, #8]
  47b5e8:	edcd7a03 	fsts	s15, [sp, #12]
  47b5ec:	edd37a00 	flds	s15, [r3]
  47b5f0:	edcd7a01 	fsts	s15, [sp, #4]
  47b5f4:	edd37a01 	flds	s15, [r3, #4]
  47b5f8:	edcd7a02 	fsts	s15, [sp, #8]
  47b5fc:	eb000226 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47b600:	e3500000 	cmp	r0, #0	; 0x0
  47b604:	1a000002 	bne	47b614 <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi+0x50>
  47b608:	e3a00000 	mov	r0, #0	; 0x0
  47b60c:	e28dd010 	add	sp, sp, #16	; 0x10
  47b610:	e8bd8010 	pop	{r4, pc}
  47b614:	e2840034 	add	r0, r4, #52	; 0x34
  47b618:	eb00003e 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47b61c:	e3a00001 	mov	r0, #1	; 0x1
  47b620:	eafffff9 	b	47b60c <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi+0x48>
