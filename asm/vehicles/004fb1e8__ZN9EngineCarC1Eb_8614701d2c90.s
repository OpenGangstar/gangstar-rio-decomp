/* _ZN9EngineCarC1Eb
 * EngineCar::EngineCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24595
 * Address: 0x004fb1e8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24595
 * Status: analysis listing
 */

004fb1e8 <_ZN9EngineCarC1Eb>:
  4fb1e8:	e92d4010 	push	{r4, lr}
  4fb1ec:	e1a04000 	mov	r4, r0
  4fb1f0:	ebfffade 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fb1f4:	eddf7a18 	flds	s15, [pc, #96]
  4fb1f8:	edc47a60 	fsts	s15, [r4, #384]
  4fb1fc:	eef37a04 	fconsts	s15, #52
  4fb200:	e59f1058 	ldr	r1, [pc, #88]	; 4fb260 <_ZN9EngineCarC1Eb+0x78>
  4fb204:	e59f2058 	ldr	r2, [pc, #88]	; 4fb264 <_ZN9EngineCarC1Eb+0x7c>
  4fb208:	e3a03000 	mov	r3, #0	; 0x0
  4fb20c:	e08f1001 	add	r1, pc, r1
  4fb210:	e3a0c001 	mov	ip, #1	; 0x1
  4fb214:	e1a00004 	mov	r0, r4
  4fb218:	e5843178 	str	r3, [r4, #376]
  4fb21c:	e7912002 	ldr	r2, [r1, r2]
  4fb220:	e3001bb8 	movw	r1, #3000	; 0xbb8
  4fb224:	e5c4c17c 	strb	ip, [r4, #380]
  4fb228:	e5841160 	str	r1, [r4, #352]
  4fb22c:	e2821f5d 	add	r1, r2, #372	; 0x174
  4fb230:	e5843158 	str	r3, [r4, #344]
  4fb234:	e2822008 	add	r2, r2, #8	; 0x8
  4fb238:	e5841004 	str	r1, [r4, #4]
  4fb23c:	e5842000 	str	r2, [r4]
  4fb240:	edc47a5b 	fsts	s15, [r4, #364]
  4fb244:	e5c4c15c 	strb	ip, [r4, #348]
  4fb248:	e5843164 	str	r3, [r4, #356]
  4fb24c:	e5c4c169 	strb	ip, [r4, #361]
  4fb250:	e5843170 	str	r3, [r4, #368]
  4fb254:	e5843174 	str	r3, [r4, #372]
  4fb258:	e8bd8010 	pop	{r4, pc}
  4fb25c:	00000000 	.word	0x00000000
  4fb260:	0098a298 	.word	0x0098a298
  4fb264:	000048e0 	.word	0x000048e0
