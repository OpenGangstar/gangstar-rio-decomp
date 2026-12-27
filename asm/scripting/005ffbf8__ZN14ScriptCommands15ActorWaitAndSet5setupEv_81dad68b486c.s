/* _ZN14ScriptCommands15ActorWaitAndSet5setupEv
 * ScriptCommands::ActorWaitAndSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1929
 * Address: 0x005ffbf8  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1929
 * Status: analysis listing
 */

005ffbf8 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv>:
  5ffbf8:	e92d4070 	push	{r4, r5, r6, lr}
  5ffbfc:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  5ffc00:	e5901020 	ldr	r1, [r0, #32]
  5ffc04:	e34f3fff 	movt	r3, #65535	; 0xffff
  5ffc08:	e59f50b4 	ldr	r5, [pc, #180]	; 5ffcc4 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xcc>
  5ffc0c:	e1a04000 	mov	r4, r0
  5ffc10:	e1510003 	cmp	r1, r3
  5ffc14:	e59f30ac 	ldr	r3, [pc, #172]	; 5ffcc8 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xd0>
  5ffc18:	e08f5005 	add	r5, pc, r5
  5ffc1c:	e59f60a8 	ldr	r6, [pc, #168]	; 5ffccc <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xd4>
  5ffc20:	0590101c 	ldreq	r1, [r0, #28]
  5ffc24:	e7953003 	ldr	r3, [r5, r3]
  5ffc28:	05801020 	streq	r1, [r0, #32]
  5ffc2c:	edd37a00 	flds	s15, [r3]
  5ffc30:	eefc7ae7 	ftouizs	s15, s15
  5ffc34:	e7953006 	ldr	r3, [r5, r6]
  5ffc38:	ee172a90 	fmrs	r2, s15
  5ffc3c:	e0621001 	rsb	r1, r2, r1
  5ffc40:	e5801020 	str	r1, [r0, #32]
  5ffc44:	e5d33000 	ldrb	r3, [r3]
  5ffc48:	e3530000 	cmp	r3, #0	; 0x0
  5ffc4c:	1a000011 	bne	5ffc98 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xa0>
  5ffc50:	e3510000 	cmp	r1, #0	; 0x0
  5ffc54:	c8bd8070 	popgt	{r4, r5, r6, pc}
  5ffc58:	e7953006 	ldr	r3, [r5, r6]
  5ffc5c:	e5d33000 	ldrb	r3, [r3]
  5ffc60:	e3530000 	cmp	r3, #0	; 0x0
  5ffc64:	1a000012 	bne	5ffcb4 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xbc>
  5ffc68:	e5943004 	ldr	r3, [r4, #4]
  5ffc6c:	e5941010 	ldr	r1, [r4, #16]
  5ffc70:	e5942018 	ldr	r2, [r4, #24]
  5ffc74:	e5933018 	ldr	r3, [r3, #24]
  5ffc78:	e1a00003 	mov	r0, r3
  5ffc7c:	e5933000 	ldr	r3, [r3]
  5ffc80:	e1a0e00f 	mov	lr, pc
  5ffc84:	e593f028 	ldr	pc, [r3, #40]
  5ffc88:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  5ffc8c:	e34f3fff 	movt	r3, #65535	; 0xffff
  5ffc90:	e5843020 	str	r3, [r4, #32]
  5ffc94:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffc98:	e59f0030 	ldr	r0, [pc, #48]	; 5ffcd0 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xd8>
  5ffc9c:	e08f0000 	add	r0, pc, r0
  5ffca0:	eb0c1498 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5ffca4:	e5941020 	ldr	r1, [r4, #32]
  5ffca8:	e3510000 	cmp	r1, #0	; 0x0
  5ffcac:	c8bd8070 	popgt	{r4, r5, r6, pc}
  5ffcb0:	eaffffe8 	b	5ffc58 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0x60>
  5ffcb4:	e59f0018 	ldr	r0, [pc, #24]	; 5ffcd4 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0xdc>
  5ffcb8:	e08f0000 	add	r0, pc, r0
  5ffcbc:	eb0c1491 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5ffcc0:	eaffffe8 	b	5ffc68 <_ZN14ScriptCommands15ActorWaitAndSet5setupEv+0x70>
  5ffcc4:	0088588c 	.word	0x0088588c
  5ffcc8:	00004500 	.word	0x00004500
  5ffccc:	000044e4 	.word	0x000044e4
  5ffcd0:	00753cfc 	.word	0x00753cfc
  5ffcd4:	00753cf0 	.word	0x00753cf0
