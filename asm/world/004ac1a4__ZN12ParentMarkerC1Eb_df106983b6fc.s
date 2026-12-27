/* _ZN12ParentMarkerC1Eb
 * ParentMarker::ParentMarker(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8293
 * Address: 0x004ac1a4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 8293
 * Status: analysis listing
 */

004ac1a4 <_ZN12ParentMarkerC1Eb>:
  4ac1a4:	e92d4070 	push	{r4, r5, r6, lr}
  4ac1a8:	e59f5044 	ldr	r5, [pc, #68]	; 4ac1f4 <_ZN12ParentMarkerC1Eb+0x50>
  4ac1ac:	e1a04000 	mov	r4, r0
  4ac1b0:	eb007175 	bl	4c878c <_ZN14TransformationC2Eb>
  4ac1b4:	e59f203c 	ldr	r2, [pc, #60]	; 4ac1f8 <_ZN12ParentMarkerC1Eb+0x54>
  4ac1b8:	e08f5005 	add	r5, pc, r5
  4ac1bc:	e3a03000 	mov	r3, #0	; 0x0
  4ac1c0:	e3e01000 	mvn	r1, #0	; 0x0
  4ac1c4:	e1a00004 	mov	r0, r4
  4ac1c8:	e5841098 	str	r1, [r4, #152]
  4ac1cc:	e7952002 	ldr	r2, [r5, r2]
  4ac1d0:	e5843094 	str	r3, [r4, #148]
  4ac1d4:	e2821f46 	add	r1, r2, #280	; 0x118
  4ac1d8:	e5843088 	str	r3, [r4, #136]
  4ac1dc:	e2822008 	add	r2, r2, #8	; 0x8
  4ac1e0:	e5841004 	str	r1, [r4, #4]
  4ac1e4:	e5842000 	str	r2, [r4]
  4ac1e8:	e584308c 	str	r3, [r4, #140]
  4ac1ec:	e5843090 	str	r3, [r4, #144]
  4ac1f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ac1f4:	009d92ec 	.word	0x009d92ec
  4ac1f8:	00001df4 	.word	0x00001df4
