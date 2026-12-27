/* _ZNK3Car11GetTireGripEv
 * Car::GetTireGrip() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24081
 * Address: 0x004ddeb4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 24081
 * Status: analysis listing
 */

004ddeb4 <_ZNK3Car11GetTireGripEv>:
  4ddeb4:	e59f3054 	ldr	r3, [pc, #84]	; 4ddf10 <_ZNK3Car11GetTireGripEv+0x5c>
  4ddeb8:	e92d4010 	push	{r4, lr}
  4ddebc:	e79f3003 	ldr	r3, [pc, r3]
  4ddec0:	e1a04000 	mov	r4, r0
  4ddec4:	e5d33000 	ldrb	r3, [r3]
  4ddec8:	e3530000 	cmp	r3, #0	; 0x0
  4ddecc:	0a00000d 	beq	4ddf08 <_ZNK3Car11GetTireGripEv+0x54>
  4dded0:	e59037d0 	ldr	r3, [r0, #2000]
  4dded4:	e3530000 	cmp	r3, #0	; 0x0
  4dded8:	da00000a 	ble	4ddf08 <_ZNK3Car11GetTireGripEv+0x54>
  4ddedc:	e59037dc 	ldr	r3, [r0, #2012]
  4ddee0:	e5930000 	ldr	r0, [r3]
  4ddee4:	e3500000 	cmp	r0, #0	; 0x0
  4ddee8:	0a000006 	beq	4ddf08 <_ZNK3Car11GetTireGripEv+0x54>
  4ddeec:	eb023384 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4ddef0:	e3500000 	cmp	r0, #0	; 0x0
  4ddef4:	0a000003 	beq	4ddf08 <_ZNK3Car11GetTireGripEv+0x54>
  4ddef8:	e59f3014 	ldr	r3, [pc, #20]	; 4ddf14 <_ZNK3Car11GetTireGripEv+0x60>
  4ddefc:	e79f3003 	ldr	r3, [pc, r3]
  4ddf00:	e5930000 	ldr	r0, [r3]
  4ddf04:	e8bd8010 	pop	{r4, pc}
  4ddf08:	e59402f4 	ldr	r0, [r4, #756]
  4ddf0c:	e8bd8010 	pop	{r4, pc}
  4ddf10:	009a7c94 	.word	0x009a7c94
  4ddf14:	009abe20 	.word	0x009abe20
