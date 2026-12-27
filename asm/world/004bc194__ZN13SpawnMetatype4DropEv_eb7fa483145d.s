/* _ZN13SpawnMetatype4DropEv
 * SpawnMetatype::Drop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18460
 * Address: 0x004bc194  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMetatype
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18460
 * Status: analysis listing
 */

004bc194 <_ZN13SpawnMetatype4DropEv>:
  4bc194:	e59f309c 	ldr	r3, [pc, #156]	; 4bc238 <_ZN13SpawnMetatype4DropEv+0xa4>
  4bc198:	e59f109c 	ldr	r1, [pc, #156]	; 4bc23c <_ZN13SpawnMetatype4DropEv+0xa8>
  4bc19c:	e08f3003 	add	r3, pc, r3
  4bc1a0:	e92d4070 	push	{r4, r5, r6, lr}
  4bc1a4:	e5902000 	ldr	r2, [r0]
  4bc1a8:	e7936001 	ldr	r6, [r3, r1]
  4bc1ac:	e1a04000 	mov	r4, r0
  4bc1b0:	e1a01302 	lsl	r1, r2, #6
  4bc1b4:	e5963010 	ldr	r3, [r6, #16]
  4bc1b8:	e0412182 	sub	r2, r1, r2, lsl #3
  4bc1bc:	e0832002 	add	r2, r3, r2
  4bc1c0:	e5d23020 	ldrb	r3, [r2, #32]
  4bc1c4:	e3530000 	cmp	r3, #0	; 0x0
  4bc1c8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bc1cc:	e590302c 	ldr	r3, [r0, #44]
  4bc1d0:	e3530000 	cmp	r3, #0	; 0x0
  4bc1d4:	d8bd8070 	pople	{r4, r5, r6, pc}
  4bc1d8:	e2433001 	sub	r3, r3, #1	; 0x1
  4bc1dc:	e580302c 	str	r3, [r0, #44]
  4bc1e0:	e3530000 	cmp	r3, #0	; 0x0
  4bc1e4:	18bd8070 	popne	{r4, r5, r6, pc}
  4bc1e8:	ea000009 	b	4bc214 <_ZN13SpawnMetatype4DropEv+0x80>
  4bc1ec:	e5135004 	ldr	r5, [r3, #-4]
  4bc1f0:	e1a00006 	mov	r0, r6
  4bc1f4:	e2433004 	sub	r3, r3, #4	; 0x4
  4bc1f8:	e3a02000 	mov	r2, #0	; 0x0
  4bc1fc:	e584300c 	str	r3, [r4, #12]
  4bc200:	e1a01005 	mov	r1, r5
  4bc204:	eb048b8a 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4bc208:	e5953008 	ldr	r3, [r5, #8]
  4bc20c:	e3833b02 	orr	r3, r3, #2048	; 0x800
  4bc210:	e5853008 	str	r3, [r5, #8]
  4bc214:	e594300c 	ldr	r3, [r4, #12]
  4bc218:	e5941008 	ldr	r1, [r4, #8]
  4bc21c:	e5942004 	ldr	r2, [r4, #4]
  4bc220:	e0611003 	rsb	r1, r1, r3
  4bc224:	e1520141 	cmp	r2, r1, asr #2
  4bc228:	3affffef 	bcc	4bc1ec <_ZN13SpawnMetatype4DropEv+0x58>
  4bc22c:	e3a03000 	mov	r3, #0	; 0x0
  4bc230:	e5843034 	str	r3, [r4, #52]
  4bc234:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bc238:	009c9308 	.word	0x009c9308
  4bc23c:	00003600 	.word	0x00003600
