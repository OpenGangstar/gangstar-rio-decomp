/* _ZNK13ScriptManager8drawFadeEv
 * ScriptManager::drawFade() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28121
 * Address: 0x00556e74  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 28121
 * Status: analysis listing
 */

00556e74 <_ZNK13ScriptManager8drawFadeEv>:
  556e74:	e59f0080 	ldr	r0, [pc, #128]	; 556efc <_ZNK13ScriptManager8drawFadeEv+0x88>
  556e78:	e3073abc 	movw	r3, #31420	; 0x7abc
  556e7c:	e92d4010 	push	{r4, lr}
  556e80:	e79f0000 	ldr	r0, [pc, r0]
  556e84:	e3403001 	movt	r3, #1	; 0x1
  556e88:	e24dd018 	sub	sp, sp, #24	; 0x18
  556e8c:	e590c000 	ldr	ip, [r0]
  556e90:	e28d1014 	add	r1, sp, #20	; 0x14
  556e94:	e28d2010 	add	r2, sp, #16	; 0x10
  556e98:	e1a0000c 	mov	r0, ip
  556e9c:	e79c3003 	ldr	r3, [ip, r3]
  556ea0:	e593400c 	ldr	r4, [r3, #12]
  556ea4:	ebf907ef 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  556ea8:	e59f3050 	ldr	r3, [pc, #80]	; 556f00 <_ZNK13ScriptManager8drawFadeEv+0x8c>
  556eac:	e3a01000 	mov	r1, #0	; 0x0
  556eb0:	e59de014 	ldr	lr, [sp, #20]
  556eb4:	e7c7101f 	bfc	r1, #0, #8
  556eb8:	e79f3003 	ldr	r3, [pc, r3]
  556ebc:	e7cf141f 	bfc	r1, #8, #8
  556ec0:	e3a0c000 	mov	ip, #0	; 0x0
  556ec4:	e7d7181f 	bfc	r1, #16, #8
  556ec8:	e5d32000 	ldrb	r2, [r3]
  556ecc:	e1a00004 	mov	r0, r4
  556ed0:	e58de008 	str	lr, [sp, #8]
  556ed4:	e1a0300c 	mov	r3, ip
  556ed8:	e59de010 	ldr	lr, [sp, #16]
  556edc:	e7df1c12 	bfi	r1, r2, #24, #8
  556ee0:	e1a0200d 	mov	r2, sp
  556ee4:	e58dc000 	str	ip, [sp]
  556ee8:	e58dc004 	str	ip, [sp, #4]
  556eec:	e58de00c 	str	lr, [sp, #12]
  556ef0:	eb091d5c 	bl	79e468 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  556ef4:	e28dd018 	add	sp, sp, #24	; 0x18
  556ef8:	e8bd8010 	pop	{r4, pc}
  556efc:	00932e04 	.word	0x00932e04
  556f00:	0092fb90 	.word	0x0092fb90
