/* _ZNK11LevelObject12hasHighlightEv
 * LevelObject::hasHighlight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27541
 * Address: 0x005ec958  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 27541
 * Status: analysis listing
 */

005ec958 <_ZNK11LevelObject12hasHighlightEv>:
  5ec958:	e5900028 	ldr	r0, [r0, #40]
  5ec95c:	e3500000 	cmp	r0, #0	; 0x0
  5ec960:	012fff1e 	bxeq	lr
  5ec964:	e59000f8 	ldr	r0, [r0, #248]
  5ec968:	e2000018 	and	r0, r0, #24	; 0x18
  5ec96c:	e3500018 	cmp	r0, #24	; 0x18
  5ec970:	13a00000 	movne	r0, #0	; 0x0
  5ec974:	03a00001 	moveq	r0, #1	; 0x1
  5ec978:	e12fff1e 	bx	lr
