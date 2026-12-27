/* _Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_
 * void SafeDeleteArray<Structs::FileEntry>(Structs::FileEntry*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20205
 * Address: 0x003f5624  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SafeDeleteArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20205
 * Status: analysis listing
 */

003f5624 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_>:
  3f5624:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3f5628:	e1a08000 	mov	r8, r0
  3f562c:	e5900000 	ldr	r0, [r0]
  3f5630:	e59f70a8 	ldr	r7, [pc, #168]	; 3f56e0 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0xbc>
  3f5634:	e3500000 	cmp	r0, #0	; 0x0
  3f5638:	e08f7007 	add	r7, pc, r7
  3f563c:	0a000012 	beq	3f568c <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x68>
  3f5640:	e5104004 	ldr	r4, [r0, #-4]
  3f5644:	e59fa098 	ldr	sl, [pc, #152]	; 3f56e4 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0xc0>
  3f5648:	e0804184 	add	r4, r0, r4, lsl #3
  3f564c:	ea00000a 	b	3f567c <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x58>
  3f5650:	e5146004 	ldr	r6, [r4, #-4]
  3f5654:	e797500a 	ldr	r5, [r7, sl]
  3f5658:	e246600c 	sub	r6, r6, #12	; 0xc
  3f565c:	e1560005 	cmp	r6, r5
  3f5660:	1a00000c 	bne	3f5698 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x74>
  3f5664:	e5146008 	ldr	r6, [r4, #-8]
  3f5668:	e246600c 	sub	r6, r6, #12	; 0xc
  3f566c:	e1550006 	cmp	r5, r6
  3f5670:	1a000011 	bne	3f56bc <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x98>
  3f5674:	e5980000 	ldr	r0, [r8]
  3f5678:	e2444008 	sub	r4, r4, #8	; 0x8
  3f567c:	e1500004 	cmp	r0, r4
  3f5680:	1afffff2 	bne	3f5650 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x2c>
  3f5684:	e2400008 	sub	r0, r0, #8	; 0x8
  3f5688:	ebfe5bf7 	bl	38c66c <_ZdaPv>
  3f568c:	e3a03000 	mov	r3, #0	; 0x0
  3f5690:	e5883000 	str	r3, [r8]
  3f5694:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f5698:	e3e01000 	mvn	r1, #0	; 0x0
  3f569c:	e2860008 	add	r0, r6, #8	; 0x8
  3f56a0:	eb223a0e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f56a4:	e3500000 	cmp	r0, #0	; 0x0
  3f56a8:	caffffed 	bgt	3f5664 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x40>
  3f56ac:	e1a00006 	mov	r0, r6
  3f56b0:	e3a01000 	mov	r1, #0	; 0x0
  3f56b4:	ebfe5b31 	bl	38c380 <_Z10CustomFreePvi>
  3f56b8:	eaffffe9 	b	3f5664 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x40>
  3f56bc:	e2860008 	add	r0, r6, #8	; 0x8
  3f56c0:	e3e01000 	mvn	r1, #0	; 0x0
  3f56c4:	eb223a05 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f56c8:	e3500000 	cmp	r0, #0	; 0x0
  3f56cc:	caffffe8 	bgt	3f5674 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x50>
  3f56d0:	e1a00006 	mov	r0, r6
  3f56d4:	e3a01000 	mov	r1, #0	; 0x0
  3f56d8:	ebfe5b28 	bl	38c380 <_Z10CustomFreePvi>
  3f56dc:	eaffffe4 	b	3f5674 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_+0x50>
  3f56e0:	00a8fe6c 	.word	0x00a8fe6c
  3f56e4:	000041b8 	.word	0x000041b8
