/* _ZN16JumpParentMarkerC2Eb
 * JumpParentMarker::JumpParentMarker(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14297
 * Address: 0x004ad214  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14297
 * Status: analysis listing
 */

004ad214 <_ZN16JumpParentMarkerC2Eb>:
  4ad214:	e92d4070 	push	{r4, r5, r6, lr}
  4ad218:	e59f5058 	ldr	r5, [pc, #88]	; 4ad278 <_ZN16JumpParentMarkerC2Eb+0x64>
  4ad21c:	e1a04000 	mov	r4, r0
  4ad220:	ebfffbc9 	bl	4ac14c <_ZN12ParentMarkerC2Eb>
  4ad224:	e59f3050 	ldr	r3, [pc, #80]	; 4ad27c <_ZN16JumpParentMarkerC2Eb+0x68>
  4ad228:	e08f5005 	add	r5, pc, r5
  4ad22c:	eddf7a0f 	flds	s15, [pc, #60]
  4ad230:	e1a00004 	mov	r0, r4
  4ad234:	edc47a29 	fsts	s15, [r4, #164]
  4ad238:	edc47a27 	fsts	s15, [r4, #156]
  4ad23c:	e7953003 	ldr	r3, [r5, r3]
  4ad240:	edc47a28 	fsts	s15, [r4, #160]
  4ad244:	eddf7a0a 	flds	s15, [pc, #40]
  4ad248:	edc47a2c 	fsts	s15, [r4, #176]
  4ad24c:	e2832f47 	add	r2, r3, #284	; 0x11c
  4ad250:	edc47a2a 	fsts	s15, [r4, #168]
  4ad254:	e2833008 	add	r3, r3, #8	; 0x8
  4ad258:	e5842004 	str	r2, [r4, #4]
  4ad25c:	e5843000 	str	r3, [r4]
  4ad260:	edc47a2b 	fsts	s15, [r4, #172]
  4ad264:	e3e03000 	mvn	r3, #0	; 0x0
  4ad268:	e58430b4 	str	r3, [r4, #180]
  4ad26c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ad270:	7f7fffff 	.word	0x7f7fffff
  4ad274:	ff7fffff 	.word	0xff7fffff
  4ad278:	009d827c 	.word	0x009d827c
  4ad27c:	00003b68 	.word	0x00003b68
