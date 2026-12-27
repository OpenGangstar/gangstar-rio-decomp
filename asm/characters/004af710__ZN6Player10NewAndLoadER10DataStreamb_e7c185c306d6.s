/* _ZN6Player10NewAndLoadER10DataStreamb
 * Player::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28655
 * Address: 0x004af710  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28655
 * Status: analysis listing
 */

004af710 <_ZN6Player10NewAndLoadER10DataStreamb>:
  4af710:	e59f210c 	ldr	r2, [pc, #268]	; 4af824 <_ZN6Player10NewAndLoadER10DataStreamb+0x114>
  4af714:	e59f310c 	ldr	r3, [pc, #268]	; 4af828 <_ZN6Player10NewAndLoadER10DataStreamb+0x118>
  4af718:	e08f2002 	add	r2, pc, r2
  4af71c:	e92d4070 	push	{r4, r5, r6, lr}
  4af720:	e7923003 	ldr	r3, [r2, r3]
  4af724:	e24dd098 	sub	sp, sp, #152	; 0x98
  4af728:	e1a04000 	mov	r4, r0
  4af72c:	e1a06001 	mov	r6, r1
  4af730:	e1a0000d 	mov	r0, sp
  4af734:	e1a01004 	mov	r1, r4
  4af738:	e283300c 	add	r3, r3, #12	; 0xc
  4af73c:	e3a02000 	mov	r2, #0	; 0x0
  4af740:	e58d3034 	str	r3, [sp, #52]
  4af744:	e58d2014 	str	r2, [sp, #20]
  4af748:	e1a0500d 	mov	r5, sp
  4af74c:	e58d3004 	str	r3, [sp, #4]
  4af750:	e58d200c 	str	r2, [sp, #12]
  4af754:	e58d2010 	str	r2, [sp, #16]
  4af758:	e58d3028 	str	r3, [sp, #40]
  4af75c:	e58d3030 	str	r3, [sp, #48]
  4af760:	ebfdc0f5 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4af764:	e1a00004 	mov	r0, r4
  4af768:	eb02171e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af76c:	e58d0064 	str	r0, [sp, #100]
  4af770:	e1a00004 	mov	r0, r4
  4af774:	eb02171b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af778:	e58d0068 	str	r0, [sp, #104]
  4af77c:	e1a00004 	mov	r0, r4
  4af780:	eb021718 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af784:	e58d006c 	str	r0, [sp, #108]
  4af788:	e1a00004 	mov	r0, r4
  4af78c:	eb021715 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af790:	e58d0070 	str	r0, [sp, #112]
  4af794:	e1a00004 	mov	r0, r4
  4af798:	eb021712 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af79c:	e58d0074 	str	r0, [sp, #116]
  4af7a0:	e1a00004 	mov	r0, r4
  4af7a4:	eb02170f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7a8:	e58d0078 	str	r0, [sp, #120]
  4af7ac:	e1a00004 	mov	r0, r4
  4af7b0:	eb02170c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7b4:	e58d007c 	str	r0, [sp, #124]
  4af7b8:	e1a00004 	mov	r0, r4
  4af7bc:	eb021709 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7c0:	e58d0080 	str	r0, [sp, #128]
  4af7c4:	e1a00004 	mov	r0, r4
  4af7c8:	eb021706 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7cc:	e58d0084 	str	r0, [sp, #132]
  4af7d0:	e1a00004 	mov	r0, r4
  4af7d4:	eb021703 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7d8:	e58d0088 	str	r0, [sp, #136]
  4af7dc:	e1a00004 	mov	r0, r4
  4af7e0:	eb021700 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7e4:	e58d008c 	str	r0, [sp, #140]
  4af7e8:	e1a00004 	mov	r0, r4
  4af7ec:	eb0216fd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7f0:	e58d0090 	str	r0, [sp, #144]
  4af7f4:	e1a00004 	mov	r0, r4
  4af7f8:	eb0216fa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4af7fc:	e1a01006 	mov	r1, r6
  4af800:	e58d0094 	str	r0, [sp, #148]
  4af804:	e1a0000d 	mov	r0, sp
  4af808:	eb000007 	bl	4af82c <_ZN6Player10NewAndLoadERKN7Structs6PlayerEb>
  4af80c:	e1a04000 	mov	r4, r0
  4af810:	e1a0000d 	mov	r0, sp
  4af814:	ebff8612 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4af818:	e1a00004 	mov	r0, r4
  4af81c:	e28dd098 	add	sp, sp, #152	; 0x98
  4af820:	e8bd8070 	pop	{r4, r5, r6, pc}
  4af824:	009d5d8c 	.word	0x009d5d8c
  4af828:	000041b8 	.word	0x000041b8
