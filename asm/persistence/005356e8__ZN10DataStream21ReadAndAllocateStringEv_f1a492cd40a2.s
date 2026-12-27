/* _ZN10DataStream21ReadAndAllocateStringEv
 * DataStream::ReadAndAllocateString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7100
 * Address: 0x005356e8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7100
 * Status: analysis listing
 */

005356e8 <_ZN10DataStream21ReadAndAllocateStringEv>:
  5356e8:	e92d4070 	push	{r4, r5, r6, lr}
  5356ec:	e1a05000 	mov	r5, r0
  5356f0:	ebffff3c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5356f4:	e2504000 	subs	r4, r0, #0	; 0x0
  5356f8:	1a00000b 	bne	53572c <_ZN10DataStream21ReadAndAllocateStringEv+0x44>
  5356fc:	e59f3048 	ldr	r3, [pc, #72]	; 53574c <_ZN10DataStream21ReadAndAllocateStringEv+0x64>
  535700:	e79f6003 	ldr	r6, [pc, r3]
  535704:	e5953000 	ldr	r3, [r5]
  535708:	e1a00005 	mov	r0, r5
  53570c:	e1a01006 	mov	r1, r6
  535710:	e1a02004 	mov	r2, r4
  535714:	e1a0e00f 	mov	lr, pc
  535718:	e593f00c 	ldr	pc, [r3, #12]
  53571c:	e3a03000 	mov	r3, #0	; 0x0
  535720:	e1a00006 	mov	r0, r6
  535724:	e7c63004 	strb	r3, [r6, r4]
  535728:	e8bd8070 	pop	{r4, r5, r6, pc}
  53572c:	e59f101c 	ldr	r1, [pc, #28]	; 535750 <_ZN10DataStream21ReadAndAllocateStringEv+0x68>
  535730:	e2840001 	add	r0, r4, #1	; 0x1
  535734:	e3a020dd 	mov	r2, #221	; 0xdd
  535738:	e3a03002 	mov	r3, #2	; 0x2
  53573c:	e08f1001 	add	r1, pc, r1
  535740:	ebf95ad9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  535744:	e1a06000 	mov	r6, r0
  535748:	eaffffed 	b	535704 <_ZN10DataStream21ReadAndAllocateStringEv+0x1c>
  53574c:	00950710 	.word	0x00950710
  535750:	00810b18 	.word	0x00810b18
