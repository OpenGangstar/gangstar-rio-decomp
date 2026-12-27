/* _ZN4Moto19UseTweakerOverridesEv
 * Moto::UseTweakerOverrides()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35251
 * Address: 0x004f169c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 35251
 * Status: analysis listing
 */

004f169c <_ZN4Moto19UseTweakerOverridesEv>:
  4f169c:	e59f3034 	ldr	r3, [pc, #52]	; 4f16d8 <_ZN4Moto19UseTweakerOverridesEv+0x3c>
  4f16a0:	e79f3003 	ldr	r3, [pc, r3]
  4f16a4:	e5d33000 	ldrb	r3, [r3]
  4f16a8:	e3530000 	cmp	r3, #0	; 0x0
  4f16ac:	0a000007 	beq	4f16d0 <_ZN4Moto19UseTweakerOverridesEv+0x34>
  4f16b0:	e59037d0 	ldr	r3, [r0, #2000]
  4f16b4:	e3530000 	cmp	r3, #0	; 0x0
  4f16b8:	da000004 	ble	4f16d0 <_ZN4Moto19UseTweakerOverridesEv+0x34>
  4f16bc:	e59037dc 	ldr	r3, [r0, #2012]
  4f16c0:	e5930000 	ldr	r0, [r3]
  4f16c4:	e3500000 	cmp	r0, #0	; 0x0
  4f16c8:	0a000000 	beq	4f16d0 <_ZN4Moto19UseTweakerOverridesEv+0x34>
  4f16cc:	ea01e58c 	b	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f16d0:	e3a00000 	mov	r0, #0	; 0x0
  4f16d4:	e12fff1e 	bx	lr
  4f16d8:	00994eb4 	.word	0x00994eb4
