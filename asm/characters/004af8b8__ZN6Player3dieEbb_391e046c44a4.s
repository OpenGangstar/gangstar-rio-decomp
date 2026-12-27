/* _ZN6Player3dieEbb
 * Player::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12847
 * Address: 0x004af8b8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 12847
 * Status: analysis listing
 */

004af8b8 <_ZN6Player3dieEbb>:
  4af8b8:	e59f30a0 	ldr	r3, [pc, #160]	; 4af960 <_ZN6Player3dieEbb+0xa8>
  4af8bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4af8c0:	e79f3003 	ldr	r3, [pc, r3]
  4af8c4:	e1a04000 	mov	r4, r0
  4af8c8:	e3a05001 	mov	r5, #1	; 0x1
  4af8cc:	e5c35000 	strb	r5, [r3]
  4af8d0:	e1a07001 	mov	r7, r1
  4af8d4:	e5903000 	ldr	r3, [r0]
  4af8d8:	e1a06002 	mov	r6, r2
  4af8dc:	e1a0e00f 	mov	lr, pc
  4af8e0:	e593f0c4 	ldr	pc, [r3, #196]
  4af8e4:	e1a00004 	mov	r0, r4
  4af8e8:	e5943000 	ldr	r3, [r4]
  4af8ec:	e1a0e00f 	mov	lr, pc
  4af8f0:	e593f158 	ldr	pc, [r3, #344]
  4af8f4:	e5943000 	ldr	r3, [r4]
  4af8f8:	e1a00004 	mov	r0, r4
  4af8fc:	e1a0e00f 	mov	lr, pc
  4af900:	e593f184 	ldr	pc, [r3, #388]
  4af904:	e3500000 	cmp	r0, #0	; 0x0
  4af908:	1a00000a 	bne	4af938 <_ZN6Player3dieEbb+0x80>
  4af90c:	e1a01007 	mov	r1, r7
  4af910:	e1a02006 	mov	r2, r6
  4af914:	e1a00004 	mov	r0, r4
  4af918:	eb02fdc7 	bl	56f03c <_ZN9Character3dieEbb>
  4af91c:	e1a00004 	mov	r0, r4
  4af920:	eb02ecf7 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4af924:	e3500000 	cmp	r0, #0	; 0x0
  4af928:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4af92c:	ebfb6c71 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4af930:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4af934:	eafdcd27 	b	422dd8 <_ZN11CHudManager4hideEv>
  4af938:	e59f0024 	ldr	r0, [pc, #36]	; 4af964 <_ZN6Player3dieEbb+0xac>
  4af93c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4af940:	e3403001 	movt	r3, #1	; 0x1
  4af944:	e1a01005 	mov	r1, r5
  4af948:	e79f0000 	ldr	r0, [pc, r0]
  4af94c:	e3a02000 	mov	r2, #0	; 0x0
  4af950:	e5900000 	ldr	r0, [r0]
  4af954:	e7900003 	ldr	r0, [r0, r3]
  4af958:	ebfe3a61 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  4af95c:	eaffffea 	b	4af90c <_ZN6Player3dieEbb+0x54>
  4af960:	009d67b0 	.word	0x009d67b0
  4af964:	009da33c 	.word	0x009da33c
