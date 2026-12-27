/* _ZN4Data19ObjectSpawnFromListD1Ev
 * Data::ObjectSpawnFromList::~ObjectSpawnFromList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31568
 * Address: 0x005ec66c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSpawnFromList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31568
 * Status: analysis listing
 */

005ec66c <_ZN4Data19ObjectSpawnFromListD1Ev>:
  5ec66c:	e59f3058 	ldr	r3, [pc, #88]	; 5ec6cc <_ZN4Data19ObjectSpawnFromListD1Ev+0x60>
  5ec670:	e59f2058 	ldr	r2, [pc, #88]	; 5ec6d0 <_ZN4Data19ObjectSpawnFromListD1Ev+0x64>
  5ec674:	e92d4010 	push	{r4, lr}
  5ec678:	e08f3003 	add	r3, pc, r3
  5ec67c:	e1a04000 	mov	r4, r0
  5ec680:	e5900010 	ldr	r0, [r0, #16]
  5ec684:	e7932002 	ldr	r2, [r3, r2]
  5ec688:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ec68c:	e3500000 	cmp	r0, #0	; 0x0
  5ec690:	e2822008 	add	r2, r2, #8	; 0x8
  5ec694:	e5842000 	str	r2, [r4]
  5ec698:	0a000000 	beq	5ec6a0 <_ZN4Data19ObjectSpawnFromListD1Ev+0x34>
  5ec69c:	ebf67ff2 	bl	38c66c <_ZdaPv>
  5ec6a0:	e5940014 	ldr	r0, [r4, #20]
  5ec6a4:	e28d1004 	add	r1, sp, #4	; 0x4
  5ec6a8:	e240000c 	sub	r0, r0, #12	; 0xc
  5ec6ac:	ebf8626b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ec6b0:	e5940008 	ldr	r0, [r4, #8]
  5ec6b4:	e1a0100d 	mov	r1, sp
  5ec6b8:	e240000c 	sub	r0, r0, #12	; 0xc
  5ec6bc:	ebf86267 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ec6c0:	e1a00004 	mov	r0, r4
  5ec6c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5ec6c8:	e8bd8010 	pop	{r4, pc}
  5ec6cc:	00898e2c 	.word	0x00898e2c
  5ec6d0:	00000df8 	.word	0x00000df8
