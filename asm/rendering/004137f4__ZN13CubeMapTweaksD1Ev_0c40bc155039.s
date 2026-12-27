/* _ZN13CubeMapTweaksD1Ev
 * CubeMapTweaks::~CubeMapTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20174
 * Address: 0x004137f4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20174
 * Status: analysis listing
 */

004137f4 <_ZN13CubeMapTweaksD1Ev>:
  4137f4:	e59f3024 	ldr	r3, [pc, #36]	; 413820 <_ZN13CubeMapTweaksD1Ev+0x2c>
  4137f8:	e59f2024 	ldr	r2, [pc, #36]	; 413824 <_ZN13CubeMapTweaksD1Ev+0x30>
  4137fc:	e08f3003 	add	r3, pc, r3
  413800:	e92d4010 	push	{r4, lr}
  413804:	e7932002 	ldr	r2, [r3, r2]
  413808:	e1a04000 	mov	r4, r0
  41380c:	e2822008 	add	r2, r2, #8	; 0x8
  413810:	e5802000 	str	r2, [r0]
  413814:	eb13ecae 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413818:	e1a00004 	mov	r0, r4
  41381c:	e8bd8010 	pop	{r4, pc}
  413820:	00a71ca8 	.word	0x00a71ca8
  413824:	00003e54 	.word	0x00003e54
