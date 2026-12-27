/* _ZNK9Character18getGuardZoneCenterEv
 * Character::getGuardZoneCenter() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20437
 * Address: 0x0057f138  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20437
 * Status: analysis listing
 */

0057f138 <_ZNK9Character18getGuardZoneCenterEv>:
  57f138:	e92d4010 	push	{r4, lr}
  57f13c:	e5912914 	ldr	r2, [r1, #2324]
  57f140:	e1a03001 	mov	r3, r1
  57f144:	e1a04000 	mov	r4, r0
  57f148:	e3520000 	cmp	r2, #0	; 0x0
  57f14c:	05913930 	ldreq	r3, [r1, #2352]
  57f150:	01a01003 	moveq	r1, r3
  57f154:	e5933000 	ldr	r3, [r3]
  57f158:	e1a0e00f 	mov	lr, pc
  57f15c:	e593f06c 	ldr	pc, [r3, #108]
  57f160:	e1a00004 	mov	r0, r4
  57f164:	e8bd8010 	pop	{r4, pc}
