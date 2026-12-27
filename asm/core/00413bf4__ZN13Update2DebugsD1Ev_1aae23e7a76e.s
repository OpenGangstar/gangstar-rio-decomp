/* _ZN13Update2DebugsD1Ev
 * Update2Debugs::~Update2Debugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21140
 * Address: 0x00413bf4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Update2Debugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21140
 * Status: analysis listing
 */

00413bf4 <_ZN13Update2DebugsD1Ev>:
  413bf4:	e59f3024 	ldr	r3, [pc, #36]	; 413c20 <_ZN13Update2DebugsD1Ev+0x2c>
  413bf8:	e59f2024 	ldr	r2, [pc, #36]	; 413c24 <_ZN13Update2DebugsD1Ev+0x30>
  413bfc:	e08f3003 	add	r3, pc, r3
  413c00:	e92d4010 	push	{r4, lr}
  413c04:	e7932002 	ldr	r2, [r3, r2]
  413c08:	e1a04000 	mov	r4, r0
  413c0c:	e2822008 	add	r2, r2, #8	; 0x8
  413c10:	e5802000 	str	r2, [r0]
  413c14:	eb13ebae 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413c18:	e1a00004 	mov	r0, r4
  413c1c:	e8bd8010 	pop	{r4, pc}
  413c20:	00a718a8 	.word	0x00a718a8
  413c24:	00003e54 	.word	0x00003e54
