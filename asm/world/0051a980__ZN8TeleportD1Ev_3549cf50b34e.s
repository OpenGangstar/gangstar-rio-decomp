/* _ZN8TeleportD1Ev
 * Teleport::~Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2194
 * Address: 0x0051a980  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2194
 * Status: analysis listing
 */

0051a980 <_ZN8TeleportD1Ev>:
  51a980:	e59f202c 	ldr	r2, [pc, #44]	; 51a9b4 <_ZN8TeleportD1Ev+0x34>
  51a984:	e59f302c 	ldr	r3, [pc, #44]	; 51a9b8 <_ZN8TeleportD1Ev+0x38>
  51a988:	e08f2002 	add	r2, pc, r2
  51a98c:	e92d4010 	push	{r4, lr}
  51a990:	e7923003 	ldr	r3, [r2, r3]
  51a994:	e1a04000 	mov	r4, r0
  51a998:	e2832f45 	add	r2, r3, #276	; 0x114
  51a99c:	e2833008 	add	r3, r3, #8	; 0x8
  51a9a0:	e5802004 	str	r2, [r0, #4]
  51a9a4:	e5803000 	str	r3, [r0]
  51a9a8:	ebfabfed 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51a9ac:	e1a00004 	mov	r0, r4
  51a9b0:	e8bd8010 	pop	{r4, pc}
  51a9b4:	0096ab1c 	.word	0x0096ab1c
  51a9b8:	00000824 	.word	0x00000824
