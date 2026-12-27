/* _ZN16CLightFactoryVBOD1Ev
 * CLightFactoryVBO::~CLightFactoryVBO()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30119
 * Address: 0x0038a984  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactoryVBO
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30119
 * Status: analysis listing
 */

0038a984 <_ZN16CLightFactoryVBOD1Ev>:
  38a984:	e59f3024 	ldr	r3, [pc, #36]	; 38a9b0 <_ZN16CLightFactoryVBOD1Ev+0x2c>
  38a988:	e59f2024 	ldr	r2, [pc, #36]	; 38a9b4 <_ZN16CLightFactoryVBOD1Ev+0x30>
  38a98c:	e08f3003 	add	r3, pc, r3
  38a990:	e92d4010 	push	{r4, lr}
  38a994:	e7932002 	ldr	r2, [r3, r2]
  38a998:	e1a04000 	mov	r4, r0
  38a99c:	e2822008 	add	r2, r2, #8	; 0x8
  38a9a0:	e5802000 	str	r2, [r0]
  38a9a4:	eb120f6c 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  38a9a8:	e1a00004 	mov	r0, r4
  38a9ac:	e8bd8010 	pop	{r4, pc}
  38a9b0:	00afab18 	.word	0x00afab18
  38a9b4:	00000e78 	.word	0x00000e78
