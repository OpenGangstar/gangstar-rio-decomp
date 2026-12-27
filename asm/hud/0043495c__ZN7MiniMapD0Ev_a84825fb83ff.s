/* _ZN7MiniMapD0Ev
 * MiniMap::~MiniMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34074
 * Address: 0x0043495c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 34074
 * Status: analysis listing
 */

0043495c <_ZN7MiniMapD0Ev>:
  43495c:	e92d4010 	push	{r4, lr}
  434960:	e1a04000 	mov	r4, r0
  434964:	ebffffc7 	bl	434888 <_ZN7MiniMapD1Ev>
  434968:	e1a00004 	mov	r0, r4
  43496c:	ebfd5f3c 	bl	38c664 <_ZdlPv>
  434970:	e1a00004 	mov	r0, r4
  434974:	e8bd8010 	pop	{r4, pc}
