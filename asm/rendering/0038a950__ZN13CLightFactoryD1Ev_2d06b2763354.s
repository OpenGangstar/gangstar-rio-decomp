/* _ZN13CLightFactoryD1Ev
 * CLightFactory::~CLightFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33411
 * Address: 0x0038a950  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33411
 * Status: analysis listing
 */

0038a950 <_ZN13CLightFactoryD1Ev>:
  38a950:	e59f3024 	ldr	r3, [pc, #36]	; 38a97c <_ZN13CLightFactoryD1Ev+0x2c>
  38a954:	e59f2024 	ldr	r2, [pc, #36]	; 38a980 <_ZN13CLightFactoryD1Ev+0x30>
  38a958:	e08f3003 	add	r3, pc, r3
  38a95c:	e92d4010 	push	{r4, lr}
  38a960:	e7932002 	ldr	r2, [r3, r2]
  38a964:	e1a04000 	mov	r4, r0
  38a968:	e2822008 	add	r2, r2, #8	; 0x8
  38a96c:	e5802000 	str	r2, [r0]
  38a970:	eb120f79 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  38a974:	e1a00004 	mov	r0, r4
  38a978:	e8bd8010 	pop	{r4, pc}
  38a97c:	00afab4c 	.word	0x00afab4c
  38a980:	00000e78 	.word	0x00000e78
