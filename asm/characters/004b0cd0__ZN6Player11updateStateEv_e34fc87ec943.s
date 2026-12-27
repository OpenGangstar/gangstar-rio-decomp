/* _ZN6Player11updateStateEv
 * Player::updateState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10833
 * Address: 0x004b0cd0  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 10833
 * Status: analysis listing
 */

004b0cd0 <_ZN6Player11updateStateEv>:
  4b0cd0:	e92d4070 	push	{r4, r5, r6, lr}
  4b0cd4:	e1a04000 	mov	r4, r0
  4b0cd8:	e24dd028 	sub	sp, sp, #40	; 0x28
  4b0cdc:	eb037d04 	bl	5900f4 <_ZN9Character11updateStateEv>
  4b0ce0:	e5d43554 	ldrb	r3, [r4, #1364]
  4b0ce4:	e3530000 	cmp	r3, #0	; 0x0
  4b0ce8:	1a000001 	bne	4b0cf4 <_ZN6Player11updateStateEv+0x24>
  4b0cec:	e28dd028 	add	sp, sp, #40	; 0x28
  4b0cf0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b0cf4:	e5943000 	ldr	r3, [r4]
  4b0cf8:	e1a00004 	mov	r0, r4
  4b0cfc:	e1a0e00f 	mov	lr, pc
  4b0d00:	e593f144 	ldr	pc, [r3, #324]
  4b0d04:	e3500000 	cmp	r0, #0	; 0x0
  4b0d08:	1afffff7 	bne	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0d0c:	e5943000 	ldr	r3, [r4]
  4b0d10:	e1a00004 	mov	r0, r4
  4b0d14:	e3a0100d 	mov	r1, #13	; 0xd
  4b0d18:	e1a0e00f 	mov	lr, pc
  4b0d1c:	e593f024 	ldr	pc, [r3, #36]
  4b0d20:	e3500000 	cmp	r0, #0	; 0x0
  4b0d24:	0a000009 	beq	4b0d50 <_ZN6Player11updateStateEv+0x80>
  4b0d28:	e5943000 	ldr	r3, [r4]
  4b0d2c:	e1a00004 	mov	r0, r4
  4b0d30:	e1a0e00f 	mov	lr, pc
  4b0d34:	e593f184 	ldr	pc, [r3, #388]
  4b0d38:	e3500000 	cmp	r0, #0	; 0x0
  4b0d3c:	1a00001f 	bne	4b0dc0 <_ZN6Player11updateStateEv+0xf0>
  4b0d40:	e5943670 	ldr	r3, [r4, #1648]
  4b0d44:	e3833040 	orr	r3, r3, #64	; 0x40
  4b0d48:	e5843670 	str	r3, [r4, #1648]
  4b0d4c:	eaffffe6 	b	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0d50:	e5d43a07 	ldrb	r3, [r4, #2567]
  4b0d54:	e3530000 	cmp	r3, #0	; 0x0
  4b0d58:	1affffe3 	bne	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0d5c:	ebfb6787 	bl	38ab80 <_ZN11Application7getTimeEv>
  4b0d60:	e59439cc 	ldr	r3, [r4, #2508]
  4b0d64:	e2833f4b 	add	r3, r3, #300	; 0x12c
  4b0d68:	e1500003 	cmp	r0, r3
  4b0d6c:	3affffde 	bcc	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0d70:	e5943000 	ldr	r3, [r4]
  4b0d74:	e1a00004 	mov	r0, r4
  4b0d78:	e1a0e00f 	mov	lr, pc
  4b0d7c:	e593f184 	ldr	pc, [r3, #388]
  4b0d80:	e3500000 	cmp	r0, #0	; 0x0
  4b0d84:	1affffd8 	bne	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0d88:	e59f20c4 	ldr	r2, [pc, #196]	; 4b0e54 <_ZN6Player11updateStateEv+0x184>
  4b0d8c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b0d90:	e3403001 	movt	r3, #1	; 0x1
  4b0d94:	e79f2002 	ldr	r2, [pc, r2]
  4b0d98:	e5922000 	ldr	r2, [r2]
  4b0d9c:	e7920003 	ldr	r0, [r2, r3]
  4b0da0:	ebfe35cb 	bl	43e4d4 <_ZN15CControlManager14isInTransitionEv>
  4b0da4:	e3500000 	cmp	r0, #0	; 0x0
  4b0da8:	1affffcf 	bne	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0dac:	eb0141fc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b0db0:	e5d03036 	ldrb	r3, [r0, #54]
  4b0db4:	e3530000 	cmp	r3, #0	; 0x0
  4b0db8:	1affffcb 	bne	4b0cec <_ZN6Player11updateStateEv+0x1c>
  4b0dbc:	eaffffd9 	b	4b0d28 <_ZN6Player11updateStateEv+0x58>
  4b0dc0:	e28d601c 	add	r6, sp, #28	; 0x1c
  4b0dc4:	e1a01004 	mov	r1, r4
  4b0dc8:	e5943000 	ldr	r3, [r4]
  4b0dcc:	e1a00006 	mov	r0, r6
  4b0dd0:	e1a0e00f 	mov	lr, pc
  4b0dd4:	e593f06c 	ldr	pc, [r3, #108]
  4b0dd8:	e28d5010 	add	r5, sp, #16	; 0x10
  4b0ddc:	eb0141f0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b0de0:	e590301c 	ldr	r3, [r0, #28]
  4b0de4:	e1a00005 	mov	r0, r5
  4b0de8:	e1a01003 	mov	r1, r3
  4b0dec:	e5933000 	ldr	r3, [r3]
  4b0df0:	e1a0e00f 	mov	lr, pc
  4b0df4:	e593f024 	ldr	pc, [r3, #36]
  4b0df8:	e1a01006 	mov	r1, r6
  4b0dfc:	e1a02005 	mov	r2, r5
  4b0e00:	e28d0004 	add	r0, sp, #4	; 0x4
  4b0e04:	ebfd0e63 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  4b0e08:	ed9d7a02 	flds	s14, [sp, #8]
  4b0e0c:	eddd7a03 	flds	s15, [sp, #12]
  4b0e10:	eddd6a01 	flds	s13, [sp, #4]
  4b0e14:	ee160a90 	fmrs	r0, s13
  4b0e18:	e58409f4 	str	r0, [r4, #2548]
  4b0e1c:	ee170a90 	fmrs	r0, s15
  4b0e20:	e58409fc 	str	r0, [r4, #2556]
  4b0e24:	e59f002c 	ldr	r0, [pc, #44]	; 4b0e58 <_ZN6Player11updateStateEv+0x188>
  4b0e28:	ee172a10 	fmrs	r2, s14
  4b0e2c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b0e30:	e58429f8 	str	r2, [r4, #2552]
  4b0e34:	e79f0000 	ldr	r0, [pc, r0]
  4b0e38:	e3403001 	movt	r3, #1	; 0x1
  4b0e3c:	e3a01001 	mov	r1, #1	; 0x1
  4b0e40:	e3a02000 	mov	r2, #0	; 0x0
  4b0e44:	e5900000 	ldr	r0, [r0]
  4b0e48:	e7900003 	ldr	r0, [r0, r3]
  4b0e4c:	ebfe3524 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  4b0e50:	eaffffba 	b	4b0d40 <_ZN6Player11updateStateEv+0x70>
  4b0e54:	009d8ef0 	.word	0x009d8ef0
  4b0e58:	009d8e50 	.word	0x009d8e50
