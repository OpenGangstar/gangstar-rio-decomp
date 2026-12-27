/* _ZN14ScriptCommands11ActorFollow6revertEv
 * ScriptCommands::ActorFollow::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11529
 * Address: 0x005fad8c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11529
 * Status: analysis listing
 */

005fad8c <_ZN14ScriptCommands11ActorFollow6revertEv>:
  5fad8c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5fad90:	e2801010 	add	r1, r0, #16	; 0x10
  5fad94:	e5900004 	ldr	r0, [r0, #4]
  5fad98:	e3a04002 	mov	r4, #2	; 0x2
  5fad9c:	ebfa1f36 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fada0:	e3a05000 	mov	r5, #0	; 0x0
  5fada4:	e590104c 	ldr	r1, [r0, #76]
  5fada8:	e1c161d8 	ldrd	r6, [r1, #24]
  5fadac:	e0062004 	and	r2, r6, r4
  5fadb0:	e0073005 	and	r3, r7, r5
  5fadb4:	e192c003 	orrs	ip, r2, r3
  5fadb8:	1a000007 	bne	5faddc <_ZN14ScriptCommands11ActorFollow6revertEv+0x50>
  5fadbc:	e5d13020 	ldrb	r3, [r1, #32]
  5fadc0:	e3530000 	cmp	r3, #0	; 0x0
  5fadc4:	0a000007 	beq	5fade8 <_ZN14ScriptCommands11ActorFollow6revertEv+0x5c>
  5fadc8:	e59037d0 	ldr	r3, [r0, #2000]
  5fadcc:	e3530000 	cmp	r3, #0	; 0x0
  5fadd0:	da000004 	ble	5fade8 <_ZN14ScriptCommands11ActorFollow6revertEv+0x5c>
  5fadd4:	e59037dc 	ldr	r3, [r0, #2012]
  5fadd8:	e5930000 	ldr	r0, [r3]
  5faddc:	e3a01000 	mov	r1, #0	; 0x0
  5fade0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5fade4:	eafe5b98 	b	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  5fade8:	e3a00000 	mov	r0, #0	; 0x0
  5fadec:	eafffffa 	b	5faddc <_ZN14ScriptCommands11ActorFollow6revertEv+0x50>
