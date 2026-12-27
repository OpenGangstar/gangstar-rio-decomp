/* _ZN7Vehicle20getCrushedDebrisNodeEb
 * Vehicle::getCrushedDebrisNode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31499
 * Address: 0x0061cc90  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31499
 * Status: analysis listing
 */

0061cc90 <_ZN7Vehicle20getCrushedDebrisNodeEb>:
  61cc90:	e3510000 	cmp	r1, #0	; 0x0
  61cc94:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  61cc98:	e1a04000 	mov	r4, r0
  61cc9c:	e24dd014 	sub	sp, sp, #20	; 0x14
  61cca0:	0a000045 	beq	61cdbc <_ZN7Vehicle20getCrushedDebrisNodeEb+0x12c>
  61cca4:	e5905130 	ldr	r5, [r0, #304]
  61cca8:	e3550000 	cmp	r5, #0	; 0x0
  61ccac:	0a000002 	beq	61ccbc <_ZN7Vehicle20getCrushedDebrisNodeEb+0x2c>
  61ccb0:	e1a00005 	mov	r0, r5
  61ccb4:	e28dd014 	add	sp, sp, #20	; 0x14
  61ccb8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61ccbc:	e5d03369 	ldrb	r3, [r0, #873]
  61ccc0:	e3530000 	cmp	r3, #0	; 0x0
  61ccc4:	0afffff9 	beq	61ccb0 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x20>
  61ccc8:	e5903050 	ldr	r3, [r0, #80]
  61cccc:	e59f2118 	ldr	r2, [pc, #280]	; 61cdec <_ZN7Vehicle20getCrushedDebrisNodeEb+0x15c>
  61ccd0:	e79f2002 	ldr	r2, [pc, r2]
  61ccd4:	e1a01303 	lsl	r1, r3, #6
  61ccd8:	e5922010 	ldr	r2, [r2, #16]
  61ccdc:	e0413183 	sub	r3, r1, r3, lsl #3
  61cce0:	e0823003 	add	r3, r2, r3
  61cce4:	e5933010 	ldr	r3, [r3, #16]
  61cce8:	e3530004 	cmp	r3, #4	; 0x4
  61ccec:	1affffef 	bne	61ccb0 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x20>
  61ccf0:	ebf722bc 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61ccf4:	e59f10f4 	ldr	r1, [pc, #244]	; 61cdf0 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x160>
  61ccf8:	e58d5000 	str	r5, [sp]
  61ccfc:	e1a02005 	mov	r2, r5
  61cd00:	e79f1001 	ldr	r1, [pc, r1]
  61cd04:	e1a03005 	mov	r3, r5
  61cd08:	e3a06001 	mov	r6, #1	; 0x1
  61cd0c:	e58d6004 	str	r6, [sp, #4]
  61cd10:	e5911000 	ldr	r1, [r1]
  61cd14:	ebf725bc 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  61cd18:	e3500000 	cmp	r0, #0	; 0x0
  61cd1c:	e5840130 	str	r0, [r4, #304]
  61cd20:	0affffe2 	beq	61ccb0 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x20>
  61cd24:	e5947024 	ldr	r7, [r4, #36]
  61cd28:	e28d5010 	add	r5, sp, #16	; 0x10
  61cd2c:	e1a01006 	mov	r1, r6
  61cd30:	e5973000 	ldr	r3, [r7]
  61cd34:	e5936070 	ldr	r6, [r3, #112]
  61cd38:	e5250004 	str	r0, [r5, #-4]!
  61cd3c:	e5903000 	ldr	r3, [r0]
  61cd40:	e513300c 	ldr	r3, [r3, #-12]
  61cd44:	e2833004 	add	r3, r3, #4	; 0x4
  61cd48:	e0800003 	add	r0, r0, r3
  61cd4c:	ebf5a7bb 	bl	386c40 <__aeabi_uwrite8+0x610>
  61cd50:	e1a00007 	mov	r0, r7
  61cd54:	e1a01005 	mov	r1, r5
  61cd58:	e12fff36 	blx	r6
  61cd5c:	e59d300c 	ldr	r3, [sp, #12]
  61cd60:	e3530000 	cmp	r3, #0	; 0x0
  61cd64:	0a000003 	beq	61cd78 <_ZN7Vehicle20getCrushedDebrisNodeEb+0xe8>
  61cd68:	e5932000 	ldr	r2, [r3]
  61cd6c:	e512000c 	ldr	r0, [r2, #-12]
  61cd70:	e0830000 	add	r0, r3, r0
  61cd74:	ebf5b218 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61cd78:	e5940130 	ldr	r0, [r4, #304]
  61cd7c:	eb01ee42 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61cd80:	e5905000 	ldr	r5, [r0]
  61cd84:	e5953008 	ldr	r3, [r5, #8]
  61cd88:	e3530000 	cmp	r3, #0	; 0x0
  61cd8c:	0a00000c 	beq	61cdc4 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x134>
  61cd90:	e1a00003 	mov	r0, r3
  61cd94:	e5933000 	ldr	r3, [r3]
  61cd98:	e1a0e00f 	mov	lr, pc
  61cd9c:	e593f044 	ldr	pc, [r3, #68]
  61cda0:	e3a01000 	mov	r1, #0	; 0x0
  61cda4:	e5903000 	ldr	r3, [r0]
  61cda8:	e1a00003 	mov	r0, r3
  61cdac:	e5843134 	str	r3, [r4, #308]
  61cdb0:	e5933000 	ldr	r3, [r3]
  61cdb4:	e1a0e00f 	mov	lr, pc
  61cdb8:	e593f044 	ldr	pc, [r3, #68]
  61cdbc:	e5945130 	ldr	r5, [r4, #304]
  61cdc0:	eaffffba 	b	61ccb0 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x20>
  61cdc4:	e59f0028 	ldr	r0, [pc, #40]	; 61cdf4 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x164>
  61cdc8:	e3a010a6 	mov	r1, #166	; 0xa6
  61cdcc:	e59f2024 	ldr	r2, [pc, #36]	; 61cdf8 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x168>
  61cdd0:	e59f3024 	ldr	r3, [pc, #36]	; 61cdfc <_ZN7Vehicle20getCrushedDebrisNodeEb+0x16c>
  61cdd4:	e08f0000 	add	r0, pc, r0
  61cdd8:	e08f2002 	add	r2, pc, r2
  61cddc:	e08f3003 	add	r3, pc, r3
  61cde0:	ebf55166 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61cde4:	e5953008 	ldr	r3, [r5, #8]
  61cde8:	eaffffe8 	b	61cd90 <_ZN7Vehicle20getCrushedDebrisNodeEb+0x100>
  61cdec:	0086bdd4 	.word	0x0086bdd4
  61cdf0:	0086aa3c 	.word	0x0086aa3c
  61cdf4:	0070cfc0 	.word	0x0070cfc0
  61cdf8:	00739050 	.word	0x00739050
  61cdfc:	0070cff4 	.word	0x0070cff4
