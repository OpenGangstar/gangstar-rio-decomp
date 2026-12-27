/* _ZN6Player12justStoleCarEP7Vehicle
 * Player::justStoleCar(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5356
 * Address: 0x004b5b00  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5356
 * Status: analysis listing
 */

004b5b00 <_ZN6Player12justStoleCarEP7Vehicle>:
  4b5b00:	e92d4070 	push	{r4, r5, r6, lr}
  4b5b04:	e2514000 	subs	r4, r1, #0	; 0x0
  4b5b08:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b5b0c:	e1a00004 	mov	r0, r4
  4b5b10:	eb05d334 	bl	62a7e8 <_ZN7Vehicle19getcarAchievementIDEv>
  4b5b14:	e59f3048 	ldr	r3, [pc, #72]	; 4b5b64 <_ZN6Player12justStoleCarEP7Vehicle+0x64>
  4b5b18:	e79f5003 	ldr	r5, [pc, r3]
  4b5b1c:	e1a01000 	mov	r1, r0
  4b5b20:	e1a00005 	mov	r0, r5
  4b5b24:	ebfeaa19 	bl	460390 <_ZN18AchievementManager12recordAllCarEi>
  4b5b28:	e1a00004 	mov	r0, r4
  4b5b2c:	eb05d318 	bl	62a794 <_ZN7Vehicle16getHasBeenStolenEv>
  4b5b30:	e3500000 	cmp	r0, #0	; 0x0
  4b5b34:	1a000007 	bne	4b5b58 <_ZN6Player12justStoleCarEP7Vehicle+0x58>
  4b5b38:	e5943518 	ldr	r3, [r4, #1304]
  4b5b3c:	e3130801 	tst	r3, #65536	; 0x10000
  4b5b40:	1a000004 	bne	4b5b58 <_ZN6Player12justStoleCarEP7Vehicle+0x58>
  4b5b44:	e1a00004 	mov	r0, r4
  4b5b48:	eb05d326 	bl	62a7e8 <_ZN7Vehicle19getcarAchievementIDEv>
  4b5b4c:	e1a01000 	mov	r1, r0
  4b5b50:	e1a00005 	mov	r0, r5
  4b5b54:	ebfeaa0a 	bl	460384 <_ZN18AchievementManager15recordCarStolenEi>
  4b5b58:	e1a00004 	mov	r0, r4
  4b5b5c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5b60:	ea05d308 	b	62a788 <_ZN7Vehicle16setHasBeenStolenEv>
  4b5b64:	009d0ffc 	.word	0x009d0ffc
