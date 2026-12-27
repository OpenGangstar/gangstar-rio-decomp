/* _Z12buyMercenaryb
 * buyMercenary(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3329
 * Address: 0x003ba864  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buyMercenary
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3329
 * Status: analysis listing
 */

003ba864 <_Z12buyMercenaryb>:
  3ba864:	e92d4030 	push	{r4, r5, lr}
  3ba868:	e24dd024 	sub	sp, sp, #36	; 0x24
  3ba86c:	eb02998a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ba870:	e5904004 	ldr	r4, [r0, #4]
  3ba874:	e1a00004 	mov	r0, r4
  3ba878:	ebff584b 	bl	3909ac <_ZN7Mission6decodeEv>
  3ba87c:	e5943038 	ldr	r3, [r4, #56]
  3ba880:	e59fe088 	ldr	lr, [pc, #136]	; 3ba910 <_Z12buyMercenaryb+0xac>
  3ba884:	e28dc004 	add	ip, sp, #4	; 0x4
  3ba888:	e2833005 	add	r3, r3, #5	; 0x5
  3ba88c:	e5843038 	str	r3, [r4, #56]
  3ba890:	e08fe00e 	add	lr, pc, lr
  3ba894:	e3530063 	cmp	r3, #99	; 0x63
  3ba898:	c3a03063 	movgt	r3, #99	; 0x63
  3ba89c:	c5843038 	strgt	r3, [r4, #56]
  3ba8a0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  3ba8a4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  3ba8a8:	e89e0007 	ldm	lr, {r0, r1, r2}
  3ba8ac:	e88c0007 	stm	ip, {r0, r1, r2}
  3ba8b0:	ebfedb0c 	bl	3714e8 <lrand48@plt>
  3ba8b4:	e3022493 	movw	r2, #9363	; 0x2493
  3ba8b8:	e3492249 	movt	r2, #37449	; 0x9249
  3ba8bc:	e594502c 	ldr	r5, [r4, #44]
  3ba8c0:	e594c034 	ldr	ip, [r4, #52]
  3ba8c4:	e0c21092 	smull	r1, r2, r2, r0
  3ba8c8:	e1a03fc0 	asr	r3, r0, #31
  3ba8cc:	e5941038 	ldr	r1, [r4, #56]
  3ba8d0:	e0822000 	add	r2, r2, r0
  3ba8d4:	e0632142 	rsb	r2, r3, r2, asr #2
  3ba8d8:	e28d3020 	add	r3, sp, #32	; 0x20
  3ba8dc:	e0622182 	rsb	r2, r2, r2, lsl #3
  3ba8e0:	e0620000 	rsb	r0, r2, r0
  3ba8e4:	e0830100 	add	r0, r3, r0, lsl #2
  3ba8e8:	e510301c 	ldr	r3, [r0, #-28]
  3ba8ec:	e0010391 	mul	r1, r1, r3
  3ba8f0:	e5843004 	str	r3, [r4, #4]
  3ba8f4:	e0020395 	mul	r2, r5, r3
  3ba8f8:	e003039c 	mul	r3, ip, r3
  3ba8fc:	e5841010 	str	r1, [r4, #16]
  3ba900:	e5842008 	str	r2, [r4, #8]
  3ba904:	e584300c 	str	r3, [r4, #12]
  3ba908:	e28dd024 	add	sp, sp, #36	; 0x24
  3ba90c:	e8bd8030 	pop	{r4, r5, pc}
  3ba910:	0097b8cc 	.word	0x0097b8cc
