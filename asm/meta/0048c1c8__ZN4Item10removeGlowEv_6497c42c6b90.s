/* _ZN4Item10removeGlowEv
 * Item::removeGlow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18783
 * Address: 0x0048c1c8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18783
 * Status: analysis listing
 */

0048c1c8 <_ZN4Item10removeGlowEv>:
  48c1c8:	e92d4070 	push	{r4, r5, r6, lr}
  48c1cc:	e5901024 	ldr	r1, [r0, #36]
  48c1d0:	e24dd048 	sub	sp, sp, #72	; 0x48
  48c1d4:	e3510000 	cmp	r1, #0	; 0x0
  48c1d8:	0a000021 	beq	48c264 <_ZN4Item10removeGlowEv+0x9c>
  48c1dc:	e59f208c 	ldr	r2, [pc, #140]	; 48c270 <_ZN4Item10removeGlowEv+0xa8>
  48c1e0:	e28d0044 	add	r0, sp, #68	; 0x44
  48c1e4:	e08f2002 	add	r2, pc, r2
  48c1e8:	eb0831f4 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  48c1ec:	e59d4044 	ldr	r4, [sp, #68]
  48c1f0:	e3540000 	cmp	r4, #0	; 0x0
  48c1f4:	0a00001a 	beq	48c264 <_ZN4Item10removeGlowEv+0x9c>
  48c1f8:	e5943000 	ldr	r3, [r4]
  48c1fc:	e513000c 	ldr	r0, [r3, #-12]
  48c200:	e2800004 	add	r0, r0, #4	; 0x4
  48c204:	e0840000 	add	r0, r4, r0
  48c208:	ebfbf4ea 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  48c20c:	e59d3044 	ldr	r3, [sp, #68]
  48c210:	e3530000 	cmp	r3, #0	; 0x0
  48c214:	0a000003 	beq	48c228 <_ZN4Item10removeGlowEv+0x60>
  48c218:	e5932000 	ldr	r2, [r3]
  48c21c:	e512000c 	ldr	r0, [r2, #-12]
  48c220:	e0830000 	add	r0, r3, r0
  48c224:	ebfbf4ec 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48c228:	e1a0000d 	mov	r0, sp
  48c22c:	e3a05000 	mov	r5, #0	; 0x0
  48c230:	e5cd5040 	strb	r5, [sp, #64]
  48c234:	ebfda2d5 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  48c238:	e1a00004 	mov	r0, r4
  48c23c:	e1a0100d 	mov	r1, sp
  48c240:	eddf7a09 	flds	s15, [pc, #36]
  48c244:	e5cd5040 	strb	r5, [sp, #64]
  48c248:	edcd7a0e 	fsts	s15, [sp, #56]
  48c24c:	eb082efc 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  48c250:	e5943000 	ldr	r3, [r4]
  48c254:	e1a0600d 	mov	r6, sp
  48c258:	e513000c 	ldr	r0, [r3, #-12]
  48c25c:	e0840000 	add	r0, r4, r0
  48c260:	ebfbf4dd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48c264:	e28dd048 	add	sp, sp, #72	; 0x48
  48c268:	e8bd8070 	pop	{r4, r5, r6, pc}
  48c26c:	461c4000 	.word	0x461c4000
  48c270:	008ace6c 	.word	0x008ace6c
