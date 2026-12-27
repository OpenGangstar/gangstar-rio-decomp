/* _ZN6Player23getTotalTimedKillStreakEb
 * Player::getTotalTimedKillStreak(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22841
 * Address: 0x004b97d0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 22841
 * Status: analysis listing
 */

004b97d0 <_ZN6Player23getTotalTimedKillStreakEb>:
  4b97d0:	e92d4070 	push	{r4, r5, r6, lr}
  4b97d4:	e2515000 	subs	r5, r1, #0	; 0x0
  4b97d8:	e1a04000 	mov	r4, r0
  4b97dc:	0a000001 	beq	4b97e8 <_ZN6Player23getTotalTimedKillStreakEb+0x18>
  4b97e0:	e5940b50 	ldr	r0, [r4, #2896]
  4b97e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b97e8:	e59f204c 	ldr	r2, [pc, #76]	; 4b983c <_ZN6Player23getTotalTimedKillStreakEb+0x6c>
  4b97ec:	e3073abc 	movw	r3, #31420	; 0x7abc
  4b97f0:	e3403001 	movt	r3, #1	; 0x1
  4b97f4:	e79f2002 	ldr	r2, [pc, r2]
  4b97f8:	e5922000 	ldr	r2, [r2]
  4b97fc:	e7923003 	ldr	r3, [r2, r3]
  4b9800:	e593301c 	ldr	r3, [r3, #28]
  4b9804:	e1a00003 	mov	r0, r3
  4b9808:	e5933000 	ldr	r3, [r3]
  4b980c:	e1a0e00f 	mov	lr, pc
  4b9810:	e593f00c 	ldr	pc, [r3, #12]
  4b9814:	e5942b48 	ldr	r2, [r4, #2888]
  4b9818:	e5943b4c 	ldr	r3, [r4, #2892]
  4b981c:	e0622000 	rsb	r2, r2, r0
  4b9820:	e1520003 	cmp	r2, r3
  4b9824:	9affffed 	bls	4b97e0 <_ZN6Player23getTotalTimedKillStreakEb+0x10>
  4b9828:	e5940b50 	ldr	r0, [r4, #2896]
  4b982c:	e3500000 	cmp	r0, #0	; 0x0
  4b9830:	c5845b50 	strgt	r5, [r4, #2896]
  4b9834:	c1a00005 	movgt	r0, r5
  4b9838:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b983c:	009d0490 	.word	0x009d0490
