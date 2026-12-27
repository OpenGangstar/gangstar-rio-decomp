/* _ZN21RandomEncounterMarker3NewEb
 * RandomEncounterMarker::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24214
 * Address: 0x004c85f8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24214
 * Status: analysis listing
 */

004c85f8 <_ZN21RandomEncounterMarker3NewEb>:
  4c85f8:	e59f104c 	ldr	r1, [pc, #76]	; 4c864c <_ZN21RandomEncounterMarker3NewEb+0x54>
  4c85fc:	e3a020e3 	mov	r2, #227	; 0xe3
  4c8600:	e92d4070 	push	{r4, r5, r6, lr}
  4c8604:	e3a03001 	mov	r3, #1	; 0x1
  4c8608:	e1a04000 	mov	r4, r0
  4c860c:	e08f1001 	add	r1, pc, r1
  4c8610:	e3a00088 	mov	r0, #136	; 0x88
  4c8614:	ebfb0f24 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c8618:	e1a01004 	mov	r1, r4
  4c861c:	e59f402c 	ldr	r4, [pc, #44]	; 4c8650 <_ZN21RandomEncounterMarker3NewEb+0x58>
  4c8620:	e08f4004 	add	r4, pc, r4
  4c8624:	e1a05000 	mov	r5, r0
  4c8628:	eb000057 	bl	4c878c <_ZN14TransformationC2Eb>
  4c862c:	e59f3020 	ldr	r3, [pc, #32]	; 4c8654 <_ZN21RandomEncounterMarker3NewEb+0x5c>
  4c8630:	e1a00005 	mov	r0, r5
  4c8634:	e7943003 	ldr	r3, [r4, r3]
  4c8638:	e2832f45 	add	r2, r3, #276	; 0x114
  4c863c:	e2833008 	add	r3, r3, #8	; 0x8
  4c8640:	e5852004 	str	r2, [r5, #4]
  4c8644:	e5853000 	str	r3, [r5]
  4c8648:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c864c:	008652a0 	.word	0x008652a0
  4c8650:	009bce84 	.word	0x009bce84
  4c8654:	00000cec 	.word	0x00000cec
