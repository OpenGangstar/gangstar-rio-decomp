/* _ZN11OptimTweaksD1Ev
 * OptimTweaks::~OptimTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20272
 * Address: 0x00413b14  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20272
 * Status: analysis listing
 */

00413b14 <_ZN11OptimTweaksD1Ev>:
  413b14:	e59f3024 	ldr	r3, [pc, #36]	; 413b40 <_ZN11OptimTweaksD1Ev+0x2c>
  413b18:	e59f2024 	ldr	r2, [pc, #36]	; 413b44 <_ZN11OptimTweaksD1Ev+0x30>
  413b1c:	e08f3003 	add	r3, pc, r3
  413b20:	e92d4010 	push	{r4, lr}
  413b24:	e7932002 	ldr	r2, [r3, r2]
  413b28:	e1a04000 	mov	r4, r0
  413b2c:	e2822008 	add	r2, r2, #8	; 0x8
  413b30:	e5802000 	str	r2, [r0]
  413b34:	eb13ebe6 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413b38:	e1a00004 	mov	r0, r4
  413b3c:	e8bd8010 	pop	{r4, pc}
  413b40:	00a71988 	.word	0x00a71988
  413b44:	00003e54 	.word	0x00003e54
