/* _ZN16CLightFactoryVBOD0Ev
 * CLightFactoryVBO::~CLightFactoryVBO()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36063
 * Address: 0x0038a9b8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactoryVBO
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36063
 * Status: analysis listing
 */

0038a9b8 <_ZN16CLightFactoryVBOD0Ev>:
  38a9b8:	e59f302c 	ldr	r3, [pc, #44]	; 38a9ec <_ZN16CLightFactoryVBOD0Ev+0x34>
  38a9bc:	e59f202c 	ldr	r2, [pc, #44]	; 38a9f0 <_ZN16CLightFactoryVBOD0Ev+0x38>
  38a9c0:	e08f3003 	add	r3, pc, r3
  38a9c4:	e92d4010 	push	{r4, lr}
  38a9c8:	e7932002 	ldr	r2, [r3, r2]
  38a9cc:	e1a04000 	mov	r4, r0
  38a9d0:	e2822008 	add	r2, r2, #8	; 0x8
  38a9d4:	e5802000 	str	r2, [r0]
  38a9d8:	eb120f5f 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  38a9dc:	e1a00004 	mov	r0, r4
  38a9e0:	eb00071f 	bl	38c664 <_ZdlPv>
  38a9e4:	e1a00004 	mov	r0, r4
  38a9e8:	e8bd8010 	pop	{r4, pc}
  38a9ec:	00afaae4 	.word	0x00afaae4
  38a9f0:	00000e78 	.word	0x00000e78
