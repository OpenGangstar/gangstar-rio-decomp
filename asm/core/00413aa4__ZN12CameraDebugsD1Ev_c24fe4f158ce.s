/* _ZN12CameraDebugsD1Ev
 * CameraDebugs::~CameraDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8432
 * Address: 0x00413aa4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8432
 * Status: analysis listing
 */

00413aa4 <_ZN12CameraDebugsD1Ev>:
  413aa4:	e59f3024 	ldr	r3, [pc, #36]	; 413ad0 <_ZN12CameraDebugsD1Ev+0x2c>
  413aa8:	e59f2024 	ldr	r2, [pc, #36]	; 413ad4 <_ZN12CameraDebugsD1Ev+0x30>
  413aac:	e08f3003 	add	r3, pc, r3
  413ab0:	e92d4010 	push	{r4, lr}
  413ab4:	e7932002 	ldr	r2, [r3, r2]
  413ab8:	e1a04000 	mov	r4, r0
  413abc:	e2822008 	add	r2, r2, #8	; 0x8
  413ac0:	e5802000 	str	r2, [r0]
  413ac4:	eb13ec02 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413ac8:	e1a00004 	mov	r0, r4
  413acc:	e8bd8010 	pop	{r4, pc}
  413ad0:	00a719f8 	.word	0x00a719f8
  413ad4:	00003e54 	.word	0x00003e54
