/* _ZN6Player12grenadeAbortEv
 * Player::grenadeAbort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3933
 * Address: 0x004b8f90  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 3933
 * Status: analysis listing
 */

004b8f90 <_ZN6Player12grenadeAbortEv>:
  4b8f90:	e59f303c 	ldr	r3, [pc, #60]	; 4b8fd4 <_ZN6Player12grenadeAbortEv+0x44>
  4b8f94:	e3a02000 	mov	r2, #0	; 0x0
  4b8f98:	e92d4010 	push	{r4, lr}
  4b8f9c:	e79f3003 	ldr	r3, [pc, r3]
  4b8fa0:	e3a04001 	mov	r4, #1	; 0x1
  4b8fa4:	e5c34000 	strb	r4, [r3]
  4b8fa8:	e59f3028 	ldr	r3, [pc, #40]	; 4b8fd8 <_ZN6Player12grenadeAbortEv+0x48>
  4b8fac:	e79f3003 	ldr	r3, [pc, r3]
  4b8fb0:	e5c32000 	strb	r2, [r3]
  4b8fb4:	e59f3020 	ldr	r3, [pc, #32]	; 4b8fdc <_ZN6Player12grenadeAbortEv+0x4c>
  4b8fb8:	e79f3003 	ldr	r3, [pc, r3]
  4b8fbc:	e5c34000 	strb	r4, [r3]
  4b8fc0:	ebffff98 	bl	4b8e28 <_ZN6Player15grenadeReleasedEv>
  4b8fc4:	ebfb46cb 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8fc8:	e1a01004 	mov	r1, r4
  4b8fcc:	e8bd4010 	pop	{r4, lr}
  4b8fd0:	eafdad56 	b	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b8fd4:	009ceedc 	.word	0x009ceedc
  4b8fd8:	009cfc60 	.word	0x009cfc60
  4b8fdc:	009ce830 	.word	0x009ce830
