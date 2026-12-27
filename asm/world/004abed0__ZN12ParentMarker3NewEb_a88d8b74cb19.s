/* _ZN12ParentMarker3NewEb
 * ParentMarker::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16908
 * Address: 0x004abed0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 16908
 * Status: analysis listing
 */

004abed0 <_ZN12ParentMarker3NewEb>:
  4abed0:	e59f102c 	ldr	r1, [pc, #44]	; 4abf04 <_ZN12ParentMarker3NewEb+0x34>
  4abed4:	e3a020e3 	mov	r2, #227	; 0xe3
  4abed8:	e92d4070 	push	{r4, r5, r6, lr}
  4abedc:	e3a03001 	mov	r3, #1	; 0x1
  4abee0:	e1a04000 	mov	r4, r0
  4abee4:	e08f1001 	add	r1, pc, r1
  4abee8:	e3a0009c 	mov	r0, #156	; 0x9c
  4abeec:	ebfb80ee 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4abef0:	e1a01004 	mov	r1, r4
  4abef4:	e1a05000 	mov	r5, r0
  4abef8:	eb0000a9 	bl	4ac1a4 <_ZN12ParentMarkerC1Eb>
  4abefc:	e1a00005 	mov	r0, r5
  4abf00:	e8bd8070 	pop	{r4, r5, r6, pc}
  4abf04:	008819c8 	.word	0x008819c8
