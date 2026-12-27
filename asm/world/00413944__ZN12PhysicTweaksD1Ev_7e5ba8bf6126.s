/* _ZN12PhysicTweaksD1Ev
 * PhysicTweaks::~PhysicTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31214
 * Address: 0x00413944  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31214
 * Status: analysis listing
 */

00413944 <_ZN12PhysicTweaksD1Ev>:
  413944:	e59f3024 	ldr	r3, [pc, #36]	; 413970 <_ZN12PhysicTweaksD1Ev+0x2c>
  413948:	e59f2024 	ldr	r2, [pc, #36]	; 413974 <_ZN12PhysicTweaksD1Ev+0x30>
  41394c:	e08f3003 	add	r3, pc, r3
  413950:	e92d4010 	push	{r4, lr}
  413954:	e7932002 	ldr	r2, [r3, r2]
  413958:	e1a04000 	mov	r4, r0
  41395c:	e2822008 	add	r2, r2, #8	; 0x8
  413960:	e5802000 	str	r2, [r0]
  413964:	eb13ec5a 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413968:	e1a00004 	mov	r0, r4
  41396c:	e8bd8010 	pop	{r4, pc}
  413970:	00a71b58 	.word	0x00a71b58
  413974:	00003e54 	.word	0x00003e54
