/* _ZN14ScriptCommands13CineExplosion5setupEv
 * ScriptCommands::CineExplosion::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18358
 * Address: 0x00605a90  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18358
 * Status: analysis listing
 */

00605a90 <_ZN14ScriptCommands13CineExplosion5setupEv>:
  605a90:	e59f30a8 	ldr	r3, [pc, #168]	; 605b40 <_ZN14ScriptCommands13CineExplosion5setupEv+0xb0>
  605a94:	e92d4010 	push	{r4, lr}
  605a98:	e79f3003 	ldr	r3, [pc, r3]
  605a9c:	e24dd040 	sub	sp, sp, #64	; 0x40
  605aa0:	e1a04000 	mov	r4, r0
  605aa4:	e5d33000 	ldrb	r3, [r3]
  605aa8:	e3530000 	cmp	r3, #0	; 0x0
  605aac:	1a00001e 	bne	605b2c <_ZN14ScriptCommands13CineExplosion5setupEv+0x9c>
  605ab0:	e2841010 	add	r1, r4, #16	; 0x10
  605ab4:	e5940004 	ldr	r0, [r4, #4]
  605ab8:	ebf9f3ef 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  605abc:	e28d4034 	add	r4, sp, #52	; 0x34
  605ac0:	e1a03000 	mov	r3, r0
  605ac4:	e1a01000 	mov	r1, r0
  605ac8:	e1a00004 	mov	r0, r4
  605acc:	e5933000 	ldr	r3, [r3]
  605ad0:	e1a0e00f 	mov	lr, pc
  605ad4:	e593f06c 	ldr	pc, [r3, #108]
  605ad8:	eef77a00 	fconsts	s15, #112
  605adc:	e1a01004 	mov	r1, r4
  605ae0:	e28d2028 	add	r2, sp, #40	; 0x28
  605ae4:	e3a03001 	mov	r3, #1	; 0x1
  605ae8:	e3a00002 	mov	r0, #2	; 0x2
  605aec:	e1a0400d 	mov	r4, sp
  605af0:	edcd7a0c 	fsts	s15, [sp, #48]
  605af4:	edcd7a0a 	fsts	s15, [sp, #40]
  605af8:	edcd7a0b 	fsts	s15, [sp, #44]
  605afc:	ebf8f4d4 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  605b00:	ebf62c8a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  605b04:	e59f2038 	ldr	r2, [pc, #56]	; 605b44 <_ZN14ScriptCommands13CineExplosion5setupEv+0xb4>
  605b08:	e3a03000 	mov	r3, #0	; 0x0
  605b0c:	e08f2002 	add	r2, pc, r2
  605b10:	e1a01000 	mov	r1, r0
  605b14:	e1a0000d 	mov	r0, sp
  605b18:	eb0048c2 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  605b1c:	e1a0000d 	mov	r0, sp
  605b20:	eb0c4b34 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  605b24:	e28dd040 	add	sp, sp, #64	; 0x40
  605b28:	e8bd8010 	pop	{r4, pc}
  605b2c:	e1a01000 	mov	r1, r0
  605b30:	e59f0010 	ldr	r0, [pc, #16]	; 605b48 <_ZN14ScriptCommands13CineExplosion5setupEv+0xb8>
  605b34:	e08f0000 	add	r0, pc, r0
  605b38:	eb0bfcf2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605b3c:	eaffffdb 	b	605ab0 <_ZN14ScriptCommands13CineExplosion5setupEv+0x20>
  605b40:	00883ef0 	.word	0x00883ef0
  605b44:	0074e5f8 	.word	0x0074e5f8
  605b48:	0074e5a8 	.word	0x0074e5a8
