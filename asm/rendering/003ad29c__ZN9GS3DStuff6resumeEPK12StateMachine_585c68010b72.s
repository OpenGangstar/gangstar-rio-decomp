/* _ZN9GS3DStuff6resumeEPK12StateMachine
 * GS3DStuff::resume(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33262
 * Address: 0x003ad29c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 33262
 * Status: analysis listing
 */

003ad29c <_ZN9GS3DStuff6resumeEPK12StateMachine>:
  3ad29c:	e92d4010 	push	{r4, lr}
  3ad2a0:	e59f4070 	ldr	r4, [pc, #112]	; 3ad318 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x7c>
  3ad2a4:	e59f2070 	ldr	r2, [pc, #112]	; 3ad31c <_ZN9GS3DStuff6resumeEPK12StateMachine+0x80>
  3ad2a8:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ad2ac:	e08f4004 	add	r4, pc, r4
  3ad2b0:	e3403001 	movt	r3, #1	; 0x1
  3ad2b4:	e7942002 	ldr	r2, [r4, r2]
  3ad2b8:	e5922000 	ldr	r2, [r2]
  3ad2bc:	e7923003 	ldr	r3, [r2, r3]
  3ad2c0:	e593301c 	ldr	r3, [r3, #28]
  3ad2c4:	e1a00003 	mov	r0, r3
  3ad2c8:	e5933000 	ldr	r3, [r3]
  3ad2cc:	e1a0e00f 	mov	lr, pc
  3ad2d0:	e593f00c 	ldr	pc, [r3, #12]
  3ad2d4:	e59f3044 	ldr	r3, [pc, #68]	; 3ad320 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x84>
  3ad2d8:	e7941003 	ldr	r1, [r4, r3]
  3ad2dc:	e59f3040 	ldr	r3, [pc, #64]	; 3ad324 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x88>
  3ad2e0:	e7943003 	ldr	r3, [r4, r3]
  3ad2e4:	e2402001 	sub	r2, r0, #1	; 0x1
  3ad2e8:	e5910000 	ldr	r0, [r1]
  3ad2ec:	e5832000 	str	r2, [r3]
  3ad2f0:	eb0608a8 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3ad2f4:	ebff8e8d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ad2f8:	eb065032 	bl	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  3ad2fc:	e59f3024 	ldr	r3, [pc, #36]	; 3ad328 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x8c>
  3ad300:	e7943003 	ldr	r3, [r4, r3]
  3ad304:	e5d32000 	ldrb	r2, [r3]
  3ad308:	e3520000 	cmp	r2, #0	; 0x0
  3ad30c:	13a02000 	movne	r2, #0	; 0x0
  3ad310:	15c32000 	strbne	r2, [r3]
  3ad314:	e8bd8010 	pop	{r4, pc}
  3ad318:	00ad81f8 	.word	0x00ad81f8
  3ad31c:	000047e0 	.word	0x000047e0
  3ad320:	00000654 	.word	0x00000654
  3ad324:	000026d0 	.word	0x000026d0
  3ad328:	00001d84 	.word	0x00001d84
