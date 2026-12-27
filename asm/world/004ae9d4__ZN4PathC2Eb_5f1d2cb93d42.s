/* _ZN4PathC2Eb
 * Path::Path(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33088
 * Address: 0x004ae9d4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33088
 * Status: analysis listing
 */

004ae9d4 <_ZN4PathC2Eb>:
  4ae9d4:	e92d4010 	push	{r4, lr}
  4ae9d8:	e1a04000 	mov	r4, r0
  4ae9dc:	eb00676a 	bl	4c878c <_ZN14TransformationC2Eb>
  4ae9e0:	eddf7a18 	flds	s15, [pc, #96]
  4ae9e4:	edc47a27 	fsts	s15, [r4, #156]
  4ae9e8:	edc47a22 	fsts	s15, [r4, #136]
  4ae9ec:	edc47a23 	fsts	s15, [r4, #140]
  4ae9f0:	edc47a24 	fsts	s15, [r4, #144]
  4ae9f4:	edc47a25 	fsts	s15, [r4, #148]
  4ae9f8:	edc47a26 	fsts	s15, [r4, #152]
  4ae9fc:	eef77a00 	fconsts	s15, #112
  4aea00:	e59f3044 	ldr	r3, [pc, #68]	; 4aea4c <_ZN4PathC2Eb+0x78>
  4aea04:	e1a00004 	mov	r0, r4
  4aea08:	e59f2040 	ldr	r2, [pc, #64]	; 4aea50 <_ZN4PathC2Eb+0x7c>
  4aea0c:	e08f3003 	add	r3, pc, r3
  4aea10:	e7932002 	ldr	r2, [r3, r2]
  4aea14:	e2823f45 	add	r3, r2, #276	; 0x114
  4aea18:	e2822008 	add	r2, r2, #8	; 0x8
  4aea1c:	e5843004 	str	r3, [r4, #4]
  4aea20:	e3a03000 	mov	r3, #0	; 0x0
  4aea24:	e5842000 	str	r2, [r4]
  4aea28:	e58430b8 	str	r3, [r4, #184]
  4aea2c:	edc47a28 	fsts	s15, [r4, #160]
  4aea30:	e58430a4 	str	r3, [r4, #164]
  4aea34:	e58430a8 	str	r3, [r4, #168]
  4aea38:	e58430ac 	str	r3, [r4, #172]
  4aea3c:	e58430b0 	str	r3, [r4, #176]
  4aea40:	e58430b4 	str	r3, [r4, #180]
  4aea44:	e8bd8010 	pop	{r4, pc}
  4aea48:	00000000 	.word	0x00000000
  4aea4c:	009d6a98 	.word	0x009d6a98
  4aea50:	00000604 	.word	0x00000604
