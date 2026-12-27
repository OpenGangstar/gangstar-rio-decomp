/* _ZN14ScriptCommands13ObjectCatchUp6revertEv
 * ScriptCommands::ObjectCatchUp::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2339
 * Address: 0x006079ec  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2339
 * Status: analysis listing
 */

006079ec <_ZN14ScriptCommands13ObjectCatchUp6revertEv>:
  6079ec:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  6079f0:	e280101c 	add	r1, r0, #28	; 0x1c
  6079f4:	e24dd008 	sub	sp, sp, #8	; 0x8
  6079f8:	e1a04000 	mov	r4, r0
  6079fc:	e5900004 	ldr	r0, [r0, #4]
  607a00:	ebf9ec1d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607a04:	e590304c 	ldr	r3, [r0, #76]
  607a08:	e5d33020 	ldrb	r3, [r3, #32]
  607a0c:	e3530000 	cmp	r3, #0	; 0x0
  607a10:	0a000004 	beq	607a28 <_ZN14ScriptCommands13ObjectCatchUp6revertEv+0x3c>
  607a14:	e59037d0 	ldr	r3, [r0, #2000]
  607a18:	e3530000 	cmp	r3, #0	; 0x0
  607a1c:	da000011 	ble	607a68 <_ZN14ScriptCommands13ObjectCatchUp6revertEv+0x7c>
  607a20:	e59037dc 	ldr	r3, [r0, #2012]
  607a24:	e5930000 	ldr	r0, [r3]
  607a28:	e3500000 	cmp	r0, #0	; 0x0
  607a2c:	0a00000d 	beq	607a68 <_ZN14ScriptCommands13ObjectCatchUp6revertEv+0x7c>
  607a30:	e590304c 	ldr	r3, [r0, #76]
  607a34:	e3a06002 	mov	r6, #2	; 0x2
  607a38:	e3a07000 	mov	r7, #0	; 0x0
  607a3c:	e1c381d8 	ldrd	r8, [r3, #24]
  607a40:	e0082006 	and	r2, r8, r6
  607a44:	e0093007 	and	r3, r9, r7
  607a48:	e1921003 	orrs	r1, r2, r3
  607a4c:	0a000005 	beq	607a68 <_ZN14ScriptCommands13ObjectCatchUp6revertEv+0x7c>
  607a50:	e594c010 	ldr	ip, [r4, #16]
  607a54:	e3a01000 	mov	r1, #0	; 0x0
  607a58:	e5942018 	ldr	r2, [r4, #24]
  607a5c:	e5943014 	ldr	r3, [r4, #20]
  607a60:	e58dc000 	str	ip, [sp]
  607a64:	ebfe2e35 	bl	593340 <_ZN9Character11initCatchUpEP11LevelObjectiii>
  607a68:	e28dd008 	add	sp, sp, #8	; 0x8
  607a6c:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
