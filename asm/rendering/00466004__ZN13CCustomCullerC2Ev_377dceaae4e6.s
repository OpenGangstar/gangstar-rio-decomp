/* _ZN13CCustomCullerC2Ev
 * CCustomCuller::CCustomCuller()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14819
 * Address: 0x00466004  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 14819
 * Status: analysis listing
 */

00466004 <_ZN13CCustomCullerC2Ev>:
  466004:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  466008:	e59f50c4 	ldr	r5, [pc, #196]	; 4660d4 <_ZN13CCustomCullerC2Ev+0xd0>
  46600c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  466010:	e1a04000 	mov	r4, r0
  466014:	eb097812 	bl	6c4064 <_ZN6glitch5scene11ICullerBaseC2Ev>
  466018:	e59f00b8 	ldr	r0, [pc, #184]	; 4660d8 <_ZN13CCustomCullerC2Ev+0xd4>
  46601c:	e08f5005 	add	r5, pc, r5
  466020:	e59f30b4 	ldr	r3, [pc, #180]	; 4660dc <_ZN13CCustomCullerC2Ev+0xd8>
  466024:	e3a0c000 	mov	ip, #0	; 0x0
  466028:	e3a06001 	mov	r6, #1	; 0x1
  46602c:	e7950000 	ldr	r0, [r5, r0]
  466030:	e1a0100c 	mov	r1, ip
  466034:	e1a0200c 	mov	r2, ip
  466038:	e08f3003 	add	r3, pc, r3
  46603c:	e584c014 	str	ip, [r4, #20]
  466040:	e2800008 	add	r0, r0, #8	; 0x8
  466044:	e584c030 	str	ip, [r4, #48]
  466048:	e5840000 	str	r0, [r4]
  46604c:	e3a00014 	mov	r0, #20	; 0x14
  466050:	e584c034 	str	ip, [r4, #52]
  466054:	e584c038 	str	ip, [r4, #56]
  466058:	e584c03c 	str	ip, [r4, #60]
  46605c:	e584c040 	str	ip, [r4, #64]
  466060:	e584c044 	str	ip, [r4, #68]
  466064:	e584c048 	str	ip, [r4, #72]
  466068:	e584c04c 	str	ip, [r4, #76]
  46606c:	e584c050 	str	ip, [r4, #80]
  466070:	e584c054 	str	ip, [r4, #84]
  466074:	e584c058 	str	ip, [r4, #88]
  466078:	e584c05c 	str	ip, [r4, #92]
  46607c:	e584c060 	str	ip, [r4, #96]
  466080:	e3a0c015 	mov	ip, #21	; 0x15
  466084:	e5c46028 	strb	r6, [r4, #40]
  466088:	e58dc000 	str	ip, [sp]
  46608c:	ebfc996e 	bl	38c64c <_ZnwjiiPKci>
  466090:	e1a07000 	mov	r7, r0
  466094:	eb0977f2 	bl	6c4064 <_ZN6glitch5scene11ICullerBaseC2Ev>
  466098:	e59f3040 	ldr	r3, [pc, #64]	; 4660e0 <_ZN13CCustomCullerC2Ev+0xdc>
  46609c:	e1a00007 	mov	r0, r7
  4660a0:	e1a01006 	mov	r1, r6
  4660a4:	e7953003 	ldr	r3, [r5, r3]
  4660a8:	e2833008 	add	r3, r3, #8	; 0x8
  4660ac:	e4803004 	str	r3, [r0], #4
  4660b0:	ebfc82e2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4660b4:	e5940014 	ldr	r0, [r4, #20]
  4660b8:	e5847014 	str	r7, [r4, #20]
  4660bc:	e3500000 	cmp	r0, #0	; 0x0
  4660c0:	0a000000 	beq	4660c8 <_ZN13CCustomCullerC2Ev+0xc4>
  4660c4:	ebfc8d44 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4660c8:	e1a00004 	mov	r0, r4
  4660cc:	e28dd00c 	add	sp, sp, #12	; 0xc
  4660d0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4660d4:	00a1f488 	.word	0x00a1f488
  4660d8:	000013fc 	.word	0x000013fc
  4660dc:	008d1b3c 	.word	0x008d1b3c
  4660e0:	00000cc0 	.word	0x00000cc0
