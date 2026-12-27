/* _ZN9CinematicD1Ev
 * Cinematic::~Cinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17945
 * Address: 0x00413b84  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Cinematic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17945
 * Status: analysis listing
 */

00413b84 <_ZN9CinematicD1Ev>:
  413b84:	e59f3024 	ldr	r3, [pc, #36]	; 413bb0 <_ZN9CinematicD1Ev+0x2c>
  413b88:	e59f2024 	ldr	r2, [pc, #36]	; 413bb4 <_ZN9CinematicD1Ev+0x30>
  413b8c:	e08f3003 	add	r3, pc, r3
  413b90:	e92d4010 	push	{r4, lr}
  413b94:	e7932002 	ldr	r2, [r3, r2]
  413b98:	e1a04000 	mov	r4, r0
  413b9c:	e2822008 	add	r2, r2, #8	; 0x8
  413ba0:	e5802000 	str	r2, [r0]
  413ba4:	eb13ebca 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413ba8:	e1a00004 	mov	r0, r4
  413bac:	e8bd8010 	pop	{r4, pc}
  413bb0:	00a71918 	.word	0x00a71918
  413bb4:	00003e54 	.word	0x00003e54
