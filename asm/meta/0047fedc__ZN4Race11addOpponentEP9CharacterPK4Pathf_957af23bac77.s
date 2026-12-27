/* _ZN4Race11addOpponentEP9CharacterPK4Pathf
 * Race::addOpponent(Character*, Path const*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3579
 * Address: 0x0047fedc  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3579
 * Status: analysis listing
 */

0047fedc <_ZN4Race11addOpponentEP9CharacterPK4Pathf>:
  47fedc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47fee0:	ed2d8b02 	vstmdb	sp!, {d8}
  47fee4:	e2514000 	subs	r4, r1, #0	; 0x0
  47fee8:	ee083a10 	fmsr	s16, r3
  47feec:	e1a05000 	mov	r5, r0
  47fef0:	e24dd014 	sub	sp, sp, #20	; 0x14
  47fef4:	e1a07002 	mov	r7, r2
  47fef8:	01a00004 	moveq	r0, r4
  47fefc:	0a00003c 	beq	47fff4 <_ZN4Race11addOpponentEP9CharacterPK4Pathf+0x118>
  47ff00:	e1a00004 	mov	r0, r4
  47ff04:	e3a06001 	mov	r6, #1	; 0x1
  47ff08:	eb03dc7d 	bl	577104 <_ZN9Character12allowCatchupEv>
  47ff0c:	e3a01000 	mov	r1, #0	; 0x0
  47ff10:	e1a00004 	mov	r0, r4
  47ff14:	e3a09000 	mov	r9, #0	; 0x0
  47ff18:	eb03d6cc 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  47ff1c:	e595300c 	ldr	r3, [r5, #12]
  47ff20:	e1a00004 	mov	r0, r4
  47ff24:	e2832006 	add	r2, r3, #6	; 0x6
  47ff28:	e0833006 	add	r3, r3, r6
  47ff2c:	e7854102 	str	r4, [r5, r2, lsl #2]
  47ff30:	e585300c 	str	r3, [r5, #12]
  47ff34:	e5943000 	ldr	r3, [r4]
  47ff38:	e1a0e00f 	mov	lr, pc
  47ff3c:	e593f140 	ldr	pc, [r3, #320]
  47ff40:	eddf7a2e 	flds	s15, [pc, #184]
  47ff44:	ee287a27 	fmuls	s14, s16, s15
  47ff48:	eddf7a2d 	flds	s15, [pc, #180]
  47ff4c:	e3a02000 	mov	r2, #0	; 0x0
  47ff50:	ee878a27 	fdivs	s16, s14, s15
  47ff54:	e5903518 	ldr	r3, [r0, #1304]
  47ff58:	e1a08000 	mov	r8, r0
  47ff5c:	e3c33202 	bic	r3, r3, #536870912	; 0x20000000
  47ff60:	e5803518 	str	r3, [r0, #1304]
  47ff64:	ee181a10 	fmrs	r1, s16
  47ff68:	eb06b4ab 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  47ff6c:	e5983518 	ldr	r3, [r8, #1304]
  47ff70:	e1a00008 	mov	r0, r8
  47ff74:	ed888a6e 	fsts	s16, [r8, #440]
  47ff78:	e3833202 	orr	r3, r3, #536870912	; 0x20000000
  47ff7c:	e3a01000 	mov	r1, #0	; 0x0
  47ff80:	e5883518 	str	r3, [r8, #1304]
  47ff84:	ebfd2d9d 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47ff88:	e1a02006 	mov	r2, r6
  47ff8c:	e1a01006 	mov	r1, r6
  47ff90:	e1a00008 	mov	r0, r8
  47ff94:	ebfe815b 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ff98:	ebfc429b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ff9c:	e1a01008 	mov	r1, r8
  47ffa0:	ebff5657 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47ffa4:	e3a0c000 	mov	ip, #0	; 0x0
  47ffa8:	e1a01007 	mov	r1, r7
  47ffac:	e1a0300c 	mov	r3, ip
  47ffb0:	e1a0200c 	mov	r2, ip
  47ffb4:	e1a00004 	mov	r0, r4
  47ffb8:	e58dc000 	str	ip, [sp]
  47ffbc:	e3a08502 	mov	r8, #8388608	; 0x800000
  47ffc0:	e98d1040 	stmib	sp, {r6, ip}
  47ffc4:	eb03a656 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  47ffc8:	e1a00004 	mov	r0, r4
  47ffcc:	e1a01006 	mov	r1, r6
  47ffd0:	eb03ab1e 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  47ffd4:	e30038b8 	movw	r3, #2232	; 0x8b8
  47ffd8:	e1a00006 	mov	r0, r6
  47ffdc:	e184a0d3 	ldrd	sl, [r4, r3]
  47ffe0:	e18a6008 	orr	r6, sl, r8
  47ffe4:	e18b7009 	orr	r7, fp, r9
  47ffe8:	e18460f3 	strd	r6, [r4, r3]
  47ffec:	e3a03002 	mov	r3, #2	; 0x2
  47fff0:	e5853014 	str	r3, [r5, #20]
  47fff4:	e28dd014 	add	sp, sp, #20	; 0x14
  47fff8:	ecbd8b02 	vldmia	sp!, {d8}
  47fffc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  480000:	447a0000 	.word	0x447a0000
  480004:	45610000 	.word	0x45610000
