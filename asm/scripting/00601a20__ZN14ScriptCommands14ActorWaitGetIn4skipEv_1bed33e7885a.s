/* _ZN14ScriptCommands14ActorWaitGetIn4skipEv
 * ScriptCommands::ActorWaitGetIn::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11008
 * Address: 0x00601a20  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11008
 * Status: analysis listing
 */

00601a20 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv>:
  601a20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  601a24:	e5903004 	ldr	r3, [r0, #4]
  601a28:	e2801014 	add	r1, r0, #20	; 0x14
  601a2c:	e1a00003 	mov	r0, r3
  601a30:	e5934018 	ldr	r4, [r3, #24]
  601a34:	ebfa0410 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601a38:	e1a05000 	mov	r5, r0
  601a3c:	eb008bd1 	bl	624988 <_ZN7Vehicle13closeAllDoorsEv>
  601a40:	e5943884 	ldr	r3, [r4, #2180]
  601a44:	e3530000 	cmp	r3, #0	; 0x0
  601a48:	0a000007 	beq	601a6c <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0x4c>
  601a4c:	e30038b8 	movw	r3, #2232	; 0x8b8
  601a50:	e3a00c01 	mov	r0, #256	; 0x100
  601a54:	e3a01000 	mov	r1, #0	; 0x0
  601a58:	e18460d3 	ldrd	r6, [r4, r3]
  601a5c:	e0062000 	and	r2, r6, r0
  601a60:	e0073001 	and	r3, r7, r1
  601a64:	e3520c01 	cmp	r2, #256	; 0x100
  601a68:	0a000012 	beq	601ab8 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0x98>
  601a6c:	e1a00004 	mov	r0, r4
  601a70:	e3a01001 	mov	r1, #1	; 0x1
  601a74:	ebfdc76d 	bl	573830 <_ZN9Character15reparentToWorldEb>
  601a78:	e5942704 	ldr	r2, [r4, #1796]
  601a7c:	e3520000 	cmp	r2, #0	; 0x0
  601a80:	ba000002 	blt	601a90 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0x70>
  601a84:	e59537d4 	ldr	r3, [r5, #2004]
  601a88:	e1520003 	cmp	r2, r3
  601a8c:	ba00000c 	blt	601ac4 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0xa4>
  601a90:	e3e03000 	mvn	r3, #0	; 0x0
  601a94:	e5843708 	str	r3, [r4, #1800]
  601a98:	e2722001 	rsbs	r2, r2, #1	; 0x1
  601a9c:	33a02000 	movcc	r2, #0	; 0x0
  601aa0:	e1a00004 	mov	r0, r4
  601aa4:	e1a01005 	mov	r1, r5
  601aa8:	e5943000 	ldr	r3, [r4]
  601aac:	e1a0e00f 	mov	lr, pc
  601ab0:	e593f1dc 	ldr	pc, [r3, #476]
  601ab4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  601ab8:	e3530000 	cmp	r3, #0	; 0x0
  601abc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  601ac0:	eaffffe9 	b	601a6c <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0x4c>
  601ac4:	e59537e8 	ldr	r3, [r5, #2024]
  601ac8:	e3a0102c 	mov	r1, #44	; 0x2c
  601acc:	e0233291 	mla	r3, r1, r2, r3
  601ad0:	e5933014 	ldr	r3, [r3, #20]
  601ad4:	eaffffee 	b	601a94 <_ZN14ScriptCommands14ActorWaitGetIn4skipEv+0x74>
