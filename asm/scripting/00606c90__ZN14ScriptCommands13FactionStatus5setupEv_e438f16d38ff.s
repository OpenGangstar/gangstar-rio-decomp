/* _ZN14ScriptCommands13FactionStatus5setupEv
 * ScriptCommands::FactionStatus::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14505
 * Address: 0x00606c90  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14505
 * Status: analysis listing
 */

00606c90 <_ZN14ScriptCommands13FactionStatus5setupEv>:
  606c90:	e59f305c 	ldr	r3, [pc, #92]	; 606cf4 <_ZN14ScriptCommands13FactionStatus5setupEv+0x64>
  606c94:	e92d4070 	push	{r4, r5, r6, lr}
  606c98:	e79f5003 	ldr	r5, [pc, r3]
  606c9c:	e1a04000 	mov	r4, r0
  606ca0:	e5953000 	ldr	r3, [r5]
  606ca4:	e3530000 	cmp	r3, #0	; 0x0
  606ca8:	0a000005 	beq	606cc4 <_ZN14ScriptCommands13FactionStatus5setupEv+0x34>
  606cac:	e59f2044 	ldr	r2, [pc, #68]	; 606cf8 <_ZN14ScriptCommands13FactionStatus5setupEv+0x68>
  606cb0:	e5d41010 	ldrb	r1, [r4, #16]
  606cb4:	e5943014 	ldr	r3, [r4, #20]
  606cb8:	e79f2002 	ldr	r2, [pc, r2]
  606cbc:	e7c21003 	strb	r1, [r2, r3]
  606cc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  606cc4:	e59f1030 	ldr	r1, [pc, #48]	; 606cfc <_ZN14ScriptCommands13FactionStatus5setupEv+0x6c>
  606cc8:	e3a00001 	mov	r0, #1	; 0x1
  606ccc:	e3a02036 	mov	r2, #54	; 0x36
  606cd0:	e1a03000 	mov	r3, r0
  606cd4:	e08f1001 	add	r1, pc, r1
  606cd8:	ebf61573 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606cdc:	e1a06000 	mov	r6, r0
  606ce0:	ebfa0c10 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  606ce4:	e1a00006 	mov	r0, r6
  606ce8:	e5856000 	str	r6, [r5]
  606cec:	ebfa0c10 	bl	489d34 <_ZN15FactionsManager4initEv>
  606cf0:	eaffffed 	b	606cac <_ZN14ScriptCommands13FactionStatus5setupEv+0x1c>
  606cf4:	008816f0 	.word	0x008816f0
  606cf8:	00881e3c 	.word	0x00881e3c
  606cfc:	00723234 	.word	0x00723234
