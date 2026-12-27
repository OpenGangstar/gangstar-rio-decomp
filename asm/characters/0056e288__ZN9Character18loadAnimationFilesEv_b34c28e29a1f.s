/* _ZN9Character18loadAnimationFilesEv
 * Character::loadAnimationFiles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26624
 * Address: 0x0056e288  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26624
 * Status: analysis listing
 */

0056e288 <_ZN9Character18loadAnimationFilesEv>:
  56e288:	e59f1034 	ldr	r1, [pc, #52]	; 56e2c4 <_ZN9Character18loadAnimationFilesEv+0x3c>
  56e28c:	e3a00000 	mov	r0, #0	; 0x0
  56e290:	e92d4010 	push	{r4, lr}
  56e294:	e08f1001 	add	r1, pc, r1
  56e298:	ebfd82bc 	bl	4ced90 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>
  56e29c:	e59f1024 	ldr	r1, [pc, #36]	; 56e2c8 <_ZN9Character18loadAnimationFilesEv+0x40>
  56e2a0:	e3a00001 	mov	r0, #1	; 0x1
  56e2a4:	e08f1001 	add	r1, pc, r1
  56e2a8:	ebfd82b8 	bl	4ced90 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>
  56e2ac:	e59f1018 	ldr	r1, [pc, #24]	; 56e2cc <_ZN9Character18loadAnimationFilesEv+0x44>
  56e2b0:	e3a00002 	mov	r0, #2	; 0x2
  56e2b4:	e08f1001 	add	r1, pc, r1
  56e2b8:	ebfd82b4 	bl	4ced90 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>
  56e2bc:	e8bd4010 	pop	{r4, lr}
  56e2c0:	eaffd0c2 	b	5625d0 <_Z13InitAllInOnesv>
  56e2c4:	007e03a0 	.word	0x007e03a0
  56e2c8:	007e03a8 	.word	0x007e03a8
  56e2cc:	007e03b4 	.word	0x007e03b4
