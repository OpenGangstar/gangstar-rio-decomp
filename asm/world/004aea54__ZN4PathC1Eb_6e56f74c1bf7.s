/* _ZN4PathC1Eb
 * Path::Path(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3542
 * Address: 0x004aea54  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3542
 * Status: analysis listing
 */

004aea54 <_ZN4PathC1Eb>:
  4aea54:	e92d4010 	push	{r4, lr}
  4aea58:	e1a04000 	mov	r4, r0
  4aea5c:	eb00674a 	bl	4c878c <_ZN14TransformationC2Eb>
  4aea60:	eddf7a18 	flds	s15, [pc, #96]
  4aea64:	edc47a27 	fsts	s15, [r4, #156]
  4aea68:	edc47a22 	fsts	s15, [r4, #136]
  4aea6c:	edc47a23 	fsts	s15, [r4, #140]
  4aea70:	edc47a24 	fsts	s15, [r4, #144]
  4aea74:	edc47a25 	fsts	s15, [r4, #148]
  4aea78:	edc47a26 	fsts	s15, [r4, #152]
  4aea7c:	eef77a00 	fconsts	s15, #112
  4aea80:	e59f3044 	ldr	r3, [pc, #68]	; 4aeacc <_ZN4PathC1Eb+0x78>
  4aea84:	e1a00004 	mov	r0, r4
  4aea88:	e59f2040 	ldr	r2, [pc, #64]	; 4aead0 <_ZN4PathC1Eb+0x7c>
  4aea8c:	e08f3003 	add	r3, pc, r3
  4aea90:	e7932002 	ldr	r2, [r3, r2]
  4aea94:	e2823f45 	add	r3, r2, #276	; 0x114
  4aea98:	e2822008 	add	r2, r2, #8	; 0x8
  4aea9c:	e5843004 	str	r3, [r4, #4]
  4aeaa0:	e3a03000 	mov	r3, #0	; 0x0
  4aeaa4:	e5842000 	str	r2, [r4]
  4aeaa8:	e58430b8 	str	r3, [r4, #184]
  4aeaac:	edc47a28 	fsts	s15, [r4, #160]
  4aeab0:	e58430a4 	str	r3, [r4, #164]
  4aeab4:	e58430a8 	str	r3, [r4, #168]
  4aeab8:	e58430ac 	str	r3, [r4, #172]
  4aeabc:	e58430b0 	str	r3, [r4, #176]
  4aeac0:	e58430b4 	str	r3, [r4, #180]
  4aeac4:	e8bd8010 	pop	{r4, pc}
  4aeac8:	00000000 	.word	0x00000000
  4aeacc:	009d6a18 	.word	0x009d6a18
  4aead0:	00000604 	.word	0x00000604
