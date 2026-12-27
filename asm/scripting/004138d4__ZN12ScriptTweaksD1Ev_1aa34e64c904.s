/* _ZN12ScriptTweaksD1Ev
 * ScriptTweaks::~ScriptTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27135
 * Address: 0x004138d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27135
 * Status: analysis listing
 */

004138d4 <_ZN12ScriptTweaksD1Ev>:
  4138d4:	e59f3024 	ldr	r3, [pc, #36]	; 413900 <_ZN12ScriptTweaksD1Ev+0x2c>
  4138d8:	e59f2024 	ldr	r2, [pc, #36]	; 413904 <_ZN12ScriptTweaksD1Ev+0x30>
  4138dc:	e08f3003 	add	r3, pc, r3
  4138e0:	e92d4010 	push	{r4, lr}
  4138e4:	e7932002 	ldr	r2, [r3, r2]
  4138e8:	e1a04000 	mov	r4, r0
  4138ec:	e2822008 	add	r2, r2, #8	; 0x8
  4138f0:	e5802000 	str	r2, [r0]
  4138f4:	eb13ec76 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  4138f8:	e1a00004 	mov	r0, r4
  4138fc:	e8bd8010 	pop	{r4, pc}
  413900:	00a71bc8 	.word	0x00a71bc8
  413904:	00003e54 	.word	0x00003e54
