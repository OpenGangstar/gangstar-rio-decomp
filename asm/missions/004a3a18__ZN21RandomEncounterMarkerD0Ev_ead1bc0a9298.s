/* _ZN21RandomEncounterMarkerD0Ev
 * RandomEncounterMarker::~RandomEncounterMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6303
 * Address: 0x004a3a18  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6303
 * Status: analysis listing
 */

004a3a18 <_ZN21RandomEncounterMarkerD0Ev>:
  4a3a18:	e59f2034 	ldr	r2, [pc, #52]	; 4a3a54 <_ZN21RandomEncounterMarkerD0Ev+0x3c>
  4a3a1c:	e59f3034 	ldr	r3, [pc, #52]	; 4a3a58 <_ZN21RandomEncounterMarkerD0Ev+0x40>
  4a3a20:	e08f2002 	add	r2, pc, r2
  4a3a24:	e92d4010 	push	{r4, lr}
  4a3a28:	e7923003 	ldr	r3, [r2, r3]
  4a3a2c:	e1a04000 	mov	r4, r0
  4a3a30:	e2832f45 	add	r2, r3, #276	; 0x114
  4a3a34:	e2833008 	add	r3, r3, #8	; 0x8
  4a3a38:	e5802004 	str	r2, [r0, #4]
  4a3a3c:	e5803000 	str	r3, [r0]
  4a3a40:	ebfc9bc7 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a3a44:	e1a00004 	mov	r0, r4
  4a3a48:	ebfba305 	bl	38c664 <_ZdlPv>
  4a3a4c:	e1a00004 	mov	r0, r4
  4a3a50:	e8bd8010 	pop	{r4, pc}
  4a3a54:	009e1a84 	.word	0x009e1a84
  4a3a58:	00000824 	.word	0x00000824
