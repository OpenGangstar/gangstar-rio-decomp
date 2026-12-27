/* _ZN21CHijackWithFadeFactoyD1Ev
 * CHijackWithFadeFactoy::~CHijackWithFadeFactoy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31126
 * Address: 0x0038aac4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CHijackWithFadeFactoy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31126
 * Status: analysis listing
 */

0038aac4 <_ZN21CHijackWithFadeFactoyD1Ev>:
  38aac4:	e59f3024 	ldr	r3, [pc, #36]	; 38aaf0 <_ZN21CHijackWithFadeFactoyD1Ev+0x2c>
  38aac8:	e59f2024 	ldr	r2, [pc, #36]	; 38aaf4 <_ZN21CHijackWithFadeFactoyD1Ev+0x30>
  38aacc:	e08f3003 	add	r3, pc, r3
  38aad0:	e92d4010 	push	{r4, lr}
  38aad4:	e7932002 	ldr	r2, [r3, r2]
  38aad8:	e1a04000 	mov	r4, r0
  38aadc:	e2822008 	add	r2, r2, #8	; 0x8
  38aae0:	e5802000 	str	r2, [r0]
  38aae4:	eb120f1c 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  38aae8:	e1a00004 	mov	r0, r4
  38aaec:	e8bd8010 	pop	{r4, pc}
  38aaf0:	00afa9d8 	.word	0x00afa9d8
  38aaf4:	00000e78 	.word	0x00000e78
