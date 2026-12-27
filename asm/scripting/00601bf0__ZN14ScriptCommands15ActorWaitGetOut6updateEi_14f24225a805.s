/* _ZN14ScriptCommands15ActorWaitGetOut6updateEi
 * ScriptCommands::ActorWaitGetOut::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18758
 * Address: 0x00601bf0  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18758
 * Status: analysis listing
 */

00601bf0 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi>:
  601bf0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  601bf4:	e5903004 	ldr	r3, [r0, #4]
  601bf8:	e5d02014 	ldrb	r2, [r0, #20]
  601bfc:	e5933018 	ldr	r3, [r3, #24]
  601c00:	e3520000 	cmp	r2, #0	; 0x0
  601c04:	13a03000 	movne	r3, #0	; 0x0
  601c08:	15c03014 	strbne	r3, [r0, #20]
  601c0c:	11a00003 	movne	r0, r3
  601c10:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  601c14:	e5932884 	ldr	r2, [r3, #2180]
  601c18:	e3520000 	cmp	r2, #0	; 0x0
  601c1c:	0a000034 	beq	601cf4 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x104>
  601c20:	e30028b8 	movw	r2, #2232	; 0x8b8
  601c24:	e3a06c01 	mov	r6, #256	; 0x100
  601c28:	e3a07000 	mov	r7, #0	; 0x0
  601c2c:	e18300d2 	ldrd	r0, [r3, r2]
  601c30:	e0004006 	and	r4, r0, r6
  601c34:	e0015007 	and	r5, r1, r7
  601c38:	e3540c01 	cmp	r4, #256	; 0x100
  601c3c:	0a00001f 	beq	601cc0 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xd0>
  601c40:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  601c44:	e3a07000 	mov	r7, #0	; 0x0
  601c48:	e0004006 	and	r4, r0, r6
  601c4c:	e0015007 	and	r5, r1, r7
  601c50:	e3540102 	cmp	r4, #-2147483648	; 0x80000000
  601c54:	0a000023 	beq	601ce8 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xf8>
  601c58:	e3a06000 	mov	r6, #0	; 0x0
  601c5c:	e3a07001 	mov	r7, #1	; 0x1
  601c60:	e0004006 	and	r4, r0, r6
  601c64:	e0015007 	and	r5, r1, r7
  601c68:	e3540000 	cmp	r4, #0	; 0x0
  601c6c:	0a00000a 	beq	601c9c <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xac>
  601c70:	e3a06000 	mov	r6, #0	; 0x0
  601c74:	e3a07004 	mov	r7, #4	; 0x4
  601c78:	e0004006 	and	r4, r0, r6
  601c7c:	e0015007 	and	r5, r1, r7
  601c80:	e3540000 	cmp	r4, #0	; 0x0
  601c84:	0a000014 	beq	601cdc <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xec>
  601c88:	e5d32620 	ldrb	r2, [r3, #1568]
  601c8c:	e3520000 	cmp	r2, #0	; 0x0
  601c90:	03a00001 	moveq	r0, #1	; 0x1
  601c94:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  601c98:	ea00000a 	b	601cc8 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xd8>
  601c9c:	e3550001 	cmp	r5, #1	; 0x1
  601ca0:	0a000008 	beq	601cc8 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xd8>
  601ca4:	e3a06000 	mov	r6, #0	; 0x0
  601ca8:	e3a07004 	mov	r7, #4	; 0x4
  601cac:	e0004006 	and	r4, r0, r6
  601cb0:	e0015007 	and	r5, r1, r7
  601cb4:	e3540000 	cmp	r4, #0	; 0x0
  601cb8:	1afffff2 	bne	601c88 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x98>
  601cbc:	ea000006 	b	601cdc <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xec>
  601cc0:	e3550000 	cmp	r5, #0	; 0x0
  601cc4:	1affffdd 	bne	601c40 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x50>
  601cc8:	e1a00003 	mov	r0, r3
  601ccc:	e5933000 	ldr	r3, [r3]
  601cd0:	e1a0e00f 	mov	lr, pc
  601cd4:	e593f098 	ldr	pc, [r3, #152]
  601cd8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  601cdc:	e3550004 	cmp	r5, #4	; 0x4
  601ce0:	1affffe8 	bne	601c88 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x98>
  601ce4:	eafffff7 	b	601cc8 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xd8>
  601ce8:	e3550000 	cmp	r5, #0	; 0x0
  601cec:	1affffd9 	bne	601c58 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x68>
  601cf0:	eafffff4 	b	601cc8 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0xd8>
  601cf4:	e30028b8 	movw	r2, #2232	; 0x8b8
  601cf8:	e18300d2 	ldrd	r0, [r3, r2]
  601cfc:	eaffffcf 	b	601c40 <_ZN14ScriptCommands15ActorWaitGetOut6updateEi+0x50>
