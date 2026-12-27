/* _ZN11PostEffects21setZoneSpecificValuesERK20ZonePostEffectsParam
 * PostEffects::setZoneSpecificValues(ZonePostEffectsParam const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27390
 * Address: 0x0050c758  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 27390
 * Status: analysis listing
 */

0050c758 <_ZN11PostEffects21setZoneSpecificValuesERK20ZonePostEffectsParam>:
  50c758:	e59f3068 	ldr	r3, [pc, #104]	; 50c7c8 <_ZN11PostEffects21setZoneSpecificValuesERK20ZonePostEffectsParam+0x70>
  50c75c:	e79f3003 	ldr	r3, [pc, r3]
  50c760:	e5933000 	ldr	r3, [r3]
  50c764:	e5d3310d 	ldrb	r3, [r3, #269]
  50c768:	e3530000 	cmp	r3, #0	; 0x0
  50c76c:	012fff1e 	bxeq	lr
  50c770:	e5903010 	ldr	r3, [r0, #16]
  50c774:	e3530000 	cmp	r3, #0	; 0x0
  50c778:	012fff1e 	bxeq	lr
  50c77c:	edd17a01 	flds	s15, [r1, #4]
  50c780:	edc37a02 	fsts	s15, [r3, #8]
  50c784:	edd17a02 	flds	s15, [r1, #8]
  50c788:	edc37a03 	fsts	s15, [r3, #12]
  50c78c:	edd17a03 	flds	s15, [r1, #12]
  50c790:	edc37a04 	fsts	s15, [r3, #16]
  50c794:	edd17a04 	flds	s15, [r1, #16]
  50c798:	edc37a05 	fsts	s15, [r3, #20]
  50c79c:	edd17a05 	flds	s15, [r1, #20]
  50c7a0:	edc37a06 	fsts	s15, [r3, #24]
  50c7a4:	edd17a06 	flds	s15, [r1, #24]
  50c7a8:	edc37a07 	fsts	s15, [r3, #28]
  50c7ac:	edd17a07 	flds	s15, [r1, #28]
  50c7b0:	edc37a08 	fsts	s15, [r3, #32]
  50c7b4:	edd17a08 	flds	s15, [r1, #32]
  50c7b8:	edc37a09 	fsts	s15, [r3, #36]
  50c7bc:	edd17a09 	flds	s15, [r1, #36]
  50c7c0:	edc37a0a 	fsts	s15, [r3, #40]
  50c7c4:	e12fff1e 	bx	lr
  50c7c8:	0097a740 	.word	0x0097a740
