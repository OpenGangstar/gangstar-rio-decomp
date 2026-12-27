/* _ZN14ScriptCommands18StoryWaitCondition6updateEi
 * ScriptCommands::StoryWaitCondition::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33990
 * Address: 0x00610c90  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33990
 * Status: analysis listing
 */

00610c90 <_ZN14ScriptCommands18StoryWaitCondition6updateEi>:
  610c90:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  610c94:	e1a05000 	mov	r5, r0
  610c98:	e24dd008 	sub	sp, sp, #8	; 0x8
  610c9c:	e2854040 	add	r4, r5, #64	; 0x40
  610ca0:	ebf5ffde 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610ca4:	e5951010 	ldr	r1, [r5, #16]
  610ca8:	e28d2004 	add	r2, sp, #4	; 0x4
  610cac:	e3a05000 	mov	r5, #0	; 0x0
  610cb0:	ebfd1eb3 	bl	558784 <_ZNK13ScriptManager25getInterruptConditionListEiRi>
  610cb4:	e1a08000 	mov	r8, r0
  610cb8:	e4943004 	ldr	r3, [r4], #4
  610cbc:	e3530000 	cmp	r3, #0	; 0x0
  610cc0:	0a000017 	beq	610d24 <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x94>
  610cc4:	e59d2004 	ldr	r2, [sp, #4]
  610cc8:	e3520000 	cmp	r2, #0	; 0x0
  610ccc:	c1a07008 	movgt	r7, r8
  610cd0:	c3a06000 	movgt	r6, #0	; 0x0
  610cd4:	ca000004 	bgt	610cec <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x5c>
  610cd8:	ea00000e 	b	610d18 <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x88>
  610cdc:	e59d3004 	ldr	r3, [sp, #4]
  610ce0:	e1530006 	cmp	r3, r6
  610ce4:	da00000b 	ble	610d18 <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x88>
  610ce8:	e5143004 	ldr	r3, [r4, #-4]
  610cec:	e1a00003 	mov	r0, r3
  610cf0:	e4971004 	ldr	r1, [r7], #4
  610cf4:	e5933000 	ldr	r3, [r3]
  610cf8:	e2866001 	add	r6, r6, #1	; 0x1
  610cfc:	e1a0e00f 	mov	lr, pc
  610d00:	e593f024 	ldr	pc, [r3, #36]
  610d04:	e3500000 	cmp	r0, #0	; 0x0
  610d08:	0afffff3 	beq	610cdc <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x4c>
  610d0c:	e3a00001 	mov	r0, #1	; 0x1
  610d10:	e28dd008 	add	sp, sp, #8	; 0x8
  610d14:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  610d18:	e2855001 	add	r5, r5, #1	; 0x1
  610d1c:	e355000a 	cmp	r5, #10	; 0xa
  610d20:	1affffe4 	bne	610cb8 <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x28>
  610d24:	e3a00000 	mov	r0, #0	; 0x0
  610d28:	eafffff8 	b	610d10 <_ZN14ScriptCommands18StoryWaitCondition6updateEi+0x80>
