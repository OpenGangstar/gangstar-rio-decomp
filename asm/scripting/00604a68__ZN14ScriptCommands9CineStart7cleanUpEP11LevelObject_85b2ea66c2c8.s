/* _ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject
 * ScriptCommands::CineStart::cleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27699
 * Address: 0x00604a68  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27699
 * Status: analysis listing
 */

00604a68 <_ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject>:
  604a68:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  604a6c:	e590304c 	ldr	r3, [r0, #76]
  604a70:	e3a06002 	mov	r6, #2	; 0x2
  604a74:	e3a07000 	mov	r7, #0	; 0x0
  604a78:	e1a04000 	mov	r4, r0
  604a7c:	e1c381d8 	ldrd	r8, [r3, #24]
  604a80:	e0082006 	and	r2, r8, r6
  604a84:	e0093007 	and	r3, r9, r7
  604a88:	e1921003 	orrs	r1, r2, r3
  604a8c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  604a90:	e59f2088 	ldr	r2, [pc, #136]	; 604b20 <_ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject+0xb8>
  604a94:	e5903850 	ldr	r3, [r0, #2128]
  604a98:	e79f2002 	ldr	r2, [pc, r2]
  604a9c:	e5922000 	ldr	r2, [r2]
  604aa0:	e1520003 	cmp	r2, r3
  604aa4:	0a000011 	beq	604af0 <_ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject+0x88>
  604aa8:	e3a05000 	mov	r5, #0	; 0x0
  604aac:	e1a00004 	mov	r0, r4
  604ab0:	e1a01005 	mov	r1, r5
  604ab4:	ebfdc3e5 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  604ab8:	e1a00004 	mov	r0, r4
  604abc:	e1a02005 	mov	r2, r5
  604ac0:	e5943000 	ldr	r3, [r4]
  604ac4:	e5845960 	str	r5, [r4, #2400]
  604ac8:	e3a01092 	mov	r1, #146	; 0x92
  604acc:	e1a0e00f 	mov	lr, pc
  604ad0:	e593f028 	ldr	pc, [r3, #40]
  604ad4:	e1a00004 	mov	r0, r4
  604ad8:	e1a02005 	mov	r2, r5
  604adc:	e5943000 	ldr	r3, [r4]
  604ae0:	e3a01091 	mov	r1, #145	; 0x91
  604ae4:	e1a0e00f 	mov	lr, pc
  604ae8:	e593f028 	ldr	pc, [r3, #40]
  604aec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  604af0:	ebf71bc9 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  604af4:	e3500000 	cmp	r0, #0	; 0x0
  604af8:	1affffea 	bne	604aa8 <_ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject+0x40>
  604afc:	e5942008 	ldr	r2, [r4, #8]
  604b00:	e1a00004 	mov	r0, r4
  604b04:	e5943000 	ldr	r3, [r4]
  604b08:	e3a01001 	mov	r1, #1	; 0x1
  604b0c:	e3c22080 	bic	r2, r2, #128	; 0x80
  604b10:	e5842008 	str	r2, [r4, #8]
  604b14:	e1a0e00f 	mov	lr, pc
  604b18:	e593f0dc 	ldr	pc, [r3, #220]
  604b1c:	eaffffe1 	b	604aa8 <_ZN14ScriptCommands9CineStart7cleanUpEP11LevelObject+0x40>
  604b20:	00884154 	.word	0x00884154
