/* _ZN6WeaponD0Ev
 * Weapon::~Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3788
 * Address: 0x00420184  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3788
 * Status: analysis listing
 */

00420184 <_ZN6WeaponD0Ev>:
  420184:	e92d4010 	push	{r4, lr}
  420188:	e1a04000 	mov	r4, r0
  42018c:	ebfffed8 	bl	41fcf4 <_ZN6WeaponD1Ev>
  420190:	e1a00004 	mov	r0, r4
  420194:	ebfdb132 	bl	38c664 <_ZdlPv>
  420198:	e1a00004 	mov	r0, r4
  42019c:	e8bd8010 	pop	{r4, pc}
