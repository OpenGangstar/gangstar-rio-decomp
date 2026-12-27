/* _ZN11WaterTweaksD0Ev
 * WaterTweaks::~WaterTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26860
 * Address: 0x00413898  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:WaterTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26860
 * Status: analysis listing
 */

00413898 <_ZN11WaterTweaksD0Ev>:
  413898:	e59f302c 	ldr	r3, [pc, #44]	; 4138cc <_ZN11WaterTweaksD0Ev+0x34>
  41389c:	e59f202c 	ldr	r2, [pc, #44]	; 4138d0 <_ZN11WaterTweaksD0Ev+0x38>
  4138a0:	e08f3003 	add	r3, pc, r3
  4138a4:	e92d4010 	push	{r4, lr}
  4138a8:	e7932002 	ldr	r2, [r3, r2]
  4138ac:	e1a04000 	mov	r4, r0
  4138b0:	e2822008 	add	r2, r2, #8	; 0x8
  4138b4:	e5802000 	str	r2, [r0]
  4138b8:	eb13ec85 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  4138bc:	e1a00004 	mov	r0, r4
  4138c0:	ebfde367 	bl	38c664 <_ZdlPv>
  4138c4:	e1a00004 	mov	r0, r4
  4138c8:	e8bd8010 	pop	{r4, pc}
  4138cc:	00a71c04 	.word	0x00a71c04
  4138d0:	00003e54 	.word	0x00003e54
