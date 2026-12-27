/* _ZN11SpawnDebugsD1Ev
 * SpawnDebugs::~SpawnDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35332
 * Address: 0x00413c64  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35332
 * Status: analysis listing
 */

00413c64 <_ZN11SpawnDebugsD1Ev>:
  413c64:	e59f3024 	ldr	r3, [pc, #36]	; 413c90 <_ZN11SpawnDebugsD1Ev+0x2c>
  413c68:	e59f2024 	ldr	r2, [pc, #36]	; 413c94 <_ZN11SpawnDebugsD1Ev+0x30>
  413c6c:	e08f3003 	add	r3, pc, r3
  413c70:	e92d4010 	push	{r4, lr}
  413c74:	e7932002 	ldr	r2, [r3, r2]
  413c78:	e1a04000 	mov	r4, r0
  413c7c:	e2822008 	add	r2, r2, #8	; 0x8
  413c80:	e5802000 	str	r2, [r0]
  413c84:	eb13eb92 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413c88:	e1a00004 	mov	r0, r4
  413c8c:	e8bd8010 	pop	{r4, pc}
  413c90:	00a71838 	.word	0x00a71838
  413c94:	00003e54 	.word	0x00003e54
