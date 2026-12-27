/* _ZN17SceneAnimationSetD1Ev
 * SceneAnimationSet::~SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22868
 * Address: 0x004cf204  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 22868
 * Status: analysis listing
 */

004cf204 <_ZN17SceneAnimationSetD1Ev>:
  4cf204:	e59f3090 	ldr	r3, [pc, #144]	; 4cf29c <_ZN17SceneAnimationSetD1Ev+0x98>
  4cf208:	e59f2090 	ldr	r2, [pc, #144]	; 4cf2a0 <_ZN17SceneAnimationSetD1Ev+0x9c>
  4cf20c:	e08f3003 	add	r3, pc, r3
  4cf210:	e92d4070 	push	{r4, r5, r6, lr}
  4cf214:	e7932002 	ldr	r2, [r3, r2]
  4cf218:	e1a05000 	mov	r5, r0
  4cf21c:	e1a04000 	mov	r4, r0
  4cf220:	e2822008 	add	r2, r2, #8	; 0x8
  4cf224:	e4852038 	str	r2, [r5], #56
  4cf228:	e5900038 	ldr	r0, [r0, #56]
  4cf22c:	e3500000 	cmp	r0, #0	; 0x0
  4cf230:	0a000000 	beq	4cf238 <_ZN17SceneAnimationSetD1Ev+0x34>
  4cf234:	ebfaf4b0 	bl	38c4fc <_Z10GlitchFreePv>
  4cf238:	e515000c 	ldr	r0, [r5, #-12]
  4cf23c:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf240:	e3500000 	cmp	r0, #0	; 0x0
  4cf244:	0a000000 	beq	4cf24c <_ZN17SceneAnimationSetD1Ev+0x48>
  4cf248:	ebfaf4ab 	bl	38c4fc <_Z10GlitchFreePv>
  4cf24c:	e515000c 	ldr	r0, [r5, #-12]
  4cf250:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf254:	e3500000 	cmp	r0, #0	; 0x0
  4cf258:	0a000000 	beq	4cf260 <_ZN17SceneAnimationSetD1Ev+0x5c>
  4cf25c:	ebfaf4a6 	bl	38c4fc <_Z10GlitchFreePv>
  4cf260:	e515000c 	ldr	r0, [r5, #-12]
  4cf264:	e245500c 	sub	r5, r5, #12	; 0xc
  4cf268:	e3500000 	cmp	r0, #0	; 0x0
  4cf26c:	0a000000 	beq	4cf274 <_ZN17SceneAnimationSetD1Ev+0x70>
  4cf270:	ebfaf4a1 	bl	38c4fc <_Z10GlitchFreePv>
  4cf274:	e515000c 	ldr	r0, [r5, #-12]
  4cf278:	e3500000 	cmp	r0, #0	; 0x0
  4cf27c:	0a000000 	beq	4cf284 <_ZN17SceneAnimationSetD1Ev+0x80>
  4cf280:	ebfaf49d 	bl	38c4fc <_Z10GlitchFreePv>
  4cf284:	e5940004 	ldr	r0, [r4, #4]
  4cf288:	e3500000 	cmp	r0, #0	; 0x0
  4cf28c:	0a000000 	beq	4cf294 <_ZN17SceneAnimationSetD1Ev+0x90>
  4cf290:	ebfae8d1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cf294:	e1a00004 	mov	r0, r4
  4cf298:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf29c:	009b6298 	.word	0x009b6298
  4cf2a0:	00001d34 	.word	0x00001d34
