/* _ZN14ScriptCommands13ObjectDisable5setupEv
 * ScriptCommands::ObjectDisable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35320
 * Address: 0x00607b60  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35320
 * Status: analysis listing
 */

00607b60 <_ZN14ScriptCommands13ObjectDisable5setupEv>:
  607b60:	e92d4010 	push	{r4, lr}
  607b64:	e2801010 	add	r1, r0, #16	; 0x10
  607b68:	e1a04000 	mov	r4, r0
  607b6c:	e5900004 	ldr	r0, [r0, #4]
  607b70:	ebf9ebc1 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607b74:	e2501000 	subs	r1, r0, #0	; 0x0
  607b78:	08bd8010 	popeq	{r4, pc}
  607b7c:	e591304c 	ldr	r3, [r1, #76]
  607b80:	e5933010 	ldr	r3, [r3, #16]
  607b84:	e353000f 	cmp	r3, #15	; 0xf
  607b88:	03a03000 	moveq	r3, #0	; 0x0
  607b8c:	05c130e4 	strbeq	r3, [r1, #228]
  607b90:	08bd8010 	popeq	{r4, pc}
  607b94:	e5913050 	ldr	r3, [r1, #80]
  607b98:	e3a02000 	mov	r2, #0	; 0x0
  607b9c:	e5843014 	str	r3, [r4, #20]
  607ba0:	e59f3008 	ldr	r3, [pc, #8]	; 607bb0 <_ZN14ScriptCommands13ObjectDisable5setupEv+0x50>
  607ba4:	e79f0003 	ldr	r0, [pc, r3]
  607ba8:	e8bd4010 	pop	{r4, lr}
  607bac:	eaff5d20 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  607bb0:	00880f00 	.word	0x00880f00
