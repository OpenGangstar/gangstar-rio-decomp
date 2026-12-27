/* _ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE
 * AnimationManager::canBeInterrupted(int, int, Data::AnimationSet&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9808
 * Address: 0x005e6ed8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9808
 * Status: analysis listing
 */

005e6ed8 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE>:
  5e6ed8:	e3500040 	cmp	r0, #64	; 0x40
  5e6edc:	0a000007 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6ee0:	ca000008 	bgt	5e6f08 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x30>
  5e6ee4:	e350001f 	cmp	r0, #31	; 0x1f
  5e6ee8:	0a000004 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6eec:	da000017 	ble	5e6f50 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x78>
  5e6ef0:	e3500022 	cmp	r0, #34	; 0x22
  5e6ef4:	0a000001 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6ef8:	e3500025 	cmp	r0, #37	; 0x25
  5e6efc:	1a000007 	bne	5e6f20 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x48>
  5e6f00:	e3a00000 	mov	r0, #0	; 0x0
  5e6f04:	e12fff1e 	bx	lr
  5e6f08:	e35000b4 	cmp	r0, #180	; 0xb4
  5e6f0c:	da000005 	ble	5e6f28 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x50>
  5e6f10:	e35000b8 	cmp	r0, #184	; 0xb8
  5e6f14:	0afffff9 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6f18:	e35000bb 	cmp	r0, #187	; 0xbb
  5e6f1c:	0afffff7 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6f20:	e3a00001 	mov	r0, #1	; 0x1
  5e6f24:	e12fff1e 	bx	lr
  5e6f28:	e35000b3 	cmp	r0, #179	; 0xb3
  5e6f2c:	aafffff3 	bge	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6f30:	e3500042 	cmp	r0, #66	; 0x42
  5e6f34:	0afffff1 	beq	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
  5e6f38:	e3500047 	cmp	r0, #71	; 0x47
  5e6f3c:	1afffff7 	bne	5e6f20 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x48>
  5e6f40:	e5920374 	ldr	r0, [r2, #884]
  5e6f44:	e0500001 	subs	r0, r0, r1
  5e6f48:	13a00001 	movne	r0, #1	; 0x1
  5e6f4c:	e12fff1e 	bx	lr
  5e6f50:	e2400019 	sub	r0, r0, #25	; 0x19
  5e6f54:	e3500001 	cmp	r0, #1	; 0x1
  5e6f58:	8afffff0 	bhi	5e6f20 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x48>
  5e6f5c:	eaffffe7 	b	5e6f00 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE+0x28>
