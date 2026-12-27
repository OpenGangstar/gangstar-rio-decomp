/* _ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v
 * GSInGameMenu* StateMachine::getStateT<GSInGameMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25564
 * Address: 0x003f5ff0  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25564
 * Status: analysis listing
 */

003f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>:
  3f5ff0:	e92d4070 	push	{r4, r5, r6, lr}
  3f5ff4:	e5902010 	ldr	r2, [r0, #16]
  3f5ff8:	e5903014 	ldr	r3, [r0, #20]
  3f5ffc:	e59f406c 	ldr	r4, [pc, #108]	; 3f6070 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x80>
  3f6000:	e0622003 	rsb	r2, r2, r3
  3f6004:	e1b02122 	lsrs	r2, r2, #2
  3f6008:	e08f4004 	add	r4, pc, r4
  3f600c:	0a000013 	beq	3f6060 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x70>
  3f6010:	e5135004 	ldr	r5, [r3, #-4]
  3f6014:	e3550000 	cmp	r5, #0	; 0x0
  3f6018:	0a000010 	beq	3f6060 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x70>
  3f601c:	e5953000 	ldr	r3, [r5]
  3f6020:	e1a00005 	mov	r0, r5
  3f6024:	e1a0e00f 	mov	lr, pc
  3f6028:	e593f008 	ldr	pc, [r3, #8]
  3f602c:	e3500000 	cmp	r0, #0	; 0x0
  3f6030:	0a00000a 	beq	3f6060 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x70>
  3f6034:	e59f2038 	ldr	r2, [pc, #56]	; 3f6074 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x84>
  3f6038:	e7943002 	ldr	r3, [r4, r2]
  3f603c:	e1500003 	cmp	r0, r3
  3f6040:	1a000003 	bne	3f6054 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x64>
  3f6044:	ea000007 	b	3f6068 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x78>
  3f6048:	e7943002 	ldr	r3, [r4, r2]
  3f604c:	e1500003 	cmp	r0, r3
  3f6050:	0a000004 	beq	3f6068 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x78>
  3f6054:	e5900004 	ldr	r0, [r0, #4]
  3f6058:	e3500000 	cmp	r0, #0	; 0x0
  3f605c:	1afffff9 	bne	3f6048 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v+0x58>
  3f6060:	e3a00000 	mov	r0, #0	; 0x0
  3f6064:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f6068:	e1a00005 	mov	r0, r5
  3f606c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f6070:	00a8f49c 	.word	0x00a8f49c
  3f6074:	00003974 	.word	0x00003974
