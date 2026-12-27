/* _ZN9EngineCarC2Eb
 * EngineCar::EngineCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13300
 * Address: 0x004fb168  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13300
 * Status: analysis listing
 */

004fb168 <_ZN9EngineCarC2Eb>:
  4fb168:	e92d4010 	push	{r4, lr}
  4fb16c:	e1a04000 	mov	r4, r0
  4fb170:	ebfffafe 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fb174:	eddf7a18 	flds	s15, [pc, #96]
  4fb178:	edc47a60 	fsts	s15, [r4, #384]
  4fb17c:	eef37a04 	fconsts	s15, #52
  4fb180:	e59f1058 	ldr	r1, [pc, #88]	; 4fb1e0 <_ZN9EngineCarC2Eb+0x78>
  4fb184:	e59f2058 	ldr	r2, [pc, #88]	; 4fb1e4 <_ZN9EngineCarC2Eb+0x7c>
  4fb188:	e3a03000 	mov	r3, #0	; 0x0
  4fb18c:	e08f1001 	add	r1, pc, r1
  4fb190:	e3a0c001 	mov	ip, #1	; 0x1
  4fb194:	e1a00004 	mov	r0, r4
  4fb198:	e5843178 	str	r3, [r4, #376]
  4fb19c:	e7912002 	ldr	r2, [r1, r2]
  4fb1a0:	e3001bb8 	movw	r1, #3000	; 0xbb8
  4fb1a4:	e5c4c17c 	strb	ip, [r4, #380]
  4fb1a8:	e5841160 	str	r1, [r4, #352]
  4fb1ac:	e2821f5d 	add	r1, r2, #372	; 0x174
  4fb1b0:	e5843158 	str	r3, [r4, #344]
  4fb1b4:	e2822008 	add	r2, r2, #8	; 0x8
  4fb1b8:	e5841004 	str	r1, [r4, #4]
  4fb1bc:	e5842000 	str	r2, [r4]
  4fb1c0:	edc47a5b 	fsts	s15, [r4, #364]
  4fb1c4:	e5c4c15c 	strb	ip, [r4, #348]
  4fb1c8:	e5843164 	str	r3, [r4, #356]
  4fb1cc:	e5c4c169 	strb	ip, [r4, #361]
  4fb1d0:	e5843170 	str	r3, [r4, #368]
  4fb1d4:	e5843174 	str	r3, [r4, #372]
  4fb1d8:	e8bd8010 	pop	{r4, pc}
  4fb1dc:	00000000 	.word	0x00000000
  4fb1e0:	0098a318 	.word	0x0098a318
  4fb1e4:	000048e0 	.word	0x000048e0
