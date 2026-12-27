/* _ZN9PerfTweakD0Ev
 * PerfTweak::~PerfTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7685
 * Address: 0x00413748  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PerfTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7685
 * Status: analysis listing
 */

00413748 <_ZN9PerfTweakD0Ev>:
  413748:	e59f302c 	ldr	r3, [pc, #44]	; 41377c <_ZN9PerfTweakD0Ev+0x34>
  41374c:	e59f202c 	ldr	r2, [pc, #44]	; 413780 <_ZN9PerfTweakD0Ev+0x38>
  413750:	e08f3003 	add	r3, pc, r3
  413754:	e92d4010 	push	{r4, lr}
  413758:	e7932002 	ldr	r2, [r3, r2]
  41375c:	e1a04000 	mov	r4, r0
  413760:	e2822008 	add	r2, r2, #8	; 0x8
  413764:	e5802000 	str	r2, [r0]
  413768:	eb13ecd9 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  41376c:	e1a00004 	mov	r0, r4
  413770:	ebfde3bb 	bl	38c664 <_ZdlPv>
  413774:	e1a00004 	mov	r0, r4
  413778:	e8bd8010 	pop	{r4, pc}
  41377c:	00a71d54 	.word	0x00a71d54
  413780:	00003e54 	.word	0x00003e54
