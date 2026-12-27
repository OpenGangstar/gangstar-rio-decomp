/* _ZN3NPC10NewAndLoadERKN7Structs3NPCEb
 * NPC::NewAndLoad(Structs::NPC const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3100
 * Address: 0x004a70d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3100
 * Status: analysis listing
 */

004a70d8 <_ZN3NPC10NewAndLoadERKN7Structs3NPCEb>:
  4a70d8:	e92d4070 	push	{r4, r5, r6, lr}
  4a70dc:	e1a05000 	mov	r5, r0
  4a70e0:	e1a00001 	mov	r0, r1
  4a70e4:	ebffffb0 	bl	4a6fac <_ZN3NPC3NewEb>
  4a70e8:	e1a01005 	mov	r1, r5
  4a70ec:	e3a02000 	mov	r2, #0	; 0x0
  4a70f0:	e1a04000 	mov	r4, r0
  4a70f4:	eb000314 	bl	4a7d4c <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE>
  4a70f8:	e1a00004 	mov	r0, r4
  4a70fc:	e5943000 	ldr	r3, [r4]
  4a7100:	e1a0e00f 	mov	lr, pc
  4a7104:	e593f03c 	ldr	pc, [r3, #60]
  4a7108:	e1a00004 	mov	r0, r4
  4a710c:	e8bd8070 	pop	{r4, r5, r6, pc}
