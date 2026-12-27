/* _ZN9PerfTweakD1Ev
 * PerfTweak::~PerfTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24131
 * Address: 0x00413714  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PerfTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24131
 * Status: analysis listing
 */

00413714 <_ZN9PerfTweakD1Ev>:
  413714:	e59f3024 	ldr	r3, [pc, #36]	; 413740 <_ZN9PerfTweakD1Ev+0x2c>
  413718:	e59f2024 	ldr	r2, [pc, #36]	; 413744 <_ZN9PerfTweakD1Ev+0x30>
  41371c:	e08f3003 	add	r3, pc, r3
  413720:	e92d4010 	push	{r4, lr}
  413724:	e7932002 	ldr	r2, [r3, r2]
  413728:	e1a04000 	mov	r4, r0
  41372c:	e2822008 	add	r2, r2, #8	; 0x8
  413730:	e5802000 	str	r2, [r0]
  413734:	eb13ece6 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413738:	e1a00004 	mov	r0, r4
  41373c:	e8bd8010 	pop	{r4, pc}
  413740:	00a71d88 	.word	0x00a71d88
  413744:	00003e54 	.word	0x00003e54
