/* _ZN13CubeMapTweaksD0Ev
 * CubeMapTweaks::~CubeMapTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13560
 * Address: 0x00413828  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13560
 * Status: analysis listing
 */

00413828 <_ZN13CubeMapTweaksD0Ev>:
  413828:	e59f302c 	ldr	r3, [pc, #44]	; 41385c <_ZN13CubeMapTweaksD0Ev+0x34>
  41382c:	e59f202c 	ldr	r2, [pc, #44]	; 413860 <_ZN13CubeMapTweaksD0Ev+0x38>
  413830:	e08f3003 	add	r3, pc, r3
  413834:	e92d4010 	push	{r4, lr}
  413838:	e7932002 	ldr	r2, [r3, r2]
  41383c:	e1a04000 	mov	r4, r0
  413840:	e2822008 	add	r2, r2, #8	; 0x8
  413844:	e5802000 	str	r2, [r0]
  413848:	eb13eca1 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  41384c:	e1a00004 	mov	r0, r4
  413850:	ebfde383 	bl	38c664 <_ZdlPv>
  413854:	e1a00004 	mov	r0, r4
  413858:	e8bd8010 	pop	{r4, pc}
  41385c:	00a71c74 	.word	0x00a71c74
  413860:	00003e54 	.word	0x00003e54
