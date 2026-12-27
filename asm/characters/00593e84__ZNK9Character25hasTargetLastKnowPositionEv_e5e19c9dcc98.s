/* _ZNK9Character25hasTargetLastKnowPositionEv
 * Character::hasTargetLastKnowPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30421
 * Address: 0x00593e84  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30421
 * Status: analysis listing
 */

00593e84 <_ZNK9Character25hasTargetLastKnowPositionEv>:
  593e84:	e5d03688 	ldrb	r3, [r0, #1672]
  593e88:	e3530000 	cmp	r3, #0	; 0x0
  593e8c:	0a000001 	beq	593e98 <_ZNK9Character25hasTargetLastKnowPositionEv+0x14>
  593e90:	e1a00003 	mov	r0, r3
  593e94:	e12fff1e 	bx	lr
  593e98:	e5901050 	ldr	r1, [r0, #80]
  593e9c:	e59f2040 	ldr	r2, [pc, #64]	; 593ee4 <_ZNK9Character25hasTargetLastKnowPositionEv+0x60>
  593ea0:	e79f2002 	ldr	r2, [pc, r2]
  593ea4:	e1a00301 	lsl	r0, r1, #6
  593ea8:	e5922010 	ldr	r2, [r2, #16]
  593eac:	e0401181 	sub	r1, r0, r1, lsl #3
  593eb0:	e0822001 	add	r2, r2, r1
  593eb4:	e5921028 	ldr	r1, [r2, #40]
  593eb8:	e5922024 	ldr	r2, [r2, #36]
  593ebc:	e1520001 	cmp	r2, r1
  593ec0:	0afffff2 	beq	593e90 <_ZNK9Character25hasTargetLastKnowPositionEv+0xc>
  593ec4:	e5922000 	ldr	r2, [r2]
  593ec8:	e3520000 	cmp	r2, #0	; 0x0
  593ecc:	baffffef 	blt	593e90 <_ZNK9Character25hasTargetLastKnowPositionEv+0xc>
  593ed0:	e59f3010 	ldr	r3, [pc, #16]	; 593ee8 <_ZNK9Character25hasTargetLastKnowPositionEv+0x64>
  593ed4:	e79f3003 	ldr	r3, [pc, r3]
  593ed8:	e5d33000 	ldrb	r3, [r3]
  593edc:	e1a00003 	mov	r0, r3
  593ee0:	e12fff1e 	bx	lr
  593ee4:	008f4c04 	.word	0x008f4c04
  593ee8:	008f3308 	.word	0x008f3308
