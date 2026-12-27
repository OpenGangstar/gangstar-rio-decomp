/* _ZN9CinematicD0Ev
 * Cinematic::~Cinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24356
 * Address: 0x00413bb8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Cinematic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24356
 * Status: analysis listing
 */

00413bb8 <_ZN9CinematicD0Ev>:
  413bb8:	e59f302c 	ldr	r3, [pc, #44]	; 413bec <_ZN9CinematicD0Ev+0x34>
  413bbc:	e59f202c 	ldr	r2, [pc, #44]	; 413bf0 <_ZN9CinematicD0Ev+0x38>
  413bc0:	e08f3003 	add	r3, pc, r3
  413bc4:	e92d4010 	push	{r4, lr}
  413bc8:	e7932002 	ldr	r2, [r3, r2]
  413bcc:	e1a04000 	mov	r4, r0
  413bd0:	e2822008 	add	r2, r2, #8	; 0x8
  413bd4:	e5802000 	str	r2, [r0]
  413bd8:	eb13ebbd 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413bdc:	e1a00004 	mov	r0, r4
  413be0:	ebfde29f 	bl	38c664 <_ZdlPv>
  413be4:	e1a00004 	mov	r0, r4
  413be8:	e8bd8010 	pop	{r4, pc}
  413bec:	00a718e4 	.word	0x00a718e4
  413bf0:	00003e54 	.word	0x00003e54
