/* _ZN11OptimTweaksD0Ev
 * OptimTweaks::~OptimTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7946
 * Address: 0x00413b48  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7946
 * Status: analysis listing
 */

00413b48 <_ZN11OptimTweaksD0Ev>:
  413b48:	e59f302c 	ldr	r3, [pc, #44]	; 413b7c <_ZN11OptimTweaksD0Ev+0x34>
  413b4c:	e59f202c 	ldr	r2, [pc, #44]	; 413b80 <_ZN11OptimTweaksD0Ev+0x38>
  413b50:	e08f3003 	add	r3, pc, r3
  413b54:	e92d4010 	push	{r4, lr}
  413b58:	e7932002 	ldr	r2, [r3, r2]
  413b5c:	e1a04000 	mov	r4, r0
  413b60:	e2822008 	add	r2, r2, #8	; 0x8
  413b64:	e5802000 	str	r2, [r0]
  413b68:	eb13ebd9 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413b6c:	e1a00004 	mov	r0, r4
  413b70:	ebfde2bb 	bl	38c664 <_ZdlPv>
  413b74:	e1a00004 	mov	r0, r4
  413b78:	e8bd8010 	pop	{r4, pc}
  413b7c:	00a71954 	.word	0x00a71954
  413b80:	00003e54 	.word	0x00003e54
