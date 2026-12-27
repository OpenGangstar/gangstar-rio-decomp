/* _ZN12EnvZoneTweakD0Ev
 * EnvZoneTweak::~EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31311
 * Address: 0x00491104  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31311
 * Status: analysis listing
 */

00491104 <_ZN12EnvZoneTweakD0Ev>:
  491104:	e59f302c 	ldr	r3, [pc, #44]	; 491138 <_ZN12EnvZoneTweakD0Ev+0x34>
  491108:	e59f202c 	ldr	r2, [pc, #44]	; 49113c <_ZN12EnvZoneTweakD0Ev+0x38>
  49110c:	e08f3003 	add	r3, pc, r3
  491110:	e92d4010 	push	{r4, lr}
  491114:	e7932002 	ldr	r2, [r3, r2]
  491118:	e1a04000 	mov	r4, r0
  49111c:	e2822008 	add	r2, r2, #8	; 0x8
  491120:	e5802000 	str	r2, [r0]
  491124:	eb11f66a 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  491128:	e1a00004 	mov	r0, r4
  49112c:	ebfbed4c 	bl	38c664 <_ZdlPv>
  491130:	e1a00004 	mov	r0, r4
  491134:	e8bd8010 	pop	{r4, pc}
  491138:	009f4398 	.word	0x009f4398
  49113c:	00003e54 	.word	0x00003e54
