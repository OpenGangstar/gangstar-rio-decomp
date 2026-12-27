/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv
 * ScriptCommands::ActorWaitCurrentAnimAndSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24928
 * Address: 0x005ffde0  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24928
 * Status: analysis listing
 */

005ffde0 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv>:
  5ffde0:	e92d4070 	push	{r4, r5, r6, lr}
  5ffde4:	e5d02014 	ldrb	r2, [r0, #20]
  5ffde8:	e5903004 	ldr	r3, [r0, #4]
  5ffdec:	e1a05000 	mov	r5, r0
  5ffdf0:	e3520000 	cmp	r2, #0	; 0x0
  5ffdf4:	e5934018 	ldr	r4, [r3, #24]
  5ffdf8:	0a000010 	beq	5ffe40 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x60>
  5ffdfc:	e5d434a6 	ldrb	r3, [r4, #1190]
  5ffe00:	e3530000 	cmp	r3, #0	; 0x0
  5ffe04:	08bd8070 	popeq	{r4, r5, r6, pc}
  5ffe08:	e59f308c 	ldr	r3, [pc, #140]	; 5ffe9c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0xbc>
  5ffe0c:	e79f3003 	ldr	r3, [pc, r3]
  5ffe10:	e5d33000 	ldrb	r3, [r3]
  5ffe14:	e3530000 	cmp	r3, #0	; 0x0
  5ffe18:	1a000017 	bne	5ffe7c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x9c>
  5ffe1c:	e1a00004 	mov	r0, r4
  5ffe20:	e595201c 	ldr	r2, [r5, #28]
  5ffe24:	e5943000 	ldr	r3, [r4]
  5ffe28:	e5951010 	ldr	r1, [r5, #16]
  5ffe2c:	e1a0e00f 	mov	lr, pc
  5ffe30:	e593f028 	ldr	pc, [r3, #40]
  5ffe34:	e1a00004 	mov	r0, r4
  5ffe38:	e8bd4070 	pop	{r4, r5, r6, lr}
  5ffe3c:	eafdec8e 	b	57b07c <_ZN9Character18updateSubAnimationEv>
  5ffe40:	e5d4347e 	ldrb	r3, [r4, #1150]
  5ffe44:	e3530000 	cmp	r3, #0	; 0x0
  5ffe48:	08bd8070 	popeq	{r4, r5, r6, pc}
  5ffe4c:	e59f304c 	ldr	r3, [pc, #76]	; 5ffea0 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0xc0>
  5ffe50:	e79f3003 	ldr	r3, [pc, r3]
  5ffe54:	e5d33000 	ldrb	r3, [r3]
  5ffe58:	e3530000 	cmp	r3, #0	; 0x0
  5ffe5c:	1a00000a 	bne	5ffe8c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0xac>
  5ffe60:	e1a00004 	mov	r0, r4
  5ffe64:	e595201c 	ldr	r2, [r5, #28]
  5ffe68:	e5943000 	ldr	r3, [r4]
  5ffe6c:	e5951010 	ldr	r1, [r5, #16]
  5ffe70:	e1a0e00f 	mov	lr, pc
  5ffe74:	e593f028 	ldr	pc, [r3, #40]
  5ffe78:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffe7c:	e59f0020 	ldr	r0, [pc, #32]	; 5ffea4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0xc4>
  5ffe80:	e08f0000 	add	r0, pc, r0
  5ffe84:	eb0c141f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5ffe88:	eaffffe3 	b	5ffe1c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x3c>
  5ffe8c:	e59f0014 	ldr	r0, [pc, #20]	; 5ffea8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0xc8>
  5ffe90:	e08f0000 	add	r0, pc, r0
  5ffe94:	eb0c141b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5ffe98:	eafffff0 	b	5ffe60 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet5setupEv+0x80>
  5ffe9c:	00889b7c 	.word	0x00889b7c
  5ffea0:	00889b38 	.word	0x00889b38
  5ffea4:	00753b50 	.word	0x00753b50
  5ffea8:	00753b40 	.word	0x00753b40
