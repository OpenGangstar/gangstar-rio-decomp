/* _ZN6Player3NewEb
 * Player::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18413
 * Address: 0x004af6d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18413
 * Status: analysis listing
 */

004af6d8 <_ZN6Player3NewEb>:
  4af6d8:	e59f102c 	ldr	r1, [pc, #44]	; 4af70c <_ZN6Player3NewEb+0x34>
  4af6dc:	e3a020e3 	mov	r2, #227	; 0xe3
  4af6e0:	e92d4070 	push	{r4, r5, r6, lr}
  4af6e4:	e3a03001 	mov	r3, #1	; 0x1
  4af6e8:	e1a04000 	mov	r4, r0
  4af6ec:	e08f1001 	add	r1, pc, r1
  4af6f0:	e3a00ed1 	mov	r0, #3344	; 0xd10
  4af6f4:	ebfb72ec 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4af6f8:	e1a01004 	mov	r1, r4
  4af6fc:	e1a05000 	mov	r5, r0
  4af700:	eb000e3e 	bl	4b3000 <_ZN6PlayerC1Eb>
  4af704:	e1a00005 	mov	r0, r5
  4af708:	e8bd8070 	pop	{r4, r5, r6, pc}
  4af70c:	0087e1c0 	.word	0x0087e1c0
