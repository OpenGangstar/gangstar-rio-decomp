/* _ZN17SceneAnimationSetD2Ev
 * SceneAnimationSet::~SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28811
 * Address: 0x004cf164  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 28811
 * Status: analysis listing
 */

004cf164 <_ZN17SceneAnimationSetD2Ev>:
  4cf164:	e59f3090 	ldr	r3, [pc, #144]	; 4cf1fc <_ZN17SceneAnimationSetD2Ev+0x98>
  4cf168:	e59f2090 	ldr	r2, [pc, #144]	; 4cf200 <_ZN17SceneAnimationSetD2Ev+0x9c>
  4cf16c:	e08f3003 	add	r3, pc, r3
  4cf170:	e92d4070 	push	{r4, r5, r6, lr}
  4cf174:	e7932002 	ldr	r2, [r3, r2]
  4cf178:	e1a05000 	mov	r5, r0
  4cf17c:	e1a04000 	mov	r4, r0
  4cf180:	e2822008 	add	r2, r2, #8	; 0x8
  4cf184:	e4852038 	str	r2, [r5], #56
  4cf188:	e5900038 	ldr	r0, [r0, #56]
  4cf18c:	e3500000 	cmp	r0, #0	; 0x0
  4cf190:	0a000000 	beq	4cf198 <_ZN17SceneAnimationSetD2Ev+0x34>
  4cf194:	ebfaf4d8 	bl	38c4fc <_Z10GlitchFreePv>
  4cf198:	e515000c 	ldr	r0, [r5, #-12]
  4cf19c:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf1a0:	e3500000 	cmp	r0, #0	; 0x0
  4cf1a4:	0a000000 	beq	4cf1ac <_ZN17SceneAnimationSetD2Ev+0x48>
  4cf1a8:	ebfaf4d3 	bl	38c4fc <_Z10GlitchFreePv>
  4cf1ac:	e515000c 	ldr	r0, [r5, #-12]
  4cf1b0:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf1b4:	e3500000 	cmp	r0, #0	; 0x0
  4cf1b8:	0a000000 	beq	4cf1c0 <_ZN17SceneAnimationSetD2Ev+0x5c>
  4cf1bc:	ebfaf4ce 	bl	38c4fc <_Z10GlitchFreePv>
  4cf1c0:	e515000c 	ldr	r0, [r5, #-12]
  4cf1c4:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf1c8:	e3500000 	cmp	r0, #0	; 0x0
  4cf1cc:	0a000000 	beq	4cf1d4 <_ZN17SceneAnimationSetD2Ev+0x70>
  4cf1d0:	ebfaf4c9 	bl	38c4fc <_Z10GlitchFreePv>
  4cf1d4:	e515000c 	ldr	r0, [r5, #-12]
  4cf1d8:	e3500000 	cmp	r0, #0	; 0x0
  4cf1dc:	0a000000 	beq	4cf1e4 <_ZN17SceneAnimationSetD2Ev+0x80>
  4cf1e0:	ebfaf4c5 	bl	38c4fc <_Z10GlitchFreePv>
  4cf1e4:	e5940004 	ldr	r0, [r4, #4]
  4cf1e8:	e3500000 	cmp	r0, #0	; 0x0
  4cf1ec:	0a000000 	beq	4cf1f4 <_ZN17SceneAnimationSetD2Ev+0x90>
  4cf1f0:	ebfae8f9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cf1f4:	e1a00004 	mov	r0, r4
  4cf1f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf1fc:	009b6338 	.word	0x009b6338
  4cf200:	00001d34 	.word	0x00001d34
