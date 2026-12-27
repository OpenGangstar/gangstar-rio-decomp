/* _ZN14ScriptCommands15ActorWaitGetOut4skipEv
 * ScriptCommands::ActorWaitGetOut::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21762
 * Address: 0x00601d00  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21762
 * Status: analysis listing
 */

00601d00 <_ZN14ScriptCommands15ActorWaitGetOut4skipEv>:
  601d00:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  601d04:	e5903004 	ldr	r3, [r0, #4]
  601d08:	e5934018 	ldr	r4, [r3, #24]
  601d0c:	e5943884 	ldr	r3, [r4, #2180]
  601d10:	e3530000 	cmp	r3, #0	; 0x0
  601d14:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  601d18:	e30038b8 	movw	r3, #2232	; 0x8b8
  601d1c:	e3a00c01 	mov	r0, #256	; 0x100
  601d20:	e3a01000 	mov	r1, #0	; 0x0
  601d24:	e18460d3 	ldrd	r6, [r4, r3]
  601d28:	e0062000 	and	r2, r6, r0
  601d2c:	e0073001 	and	r3, r7, r1
  601d30:	e3520c01 	cmp	r2, #256	; 0x100
  601d34:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  601d38:	e3530000 	cmp	r3, #0	; 0x0
  601d3c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  601d40:	e5943000 	ldr	r3, [r4]
  601d44:	e1a00004 	mov	r0, r4
  601d48:	e1a0e00f 	mov	lr, pc
  601d4c:	e593f140 	ldr	pc, [r3, #320]
  601d50:	e5943000 	ldr	r3, [r4]
  601d54:	e5946708 	ldr	r6, [r4, #1800]
  601d58:	e1a05000 	mov	r5, r0
  601d5c:	e1a00004 	mov	r0, r4
  601d60:	e1a0e00f 	mov	lr, pc
  601d64:	e593f140 	ldr	pc, [r3, #320]
  601d68:	e5943704 	ldr	r3, [r4, #1796]
  601d6c:	e3530000 	cmp	r3, #0	; 0x0
  601d70:	ba000002 	blt	601d80 <_ZN14ScriptCommands15ActorWaitGetOut4skipEv+0x80>
  601d74:	e59027d4 	ldr	r2, [r0, #2004]
  601d78:	e1530002 	cmp	r3, r2
  601d7c:	ba00000d 	blt	601db8 <_ZN14ScriptCommands15ActorWaitGetOut4skipEv+0xb8>
  601d80:	e3e02000 	mvn	r2, #0	; 0x0
  601d84:	e1a01006 	mov	r1, r6
  601d88:	e1a00005 	mov	r0, r5
  601d8c:	e3a03001 	mov	r3, #1	; 0x1
  601d90:	eb008a8c 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  601d94:	e1a00004 	mov	r0, r4
  601d98:	e5941704 	ldr	r1, [r4, #1796]
  601d9c:	e3a02000 	mov	r2, #0	; 0x0
  601da0:	ebfe45e8 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  601da4:	e1a00004 	mov	r0, r4
  601da8:	e5943000 	ldr	r3, [r4]
  601dac:	e1a0e00f 	mov	lr, pc
  601db0:	e593f1e0 	ldr	pc, [r3, #480]
  601db4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  601db8:	e59027e8 	ldr	r2, [r0, #2024]
  601dbc:	e3a0102c 	mov	r1, #44	; 0x2c
  601dc0:	e0232391 	mla	r3, r1, r3, r2
  601dc4:	e5932014 	ldr	r2, [r3, #20]
  601dc8:	eaffffed 	b	601d84 <_ZN14ScriptCommands15ActorWaitGetOut4skipEv+0x84>
