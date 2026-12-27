/* _ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb
 * Transformation::NewAndLoad(Structs::Marker const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31451
 * Address: 0x004c8540  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31451
 * Status: analysis listing
 */

004c8540 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb>:
  4c8540:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c8544:	e1a07000 	mov	r7, r0
  4c8548:	e1a00001 	mov	r0, r1
  4c854c:	e59f4090 	ldr	r4, [pc, #144]	; 4c85e4 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xa4>
  4c8550:	ebffffcd 	bl	4c848c <_ZN14Transformation3NewEb>
  4c8554:	e59f308c 	ldr	r3, [pc, #140]	; 4c85e8 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xa8>
  4c8558:	e08f4004 	add	r4, pc, r4
  4c855c:	e7948003 	ldr	r8, [r4, r3]
  4c8560:	e598a000 	ldr	sl, [r8]
  4c8564:	e21aa001 	ands	sl, sl, #1	; 0x1
  4c8568:	e1a05000 	mov	r5, r0
  4c856c:	0a00000a 	beq	4c859c <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0x5c>
  4c8570:	e59f6074 	ldr	r6, [pc, #116]	; 4c85ec <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xac>
  4c8574:	e7942006 	ldr	r2, [r4, r6]
  4c8578:	e1a01007 	mov	r1, r7
  4c857c:	e1a00005 	mov	r0, r5
  4c8580:	eb0000d3 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  4c8584:	e1a00005 	mov	r0, r5
  4c8588:	e5953000 	ldr	r3, [r5]
  4c858c:	e1a0e00f 	mov	lr, pc
  4c8590:	e593f03c 	ldr	pc, [r3, #60]
  4c8594:	e1a00005 	mov	r0, r5
  4c8598:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c859c:	e1a00008 	mov	r0, r8
  4c85a0:	ebfaa244 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4c85a4:	e3500000 	cmp	r0, #0	; 0x0
  4c85a8:	0afffff0 	beq	4c8570 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0x30>
  4c85ac:	e59f6038 	ldr	r6, [pc, #56]	; 4c85ec <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xac>
  4c85b0:	e1a0100a 	mov	r1, sl
  4c85b4:	e794a006 	ldr	sl, [r4, r6]
  4c85b8:	e1a0000a 	mov	r0, sl
  4c85bc:	ebfe908c 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4c85c0:	e1a00008 	mov	r0, r8
  4c85c4:	ebfaa2e9 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4c85c8:	e59f3020 	ldr	r3, [pc, #32]	; 4c85f0 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xb0>
  4c85cc:	e1a0000a 	mov	r0, sl
  4c85d0:	e7941003 	ldr	r1, [r4, r3]
  4c85d4:	e59f3018 	ldr	r3, [pc, #24]	; 4c85f4 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0xb4>
  4c85d8:	e7942003 	ldr	r2, [r4, r3]
  4c85dc:	ebfaa10f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4c85e0:	eaffffe3 	b	4c8574 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb+0x34>
  4c85e4:	009bcf4c 	.word	0x009bcf4c
  4c85e8:	00000f54 	.word	0x00000f54
  4c85ec:	00004470 	.word	0x00004470
  4c85f0:	000045e4 	.word	0x000045e4
  4c85f4:	00001838 	.word	0x00001838
