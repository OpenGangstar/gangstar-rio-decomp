/* _ZN9Character11meleeAttackEv
 * Character::meleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35942
 * Address: 0x0057db94  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35942
 * Status: analysis listing
 */

0057db94 <_ZN9Character11meleeAttackEv>:
  57db94:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  57db98:	e59035f4 	ldr	r3, [r0, #1524]
  57db9c:	e59f51b4 	ldr	r5, [pc, #436]	; 57dd58 <_ZN9Character11meleeAttackEv+0x1c4>
  57dba0:	e1a04000 	mov	r4, r0
  57dba4:	e3530002 	cmp	r3, #2	; 0x2
  57dba8:	e08f5005 	add	r5, pc, r5
  57dbac:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  57dbb0:	e5903000 	ldr	r3, [r0]
  57dbb4:	e1a0e00f 	mov	lr, pc
  57dbb8:	e593f144 	ldr	pc, [r3, #324]
  57dbbc:	e3500000 	cmp	r0, #0	; 0x0
  57dbc0:	0a000002 	beq	57dbd0 <_ZN9Character11meleeAttackEv+0x3c>
  57dbc4:	e1a00004 	mov	r0, r4
  57dbc8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  57dbcc:	eaffffea 	b	57db7c <_ZN9Character10meleeResetEv>
  57dbd0:	e1a00004 	mov	r0, r4
  57dbd4:	ebffb44a 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57dbd8:	e3500000 	cmp	r0, #0	; 0x0
  57dbdc:	1a00004e 	bne	57dd1c <_ZN9Character11meleeAttackEv+0x188>
  57dbe0:	e59f6174 	ldr	r6, [pc, #372]	; 57dd5c <_ZN9Character11meleeAttackEv+0x1c8>
  57dbe4:	e7952006 	ldr	r2, [r5, r6]
  57dbe8:	e3073abc 	movw	r3, #31420	; 0x7abc
  57dbec:	e3403001 	movt	r3, #1	; 0x1
  57dbf0:	e5922000 	ldr	r2, [r2]
  57dbf4:	e7923003 	ldr	r3, [r2, r3]
  57dbf8:	e593301c 	ldr	r3, [r3, #28]
  57dbfc:	e1a00003 	mov	r0, r3
  57dc00:	e5933000 	ldr	r3, [r3]
  57dc04:	e1a0e00f 	mov	lr, pc
  57dc08:	e593f010 	ldr	pc, [r3, #16]
  57dc0c:	e59479c4 	ldr	r7, [r4, #2500]
  57dc10:	e1a06000 	mov	r6, r0
  57dc14:	e1a00004 	mov	r0, r4
  57dc18:	ebffb439 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57dc1c:	e0677006 	rsb	r7, r7, r6
  57dc20:	e3500000 	cmp	r0, #0	; 0x0
  57dc24:	159435f4 	ldrne	r3, [r4, #1524]
  57dc28:	0a000009 	beq	57dc54 <_ZN9Character11meleeAttackEv+0xc0>
  57dc2c:	e3530001 	cmp	r3, #1	; 0x1
  57dc30:	9a000028 	bls	57dcd8 <_ZN9Character11meleeAttackEv+0x144>
  57dc34:	e59435f0 	ldr	r3, [r4, #1520]
  57dc38:	e1a00004 	mov	r0, r4
  57dc3c:	e58469c4 	str	r6, [r4, #2500]
  57dc40:	e3530000 	cmp	r3, #0	; 0x0
  57dc44:	d2833001 	addle	r3, r3, #1	; 0x1
  57dc48:	d58435f0 	strle	r3, [r4, #1520]
  57dc4c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  57dc50:	ea000ca4 	b	580ee8 <_ZN9Character8onCombatEv>
  57dc54:	ebf7ce23 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  57dc58:	e59f2100 	ldr	r2, [pc, #256]	; 57dd60 <_ZN9Character11meleeAttackEv+0x1cc>
  57dc5c:	e594c050 	ldr	ip, [r4, #80]
  57dc60:	e308351f 	movw	r3, #34079	; 0x851f
  57dc64:	e34531eb 	movt	r3, #20971	; 0x51eb
  57dc68:	e7951002 	ldr	r1, [r5, r2]
  57dc6c:	e5911010 	ldr	r1, [r1, #16]
  57dc70:	e0c25093 	smull	r5, r2, r3, r0
  57dc74:	e1a0330c 	lsl	r3, ip, #6
  57dc78:	e1a08fc0 	asr	r8, r0, #31
  57dc7c:	e043c18c 	sub	ip, r3, ip, lsl #3
  57dc80:	e081100c 	add	r1, r1, ip
  57dc84:	e591c028 	ldr	ip, [r1, #40]
  57dc88:	e06822c2 	rsb	r2, r8, r2, asr #5
  57dc8c:	e5913024 	ldr	r3, [r1, #36]
  57dc90:	e3a01064 	mov	r1, #100	; 0x64
  57dc94:	e153000c 	cmp	r3, ip
  57dc98:	e0620291 	mls	r2, r1, r2, r0
  57dc9c:	0a000028 	beq	57dd44 <_ZN9Character11meleeAttackEv+0x1b0>
  57dca0:	e5933000 	ldr	r3, [r3]
  57dca4:	e3530000 	cmp	r3, #0	; 0x0
  57dca8:	ba000025 	blt	57dd44 <_ZN9Character11meleeAttackEv+0x1b0>
  57dcac:	e59435f4 	ldr	r3, [r4, #1524]
  57dcb0:	e3530000 	cmp	r3, #0	; 0x0
  57dcb4:	d3a01004 	movle	r1, #4	; 0x4
  57dcb8:	c3a01010 	movgt	r1, #16	; 0x10
  57dcbc:	e1510002 	cmp	r1, r2
  57dcc0:	da000001 	ble	57dccc <_ZN9Character11meleeAttackEv+0x138>
  57dcc4:	e3570f4b 	cmp	r7, #300	; 0x12c
  57dcc8:	daffffd7 	ble	57dc2c <_ZN9Character11meleeAttackEv+0x98>
  57dccc:	e3570ffa 	cmp	r7, #1000	; 0x3e8
  57dcd0:	aaffffd5 	bge	57dc2c <_ZN9Character11meleeAttackEv+0x98>
  57dcd4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57dcd8:	e5943960 	ldr	r3, [r4, #2400]
  57dcdc:	e3530000 	cmp	r3, #0	; 0x0
  57dce0:	0a000008 	beq	57dd08 <_ZN9Character11meleeAttackEv+0x174>
  57dce4:	e593304c 	ldr	r3, [r3, #76]
  57dce8:	e3a00002 	mov	r0, #2	; 0x2
  57dcec:	e3a01000 	mov	r1, #0	; 0x0
  57dcf0:	e1c381d8 	ldrd	r8, [r3, #24]
  57dcf4:	e0082000 	and	r2, r8, r0
  57dcf8:	e0093001 	and	r3, r9, r1
  57dcfc:	e1922003 	orrs	r2, r2, r3
  57dd00:	05c425ec 	strbeq	r2, [r4, #1516]
  57dd04:	0affffca 	beq	57dc34 <_ZN9Character11meleeAttackEv+0xa0>
  57dd08:	e3570f4b 	cmp	r7, #300	; 0x12c
  57dd0c:	c3a07000 	movgt	r7, #0	; 0x0
  57dd10:	d3a07001 	movle	r7, #1	; 0x1
  57dd14:	e5c475ec 	strb	r7, [r4, #1516]
  57dd18:	eaffffc5 	b	57dc34 <_ZN9Character11meleeAttackEv+0xa0>
  57dd1c:	e59f6038 	ldr	r6, [pc, #56]	; 57dd5c <_ZN9Character11meleeAttackEv+0x1c8>
  57dd20:	e3073af4 	movw	r3, #31476	; 0x7af4
  57dd24:	e3403001 	movt	r3, #1	; 0x1
  57dd28:	e7952006 	ldr	r2, [r5, r6]
  57dd2c:	e5922000 	ldr	r2, [r2]
  57dd30:	e7920003 	ldr	r0, [r2, r3]
  57dd34:	ebfb028c 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  57dd38:	e3500000 	cmp	r0, #0	; 0x0
  57dd3c:	0affffa8 	beq	57dbe4 <_ZN9Character11meleeAttackEv+0x50>
  57dd40:	eaffff9f 	b	57dbc4 <_ZN9Character11meleeAttackEv+0x30>
  57dd44:	e59435f4 	ldr	r3, [r4, #1524]
  57dd48:	e3530000 	cmp	r3, #0	; 0x0
  57dd4c:	d3a01002 	movle	r1, #2	; 0x2
  57dd50:	c3a01008 	movgt	r1, #8	; 0x8
  57dd54:	eaffffd8 	b	57dcbc <_ZN9Character11meleeAttackEv+0x128>
  57dd58:	009078fc 	.word	0x009078fc
  57dd5c:	000047e0 	.word	0x000047e0
  57dd60:	00003600 	.word	0x00003600
