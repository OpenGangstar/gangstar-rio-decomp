/* _ZN10CustomItem11GetBodyPartEv
 * CustomItem::GetBodyPart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3581
 * Address: 0x004bb1c0  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3581
 * Status: analysis listing
 */

004bb1c0 <_ZN10CustomItem11GetBodyPartEv>:
  4bb1c0:	e59f20bc 	ldr	r2, [pc, #188]	; 4bb284 <_ZN10CustomItem11GetBodyPartEv+0xc4>
  4bb1c4:	e3073aec 	movw	r3, #31468	; 0x7aec
  4bb1c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bb1cc:	e79f2002 	ldr	r2, [pc, r2]
  4bb1d0:	e3403001 	movt	r3, #1	; 0x1
  4bb1d4:	e590403c 	ldr	r4, [r0, #60]
  4bb1d8:	e5922000 	ldr	r2, [r2]
  4bb1dc:	e1a00004 	mov	r0, r4
  4bb1e0:	e514500c 	ldr	r5, [r4, #-12]
  4bb1e4:	e7927003 	ldr	r7, [r2, r3]
  4bb1e8:	e5973054 	ldr	r3, [r7, #84]
  4bb1ec:	e1a01003 	mov	r1, r3
  4bb1f0:	e513600c 	ldr	r6, [r3, #-12]
  4bb1f4:	e1560005 	cmp	r6, r5
  4bb1f8:	31a02006 	movcc	r2, r6
  4bb1fc:	21a02005 	movcs	r2, r5
  4bb200:	ebfad6c3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4bb204:	e3500000 	cmp	r0, #0	; 0x0
  4bb208:	1a000001 	bne	4bb214 <_ZN10CustomItem11GetBodyPartEv+0x54>
  4bb20c:	e1550006 	cmp	r5, r6
  4bb210:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4bb214:	e597305c 	ldr	r3, [r7, #92]
  4bb218:	e1a00004 	mov	r0, r4
  4bb21c:	e1a01003 	mov	r1, r3
  4bb220:	e513600c 	ldr	r6, [r3, #-12]
  4bb224:	e1550006 	cmp	r5, r6
  4bb228:	31a02005 	movcc	r2, r5
  4bb22c:	21a02006 	movcs	r2, r6
  4bb230:	ebfad6b7 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4bb234:	e3500000 	cmp	r0, #0	; 0x0
  4bb238:	1a000002 	bne	4bb248 <_ZN10CustomItem11GetBodyPartEv+0x88>
  4bb23c:	e1550006 	cmp	r5, r6
  4bb240:	03a00001 	moveq	r0, #1	; 0x1
  4bb244:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4bb248:	e5973058 	ldr	r3, [r7, #88]
  4bb24c:	e1a00004 	mov	r0, r4
  4bb250:	e1a01003 	mov	r1, r3
  4bb254:	e513400c 	ldr	r4, [r3, #-12]
  4bb258:	e1550004 	cmp	r5, r4
  4bb25c:	31a02005 	movcc	r2, r5
  4bb260:	21a02004 	movcs	r2, r4
  4bb264:	ebfad6aa 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4bb268:	e3500000 	cmp	r0, #0	; 0x0
  4bb26c:	1a000002 	bne	4bb27c <_ZN10CustomItem11GetBodyPartEv+0xbc>
  4bb270:	e1550004 	cmp	r5, r4
  4bb274:	03a00002 	moveq	r0, #2	; 0x2
  4bb278:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4bb27c:	e3a00004 	mov	r0, #4	; 0x4
  4bb280:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bb284:	009ceab8 	.word	0x009ceab8
