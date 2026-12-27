/* _ZN13CCustomCullerC1Ev
 * CCustomCuller::CCustomCuller()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22180
 * Address: 0x004660e4  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 22180
 * Status: analysis listing
 */

004660e4 <_ZN13CCustomCullerC1Ev>:
  4660e4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4660e8:	e59f50c4 	ldr	r5, [pc, #196]	; 4661b4 <_ZN13CCustomCullerC1Ev+0xd0>
  4660ec:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4660f0:	e1a04000 	mov	r4, r0
  4660f4:	eb0977da 	bl	6c4064 <_ZN6glitch5scene11ICullerBaseC2Ev>
  4660f8:	e59f00b8 	ldr	r0, [pc, #184]	; 4661b8 <_ZN13CCustomCullerC1Ev+0xd4>
  4660fc:	e08f5005 	add	r5, pc, r5
  466100:	e59f30b4 	ldr	r3, [pc, #180]	; 4661bc <_ZN13CCustomCullerC1Ev+0xd8>
  466104:	e3a0c000 	mov	ip, #0	; 0x0
  466108:	e3a06001 	mov	r6, #1	; 0x1
  46610c:	e7950000 	ldr	r0, [r5, r0]
  466110:	e1a0100c 	mov	r1, ip
  466114:	e1a0200c 	mov	r2, ip
  466118:	e08f3003 	add	r3, pc, r3
  46611c:	e584c014 	str	ip, [r4, #20]
  466120:	e2800008 	add	r0, r0, #8	; 0x8
  466124:	e584c030 	str	ip, [r4, #48]
  466128:	e5840000 	str	r0, [r4]
  46612c:	e3a00014 	mov	r0, #20	; 0x14
  466130:	e584c034 	str	ip, [r4, #52]
  466134:	e584c038 	str	ip, [r4, #56]
  466138:	e584c03c 	str	ip, [r4, #60]
  46613c:	e584c040 	str	ip, [r4, #64]
  466140:	e584c044 	str	ip, [r4, #68]
  466144:	e584c048 	str	ip, [r4, #72]
  466148:	e584c04c 	str	ip, [r4, #76]
  46614c:	e584c050 	str	ip, [r4, #80]
  466150:	e584c054 	str	ip, [r4, #84]
  466154:	e584c058 	str	ip, [r4, #88]
  466158:	e584c05c 	str	ip, [r4, #92]
  46615c:	e584c060 	str	ip, [r4, #96]
  466160:	e3a0c015 	mov	ip, #21	; 0x15
  466164:	e5c46028 	strb	r6, [r4, #40]
  466168:	e58dc000 	str	ip, [sp]
  46616c:	ebfc9936 	bl	38c64c <_ZnwjiiPKci>
  466170:	e1a07000 	mov	r7, r0
  466174:	eb0977ba 	bl	6c4064 <_ZN6glitch5scene11ICullerBaseC2Ev>
  466178:	e59f3040 	ldr	r3, [pc, #64]	; 4661c0 <_ZN13CCustomCullerC1Ev+0xdc>
  46617c:	e1a00007 	mov	r0, r7
  466180:	e1a01006 	mov	r1, r6
  466184:	e7953003 	ldr	r3, [r5, r3]
  466188:	e2833008 	add	r3, r3, #8	; 0x8
  46618c:	e4803004 	str	r3, [r0], #4
  466190:	ebfc82aa 	bl	386c40 <__aeabi_uwrite8+0x610>
  466194:	e5940014 	ldr	r0, [r4, #20]
  466198:	e5847014 	str	r7, [r4, #20]
  46619c:	e3500000 	cmp	r0, #0	; 0x0
  4661a0:	0a000000 	beq	4661a8 <_ZN13CCustomCullerC1Ev+0xc4>
  4661a4:	ebfc8d0c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4661a8:	e1a00004 	mov	r0, r4
  4661ac:	e28dd00c 	add	sp, sp, #12	; 0xc
  4661b0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4661b4:	00a1f3a8 	.word	0x00a1f3a8
  4661b8:	000013fc 	.word	0x000013fc
  4661bc:	008d1a5c 	.word	0x008d1a5c
  4661c0:	00000cc0 	.word	0x00000cc0
