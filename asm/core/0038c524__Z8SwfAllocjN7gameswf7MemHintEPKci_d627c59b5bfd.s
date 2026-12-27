/* _Z8SwfAllocjN7gameswf7MemHintEPKci
 * SwfAlloc(unsigned int, gameswf::MemHint, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2267
 * Address: 0x0038c524  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SwfAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2267
 * Status: analysis listing
 */

0038c524 <_Z8SwfAllocjN7gameswf7MemHintEPKci>:
  38c524:	e3510001 	cmp	r1, #1	; 0x1
  38c528:	e92d4070 	push	{r4, r5, r6, lr}
  38c52c:	e1a04000 	mov	r4, r0
  38c530:	e1a06002 	mov	r6, r2
  38c534:	e1a05003 	mov	r5, r3
  38c538:	0a000005 	beq	38c554 <_Z8SwfAllocjN7gameswf7MemHintEPKci+0x30>
  38c53c:	e1a00004 	mov	r0, r4
  38c540:	e1a01006 	mov	r1, r6
  38c544:	e1a02005 	mov	r2, r5
  38c548:	e3a03000 	mov	r3, #0	; 0x0
  38c54c:	e8bd4070 	pop	{r4, r5, r6, lr}
  38c550:	eaffff55 	b	38c2ac <_Z11CustomAllocjPKcii>
  38c554:	ebffff14 	bl	38c1ac <_Z9GetMemMgrv>
  38c558:	e890000c 	ldm	r0, {r2, r3}
  38c55c:	e3530000 	cmp	r3, #0	; 0x0
  38c560:	b3a03000 	movlt	r3, #0	; 0x0
  38c564:	b5803004 	strlt	r3, [r0, #4]
  38c568:	e3540000 	cmp	r4, #0	; 0x0
  38c56c:	e592c00c 	ldr	ip, [r2, #12]
  38c570:	12844003 	addne	r4, r4, #3	; 0x3
  38c574:	13c44003 	bicne	r4, r4, #3	; 0x3
  38c578:	e0841003 	add	r1, r4, r3
  38c57c:	e151000c 	cmp	r1, ip
  38c580:	2affffed 	bcs	38c53c <_Z8SwfAllocjN7gameswf7MemHintEPKci+0x18>
  38c584:	e5801004 	str	r1, [r0, #4]
  38c588:	e5920008 	ldr	r0, [r2, #8]
  38c58c:	e0800003 	add	r0, r0, r3
  38c590:	e8bd8070 	pop	{r4, r5, r6, pc}
