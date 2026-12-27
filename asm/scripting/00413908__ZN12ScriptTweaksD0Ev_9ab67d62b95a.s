/* _ZN12ScriptTweaksD0Ev
 * ScriptTweaks::~ScriptTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34370
 * Address: 0x00413908  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34370
 * Status: analysis listing
 */

00413908 <_ZN12ScriptTweaksD0Ev>:
  413908:	e59f302c 	ldr	r3, [pc, #44]	; 41393c <_ZN12ScriptTweaksD0Ev+0x34>
  41390c:	e59f202c 	ldr	r2, [pc, #44]	; 413940 <_ZN12ScriptTweaksD0Ev+0x38>
  413910:	e08f3003 	add	r3, pc, r3
  413914:	e92d4010 	push	{r4, lr}
  413918:	e7932002 	ldr	r2, [r3, r2]
  41391c:	e1a04000 	mov	r4, r0
  413920:	e2822008 	add	r2, r2, #8	; 0x8
  413924:	e5802000 	str	r2, [r0]
  413928:	eb13ec69 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  41392c:	e1a00004 	mov	r0, r4
  413930:	ebfde34b 	bl	38c664 <_ZdlPv>
  413934:	e1a00004 	mov	r0, r4
  413938:	e8bd8010 	pop	{r4, pc}
  41393c:	00a71b94 	.word	0x00a71b94
  413940:	00003e54 	.word	0x00003e54
