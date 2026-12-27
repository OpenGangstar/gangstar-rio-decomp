/* _ZN11Persistence9SeekBlockEi
 * Persistence::SeekBlock(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2424
 * Address: 0x00452694  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 2424
 * Status: analysis listing
 */

00452694 <_ZN11Persistence9SeekBlockEi>:
  452694:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  452698:	e5902004 	ldr	r2, [r0, #4]
  45269c:	e59f309c 	ldr	r3, [pc, #156]	; 452740 <_ZN11Persistence9SeekBlockEi+0xac>
  4526a0:	e24dd010 	sub	sp, sp, #16	; 0x10
  4526a4:	e3520000 	cmp	r2, #0	; 0x0
  4526a8:	e1a04000 	mov	r4, r0
  4526ac:	e08f3003 	add	r3, pc, r3
  4526b0:	e1a07001 	mov	r7, r1
  4526b4:	0a00001c 	beq	45272c <_ZN11Persistence9SeekBlockEi+0x98>
  4526b8:	e5d22004 	ldrb	r2, [r2, #4]
  4526bc:	e3520000 	cmp	r2, #0	; 0x0
  4526c0:	0a000019 	beq	45272c <_ZN11Persistence9SeekBlockEi+0x98>
  4526c4:	e59f2078 	ldr	r2, [pc, #120]	; 452744 <_ZN11Persistence9SeekBlockEi+0xb0>
  4526c8:	e28d5010 	add	r5, sp, #16	; 0x10
  4526cc:	e7932002 	ldr	r2, [r3, r2]
  4526d0:	e2822008 	add	r2, r2, #8	; 0x8
  4526d4:	e525200c 	str	r2, [r5, #-12]!
  4526d8:	ea00000b 	b	45270c <_ZN11Persistence9SeekBlockEi+0x78>
  4526dc:	e59d3008 	ldr	r3, [sp, #8]
  4526e0:	e1530007 	cmp	r3, r7
  4526e4:	0a000013 	beq	452738 <_ZN11Persistence9SeekBlockEi+0xa4>
  4526e8:	e5948004 	ldr	r8, [r4, #4]
  4526ec:	e5983000 	ldr	r3, [r8]
  4526f0:	e5936014 	ldr	r6, [r3, #20]
  4526f4:	ebfffdf5 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  4526f8:	e59d100c 	ldr	r1, [sp, #12]
  4526fc:	e3a02001 	mov	r2, #1	; 0x1
  452700:	e0801001 	add	r1, r0, r1
  452704:	e1a00008 	mov	r0, r8
  452708:	e12fff36 	blx	r6
  45270c:	e1a01005 	mov	r1, r5
  452710:	e1a00004 	mov	r0, r4
  452714:	ebffff8f 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  452718:	e2503000 	subs	r3, r0, #0	; 0x0
  45271c:	e1a00005 	mov	r0, r5
  452720:	1affffed 	bne	4526dc <_ZN11Persistence9SeekBlockEi+0x48>
  452724:	e1a00003 	mov	r0, r3
  452728:	ea000000 	b	452730 <_ZN11Persistence9SeekBlockEi+0x9c>
  45272c:	e3a00000 	mov	r0, #0	; 0x0
  452730:	e28dd010 	add	sp, sp, #16	; 0x10
  452734:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  452738:	e3a00001 	mov	r0, #1	; 0x1
  45273c:	eafffffb 	b	452730 <_ZN11Persistence9SeekBlockEi+0x9c>
  452740:	00a32df8 	.word	0x00a32df8
  452744:	00003e40 	.word	0x00003e40
