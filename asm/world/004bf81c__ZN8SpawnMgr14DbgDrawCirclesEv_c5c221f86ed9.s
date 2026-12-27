/* _ZN8SpawnMgr14DbgDrawCirclesEv
 * SpawnMgr::DbgDrawCircles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36034
 * Address: 0x004bf81c  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36034
 * Status: analysis listing
 */

004bf81c <_ZN8SpawnMgr14DbgDrawCirclesEv>:
  4bf81c:	e3a03ce1 	mov	r3, #57600	; 0xe100
  4bf820:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bf824:	e7d03003 	ldrb	r3, [r0, r3]
  4bf828:	e59f6100 	ldr	r6, [pc, #256]	; 4bf930 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x114>
  4bf82c:	e3530000 	cmp	r3, #0	; 0x0
  4bf830:	e08f6006 	add	r6, pc, r6
  4bf834:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4bf838:	e59f70f4 	ldr	r7, [pc, #244]	; 4bf934 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x118>
  4bf83c:	e3a05001 	mov	r5, #1	; 0x1
  4bf840:	e2453002 	sub	r3, r5, #2	; 0x2
  4bf844:	e3530004 	cmp	r3, #4	; 0x4
  4bf848:	908ff103 	addls	pc, pc, r3, lsl #2
  4bf84c:	ea000004 	b	4bf864 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x48>
  4bf850:	ea000032 	b	4bf920 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x104>
  4bf854:	ea00002e 	b	4bf914 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xf8>
  4bf858:	ea00002a 	b	4bf908 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xec>
  4bf85c:	ea00001b 	b	4bf8d0 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xb4>
  4bf860:	ea00000e 	b	4bf8a0 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x84>
  4bf864:	e7964007 	ldr	r4, [r6, r7]
  4bf868:	e3a02020 	mov	r2, #32	; 0x20
  4bf86c:	e284001c 	add	r0, r4, #28	; 0x1c
  4bf870:	e594100c 	ldr	r1, [r4, #12]
  4bf874:	e5943008 	ldr	r3, [r4, #8]
  4bf878:	ebfbcdaf 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf87c:	e5943008 	ldr	r3, [r4, #8]
  4bf880:	e2840028 	add	r0, r4, #40	; 0x28
  4bf884:	e5941010 	ldr	r1, [r4, #16]
  4bf888:	e3a02020 	mov	r2, #32	; 0x20
  4bf88c:	ebfbcdaa 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf890:	e3550005 	cmp	r5, #5	; 0x5
  4bf894:	8a000024 	bhi	4bf92c <_ZN8SpawnMgr14DbgDrawCirclesEv+0x110>
  4bf898:	e2855001 	add	r5, r5, #1	; 0x1
  4bf89c:	eaffffe7 	b	4bf840 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x24>
  4bf8a0:	e7964007 	ldr	r4, [r6, r7]
  4bf8a4:	e3a02020 	mov	r2, #32	; 0x20
  4bf8a8:	e2840e12 	add	r0, r4, #288	; 0x120
  4bf8ac:	e5941110 	ldr	r1, [r4, #272]
  4bf8b0:	e594310c 	ldr	r3, [r4, #268]
  4bf8b4:	ebfbcda0 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf8b8:	e594310c 	ldr	r3, [r4, #268]
  4bf8bc:	e2840f4b 	add	r0, r4, #300	; 0x12c
  4bf8c0:	e5941114 	ldr	r1, [r4, #276]
  4bf8c4:	e3a02020 	mov	r2, #32	; 0x20
  4bf8c8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4bf8cc:	eafbcd9a 	b	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf8d0:	e7964007 	ldr	r4, [r6, r7]
  4bf8d4:	e28440d0 	add	r4, r4, #208	; 0xd0
  4bf8d8:	e284001c 	add	r0, r4, #28	; 0x1c
  4bf8dc:	e3a02020 	mov	r2, #32	; 0x20
  4bf8e0:	e594100c 	ldr	r1, [r4, #12]
  4bf8e4:	e2855001 	add	r5, r5, #1	; 0x1
  4bf8e8:	e5943008 	ldr	r3, [r4, #8]
  4bf8ec:	ebfbcd92 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf8f0:	e5943008 	ldr	r3, [r4, #8]
  4bf8f4:	e2840028 	add	r0, r4, #40	; 0x28
  4bf8f8:	e5941010 	ldr	r1, [r4, #16]
  4bf8fc:	e3a02020 	mov	r2, #32	; 0x20
  4bf900:	ebfbcd8d 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4bf904:	eaffffcd 	b	4bf840 <_ZN8SpawnMgr14DbgDrawCirclesEv+0x24>
  4bf908:	e7964007 	ldr	r4, [r6, r7]
  4bf90c:	e284409c 	add	r4, r4, #156	; 0x9c
  4bf910:	eafffff0 	b	4bf8d8 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xbc>
  4bf914:	e7964007 	ldr	r4, [r6, r7]
  4bf918:	e2844068 	add	r4, r4, #104	; 0x68
  4bf91c:	eaffffed 	b	4bf8d8 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xbc>
  4bf920:	e7964007 	ldr	r4, [r6, r7]
  4bf924:	e2844034 	add	r4, r4, #52	; 0x34
  4bf928:	eaffffea 	b	4bf8d8 <_ZN8SpawnMgr14DbgDrawCirclesEv+0xbc>
  4bf92c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bf930:	009c5c74 	.word	0x009c5c74
  4bf934:	000049e8 	.word	0x000049e8
