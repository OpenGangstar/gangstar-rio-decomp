/* _ZN18AchievementManager4Stat12formatStringEPc
 * AchievementManager::Stat::formatString(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21704
 * Address: 0x0045da0c  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21704
 * Status: analysis listing
 */

0045da0c <_ZN18AchievementManager4Stat12formatStringEPc>:
  45da0c:	e92d4070 	push	{r4, r5, r6, lr}
  45da10:	e5903004 	ldr	r3, [r0, #4]
  45da14:	e24dd008 	sub	sp, sp, #8	; 0x8
  45da18:	e1a05000 	mov	r5, r0
  45da1c:	e1a04001 	mov	r4, r1
  45da20:	e3530004 	cmp	r3, #4	; 0x4
  45da24:	908ff103 	addls	pc, pc, r3, lsl #2
  45da28:	ea000011 	b	45da74 <_ZN18AchievementManager4Stat12formatStringEPc+0x68>
  45da2c:	ea000035 	b	45db08 <_ZN18AchievementManager4Stat12formatStringEPc+0xfc>
  45da30:	ea000034 	b	45db08 <_ZN18AchievementManager4Stat12formatStringEPc+0xfc>
  45da34:	ea00002a 	b	45dae4 <_ZN18AchievementManager4Stat12formatStringEPc+0xd8>
  45da38:	ea000010 	b	45da80 <_ZN18AchievementManager4Stat12formatStringEPc+0x74>
  45da3c:	eaffffff 	b	45da40 <_ZN18AchievementManager4Stat12formatStringEPc+0x34>
  45da40:	ebffffe4 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45da44:	e3a03000 	mov	r3, #0	; 0x0
  45da48:	e1a02003 	mov	r2, r3
  45da4c:	e2833001 	add	r3, r3, #1	; 0x1
  45da50:	e2001001 	and	r1, r0, #1	; 0x1
  45da54:	e3530020 	cmp	r3, #32	; 0x20
  45da58:	e0822001 	add	r2, r2, r1
  45da5c:	e1a000c0 	asr	r0, r0, #1
  45da60:	1afffff9 	bne	45da4c <_ZN18AchievementManager4Stat12formatStringEPc+0x40>
  45da64:	e59f10e8 	ldr	r1, [pc, #232]	; 45db54 <_ZN18AchievementManager4Stat12formatStringEPc+0x148>
  45da68:	e1a00004 	mov	r0, r4
  45da6c:	e08f1001 	add	r1, pc, r1
  45da70:	ebfc4de5 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  45da74:	e1a00004 	mov	r0, r4
  45da78:	e28dd008 	add	sp, sp, #8	; 0x8
  45da7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  45da80:	ebffffd4 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45da84:	e308c889 	movw	ip, #34953	; 0x8889
  45da88:	e348c888 	movt	ip, #34952	; 0x8888
  45da8c:	e59f10c4 	ldr	r1, [pc, #196]	; 45db58 <_ZN18AchievementManager4Stat12formatStringEPc+0x14c>
  45da90:	e08f1001 	add	r1, pc, r1
  45da94:	e1a02000 	mov	r2, r0
  45da98:	e1a0efc0 	asr	lr, r0, #31
  45da9c:	e1a00004 	mov	r0, r4
  45daa0:	e0c3529c 	smull	r5, r3, ip, r2
  45daa4:	e0833002 	add	r3, r3, r2
  45daa8:	e06e32c3 	rsb	r3, lr, r3, asr #5
  45daac:	e0cce39c 	smull	lr, ip, ip, r3
  45dab0:	e1a05fc3 	asr	r5, r3, #31
  45dab4:	e1a0e303 	lsl	lr, r3, #6
  45dab8:	e08cc003 	add	ip, ip, r3
  45dabc:	e04ee103 	sub	lr, lr, r3, lsl #2
  45dac0:	e065c2cc 	rsb	ip, r5, ip, asr #5
  45dac4:	e06ee002 	rsb	lr, lr, r2
  45dac8:	e58de000 	str	lr, [sp]
  45dacc:	e1a0200c 	mov	r2, ip
  45dad0:	e1a0e30c 	lsl	lr, ip, #6
  45dad4:	e04ec10c 	sub	ip, lr, ip, lsl #2
  45dad8:	e06c3003 	rsb	r3, ip, r3
  45dadc:	ebfc4dca 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  45dae0:	eaffffe3 	b	45da74 <_ZN18AchievementManager4Stat12formatStringEPc+0x68>
  45dae4:	ebffffbb 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45dae8:	e59f106c 	ldr	r1, [pc, #108]	; 45db5c <_ZN18AchievementManager4Stat12formatStringEPc+0x150>
  45daec:	e08f1001 	add	r1, pc, r1
  45daf0:	e3500000 	cmp	r0, #0	; 0x0
  45daf4:	c3a02000 	movgt	r2, #0	; 0x0
  45daf8:	d3a02001 	movle	r2, #1	; 0x1
  45dafc:	e1a00004 	mov	r0, r4
  45db00:	ebfc4dc1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  45db04:	eaffffda 	b	45da74 <_ZN18AchievementManager4Stat12formatStringEPc+0x68>
  45db08:	e59f2050 	ldr	r2, [pc, #80]	; 45db60 <_ZN18AchievementManager4Stat12formatStringEPc+0x154>
  45db0c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  45db10:	e3403001 	movt	r3, #1	; 0x1
  45db14:	e79f2002 	ldr	r2, [pc, r2]
  45db18:	e5922000 	ldr	r2, [r2]
  45db1c:	e7926003 	ldr	r6, [r2, r3]
  45db20:	ebffffac 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45db24:	e5953004 	ldr	r3, [r5, #4]
  45db28:	e3a02001 	mov	r2, #1	; 0x1
  45db2c:	e3530001 	cmp	r3, #1	; 0x1
  45db30:	13a03000 	movne	r3, #0	; 0x0
  45db34:	03a03001 	moveq	r3, #1	; 0x1
  45db38:	e1a01000 	mov	r1, r0
  45db3c:	e1a00006 	mov	r0, r6
  45db40:	eb031b2f 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  45db44:	e1a01000 	mov	r1, r0
  45db48:	e1a00004 	mov	r0, r4
  45db4c:	ebfc4c3d 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  45db50:	eaffffc7 	b	45da74 <_ZN18AchievementManager4Stat12formatStringEPc+0x68>
  45db54:	008f2310 	.word	0x008f2310
  45db58:	008d9ed4 	.word	0x008d9ed4
  45db5c:	008d9e74 	.word	0x008d9e74
  45db60:	00a2c170 	.word	0x00a2c170
