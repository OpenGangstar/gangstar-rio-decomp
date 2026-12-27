/* _ZN11SpawnDebugsD0Ev
 * SpawnDebugs::~SpawnDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 967
 * Address: 0x00413c98  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 967
 * Status: analysis listing
 */

00413c98 <_ZN11SpawnDebugsD0Ev>:
  413c98:	e59f302c 	ldr	r3, [pc, #44]	; 413ccc <_ZN11SpawnDebugsD0Ev+0x34>
  413c9c:	e59f202c 	ldr	r2, [pc, #44]	; 413cd0 <_ZN11SpawnDebugsD0Ev+0x38>
  413ca0:	e08f3003 	add	r3, pc, r3
  413ca4:	e92d4010 	push	{r4, lr}
  413ca8:	e7932002 	ldr	r2, [r3, r2]
  413cac:	e1a04000 	mov	r4, r0
  413cb0:	e2822008 	add	r2, r2, #8	; 0x8
  413cb4:	e5802000 	str	r2, [r0]
  413cb8:	eb13eb85 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413cbc:	e1a00004 	mov	r0, r4
  413cc0:	ebfde267 	bl	38c664 <_ZdlPv>
  413cc4:	e1a00004 	mov	r0, r4
  413cc8:	e8bd8010 	pop	{r4, pc}
  413ccc:	00a71804 	.word	0x00a71804
  413cd0:	00003e54 	.word	0x00003e54
