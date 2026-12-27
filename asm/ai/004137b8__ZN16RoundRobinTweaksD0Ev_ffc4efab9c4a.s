/* _ZN16RoundRobinTweaksD0Ev
 * RoundRobinTweaks::~RoundRobinTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13727
 * Address: 0x004137b8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:RoundRobinTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13727
 * Status: analysis listing
 */

004137b8 <_ZN16RoundRobinTweaksD0Ev>:
  4137b8:	e59f302c 	ldr	r3, [pc, #44]	; 4137ec <_ZN16RoundRobinTweaksD0Ev+0x34>
  4137bc:	e59f202c 	ldr	r2, [pc, #44]	; 4137f0 <_ZN16RoundRobinTweaksD0Ev+0x38>
  4137c0:	e08f3003 	add	r3, pc, r3
  4137c4:	e92d4010 	push	{r4, lr}
  4137c8:	e7932002 	ldr	r2, [r3, r2]
  4137cc:	e1a04000 	mov	r4, r0
  4137d0:	e2822008 	add	r2, r2, #8	; 0x8
  4137d4:	e5802000 	str	r2, [r0]
  4137d8:	eb13ecbd 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  4137dc:	e1a00004 	mov	r0, r4
  4137e0:	ebfde39f 	bl	38c664 <_ZdlPv>
  4137e4:	e1a00004 	mov	r0, r4
  4137e8:	e8bd8010 	pop	{r4, pc}
  4137ec:	00a71ce4 	.word	0x00a71ce4
  4137f0:	00003e54 	.word	0x00003e54
