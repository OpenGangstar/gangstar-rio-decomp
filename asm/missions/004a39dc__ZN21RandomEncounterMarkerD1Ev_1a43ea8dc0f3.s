/* _ZN21RandomEncounterMarkerD1Ev
 * RandomEncounterMarker::~RandomEncounterMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24217
 * Address: 0x004a39dc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24217
 * Status: analysis listing
 */

004a39dc <_ZN21RandomEncounterMarkerD1Ev>:
  4a39dc:	e59f202c 	ldr	r2, [pc, #44]	; 4a3a10 <_ZN21RandomEncounterMarkerD1Ev+0x34>
  4a39e0:	e59f302c 	ldr	r3, [pc, #44]	; 4a3a14 <_ZN21RandomEncounterMarkerD1Ev+0x38>
  4a39e4:	e08f2002 	add	r2, pc, r2
  4a39e8:	e92d4010 	push	{r4, lr}
  4a39ec:	e7923003 	ldr	r3, [r2, r3]
  4a39f0:	e1a04000 	mov	r4, r0
  4a39f4:	e2832f45 	add	r2, r3, #276	; 0x114
  4a39f8:	e2833008 	add	r3, r3, #8	; 0x8
  4a39fc:	e5802004 	str	r2, [r0, #4]
  4a3a00:	e5803000 	str	r3, [r0]
  4a3a04:	ebfc9bd6 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a3a08:	e1a00004 	mov	r0, r4
  4a3a0c:	e8bd8010 	pop	{r4, pc}
  4a3a10:	009e1ac0 	.word	0x009e1ac0
  4a3a14:	00000824 	.word	0x00000824
