/* _ZN9Character18setDriveRecklesslyEb
 * Character::setDriveRecklessly(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34596
 * Address: 0x0056ac50  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34596
 * Status: analysis listing
 */

0056ac50 <_ZN9Character18setDriveRecklesslyEb>:
  56ac50:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  56ac54:	e2515000 	subs	r5, r1, #0	; 0x0
  56ac58:	e1a04000 	mov	r4, r0
  56ac5c:	0a000011 	beq	56aca8 <_ZN9Character18setDriveRecklesslyEb+0x58>
  56ac60:	e5905884 	ldr	r5, [r0, #2180]
  56ac64:	e3550000 	cmp	r5, #0	; 0x0
  56ac68:	0a000006 	beq	56ac88 <_ZN9Character18setDriveRecklesslyEb+0x38>
  56ac6c:	e1a00005 	mov	r0, r5
  56ac70:	e59510f4 	ldr	r1, [r5, #244]
  56ac74:	e3a02000 	mov	r2, #0	; 0x0
  56ac78:	eb030967 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  56ac7c:	e5953518 	ldr	r3, [r5, #1304]
  56ac80:	e3833a01 	orr	r3, r3, #4096	; 0x1000
  56ac84:	e5853518 	str	r3, [r5, #1304]
  56ac88:	e30038b8 	movw	r3, #2232	; 0x8b8
  56ac8c:	e3a06004 	mov	r6, #4	; 0x4
  56ac90:	e3a07000 	mov	r7, #0	; 0x0
  56ac94:	e18480d3 	ldrd	r8, [r4, r3]
  56ac98:	e1880006 	orr	r0, r8, r6
  56ac9c:	e1891007 	orr	r1, r9, r7
  56aca0:	e18400f3 	strd	r0, [r4, r3]
  56aca4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  56aca8:	e5900884 	ldr	r0, [r0, #2180]
  56acac:	e3500000 	cmp	r0, #0	; 0x0
  56acb0:	0a000005 	beq	56accc <_ZN9Character18setDriveRecklesslyEb+0x7c>
  56acb4:	eb030b5a 	bl	62da24 <_ZN7Vehicle10clearChaseEv>
  56acb8:	e1a00004 	mov	r0, r4
  56acbc:	eb00a265 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  56acc0:	e1a00004 	mov	r0, r4
  56acc4:	e1a01005 	mov	r1, r5
  56acc8:	eb002b60 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  56accc:	e30038b8 	movw	r3, #2232	; 0x8b8
  56acd0:	e3e06004 	mvn	r6, #4	; 0x4
  56acd4:	e3e07000 	mvn	r7, #0	; 0x0
  56acd8:	e18480d3 	ldrd	r8, [r4, r3]
  56acdc:	e0080006 	and	r0, r8, r6
  56ace0:	e0091007 	and	r1, r9, r7
  56ace4:	e18400f3 	strd	r0, [r4, r3]
  56ace8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
