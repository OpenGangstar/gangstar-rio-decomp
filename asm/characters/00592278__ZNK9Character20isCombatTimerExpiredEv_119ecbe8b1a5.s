/* _ZNK9Character20isCombatTimerExpiredEv
 * Character::isCombatTimerExpired() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28792
 * Address: 0x00592278  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28792
 * Status: analysis listing
 */

00592278 <_ZNK9Character20isCombatTimerExpiredEv>:
  592278:	e59f2048 	ldr	r2, [pc, #72]	; 5922c8 <_ZNK9Character20isCombatTimerExpiredEv+0x50>
  59227c:	e3073abc 	movw	r3, #31420	; 0x7abc
  592280:	e92d4010 	push	{r4, lr}
  592284:	e79f2002 	ldr	r2, [pc, r2]
  592288:	e3403001 	movt	r3, #1	; 0x1
  59228c:	e1a04000 	mov	r4, r0
  592290:	e5922000 	ldr	r2, [r2]
  592294:	e7923003 	ldr	r3, [r2, r3]
  592298:	e593301c 	ldr	r3, [r3, #28]
  59229c:	e1a00003 	mov	r0, r3
  5922a0:	e5933000 	ldr	r3, [r3]
  5922a4:	e1a0e00f 	mov	lr, pc
  5922a8:	e593f010 	ldr	pc, [r3, #16]
  5922ac:	e59439c0 	ldr	r3, [r4, #2496]
  5922b0:	e2833e5d 	add	r3, r3, #1488	; 0x5d0
  5922b4:	e283300c 	add	r3, r3, #12	; 0xc
  5922b8:	e1530000 	cmp	r3, r0
  5922bc:	83a00000 	movhi	r0, #0	; 0x0
  5922c0:	93a00001 	movls	r0, #1	; 0x1
  5922c4:	e8bd8010 	pop	{r4, pc}
  5922c8:	008f7a00 	.word	0x008f7a00
