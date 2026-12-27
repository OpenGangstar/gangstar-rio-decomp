/* _ZN11WaterTweaksD1Ev
 * WaterTweaks::~WaterTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33099
 * Address: 0x00413864  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:WaterTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33099
 * Status: analysis listing
 */

00413864 <_ZN11WaterTweaksD1Ev>:
  413864:	e59f3024 	ldr	r3, [pc, #36]	; 413890 <_ZN11WaterTweaksD1Ev+0x2c>
  413868:	e59f2024 	ldr	r2, [pc, #36]	; 413894 <_ZN11WaterTweaksD1Ev+0x30>
  41386c:	e08f3003 	add	r3, pc, r3
  413870:	e92d4010 	push	{r4, lr}
  413874:	e7932002 	ldr	r2, [r3, r2]
  413878:	e1a04000 	mov	r4, r0
  41387c:	e2822008 	add	r2, r2, #8	; 0x8
  413880:	e5802000 	str	r2, [r0]
  413884:	eb13ec92 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413888:	e1a00004 	mov	r0, r4
  41388c:	e8bd8010 	pop	{r4, pc}
  413890:	00a71c38 	.word	0x00a71c38
  413894:	00003e54 	.word	0x00003e54
