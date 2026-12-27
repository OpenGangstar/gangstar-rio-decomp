/* _ZN6Player18updateControlsLockEv
 * Player::updateControlsLock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21836
 * Address: 0x004b0bd0  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 21836
 * Status: analysis listing
 */

004b0bd0 <_ZN6Player18updateControlsLockEv>:
  4b0bd0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b0bd4:	e59f40e8 	ldr	r4, [pc, #232]	; 4b0cc4 <_ZN6Player18updateControlsLockEv+0xf4>
  4b0bd8:	e59f50e8 	ldr	r5, [pc, #232]	; 4b0cc8 <_ZN6Player18updateControlsLockEv+0xf8>
  4b0bdc:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b0be0:	e08f4004 	add	r4, pc, r4
  4b0be4:	e3403001 	movt	r3, #1	; 0x1
  4b0be8:	e1a07000 	mov	r7, r0
  4b0bec:	e7942005 	ldr	r2, [r4, r5]
  4b0bf0:	e5922000 	ldr	r2, [r2]
  4b0bf4:	e7920003 	ldr	r0, [r2, r3]
  4b0bf8:	ebfe36db 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  4b0bfc:	e1a06000 	mov	r6, r0
  4b0c00:	eb014267 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b0c04:	e5d03036 	ldrb	r3, [r0, #54]
  4b0c08:	e3530000 	cmp	r3, #0	; 0x0
  4b0c0c:	1a00001f 	bne	4b0c90 <_ZN6Player18updateControlsLockEv+0xc0>
  4b0c10:	e59f30b4 	ldr	r3, [pc, #180]	; 4b0ccc <_ZN6Player18updateControlsLockEv+0xfc>
  4b0c14:	e7943003 	ldr	r3, [r4, r3]
  4b0c18:	e5d33000 	ldrb	r3, [r3]
  4b0c1c:	e3530000 	cmp	r3, #0	; 0x0
  4b0c20:	1a00001a 	bne	4b0c90 <_ZN6Player18updateControlsLockEv+0xc0>
  4b0c24:	e5973884 	ldr	r3, [r7, #2180]
  4b0c28:	e3530000 	cmp	r3, #0	; 0x0
  4b0c2c:	0a000007 	beq	4b0c50 <_ZN6Player18updateControlsLockEv+0x80>
  4b0c30:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b0c34:	e3a00c01 	mov	r0, #256	; 0x100
  4b0c38:	e3a01000 	mov	r1, #0	; 0x0
  4b0c3c:	e18780d3 	ldrd	r8, [r7, r3]
  4b0c40:	e0082000 	and	r2, r8, r0
  4b0c44:	e0093001 	and	r3, r9, r1
  4b0c48:	e3520c01 	cmp	r2, #256	; 0x100
  4b0c4c:	0a000019 	beq	4b0cb8 <_ZN6Player18updateControlsLockEv+0xe8>
  4b0c50:	e5d73554 	ldrb	r3, [r7, #1364]
  4b0c54:	e3530000 	cmp	r3, #0	; 0x0
  4b0c58:	0a000008 	beq	4b0c80 <_ZN6Player18updateControlsLockEv+0xb0>
  4b0c5c:	e3560000 	cmp	r6, #0	; 0x0
  4b0c60:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b0c64:	e7942005 	ldr	r2, [r4, r5]
  4b0c68:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b0c6c:	e3403001 	movt	r3, #1	; 0x1
  4b0c70:	e5922000 	ldr	r2, [r2]
  4b0c74:	e7920003 	ldr	r0, [r2, r3]
  4b0c78:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b0c7c:	eafe36b7 	b	43e760 <_ZN15CControlManager6unlockEv>
  4b0c80:	e1a00007 	mov	r0, r7
  4b0c84:	eb0020d5 	bl	4b8fe0 <_ZNK6Player10isInInputsEv>
  4b0c88:	e3500000 	cmp	r0, #0	; 0x0
  4b0c8c:	1afffff2 	bne	4b0c5c <_ZN6Player18updateControlsLockEv+0x8c>
  4b0c90:	e3560000 	cmp	r6, #0	; 0x0
  4b0c94:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b0c98:	e7942005 	ldr	r2, [r4, r5]
  4b0c9c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b0ca0:	e3403001 	movt	r3, #1	; 0x1
  4b0ca4:	e5922000 	ldr	r2, [r2]
  4b0ca8:	e7920003 	ldr	r0, [r2, r3]
  4b0cac:	ebfe36a8 	bl	43e754 <_ZN15CControlManager4lockEv>
  4b0cb0:	e5c76aae 	strb	r6, [r7, #2734]
  4b0cb4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b0cb8:	e3530000 	cmp	r3, #0	; 0x0
  4b0cbc:	1affffe3 	bne	4b0c50 <_ZN6Player18updateControlsLockEv+0x80>
  4b0cc0:	eaffffe5 	b	4b0c5c <_ZN6Player18updateControlsLockEv+0x8c>
  4b0cc4:	009d48c4 	.word	0x009d48c4
  4b0cc8:	000047e0 	.word	0x000047e0
  4b0ccc:	00002e94 	.word	0x00002e94
