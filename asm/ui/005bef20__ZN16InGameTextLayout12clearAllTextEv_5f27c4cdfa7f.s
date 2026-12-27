/* _ZN16InGameTextLayout12clearAllTextEv
 * InGameTextLayout::clearAllText()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 264
 * Address: 0x005bef20  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 264
 * Status: analysis listing
 */

005bef20 <_ZN16InGameTextLayout12clearAllTextEv>:
  5bef20:	e92d4030 	push	{r4, r5, lr}
  5bef24:	e3e01000 	mvn	r1, #0	; 0x0
  5bef28:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5bef2c:	e1a04000 	mov	r4, r0
  5bef30:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5bef34:	e59f50d8 	ldr	r5, [pc, #216]	; 5bf014 <_ZN16InGameTextLayout12clearAllTextEv+0xf4>
  5bef38:	ebfff601 	bl	5bc744 <_ZN16InGameTextLayout15setNewObjectiveEii>
  5bef3c:	e1a00004 	mov	r0, r4
  5bef40:	e3e01000 	mvn	r1, #0	; 0x0
  5bef44:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5bef48:	ebfff828 	bl	5bcff0 <_ZN16InGameTextLayout12setObjectiveEii>
  5bef4c:	e08f5005 	add	r5, pc, r5
  5bef50:	e1a00004 	mov	r0, r4
  5bef54:	e3e01000 	mvn	r1, #0	; 0x0
  5bef58:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5bef5c:	ebfff64a 	bl	5bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>
  5bef60:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5bef64:	e1a01005 	mov	r1, r5
  5bef68:	e1a00004 	mov	r0, r4
  5bef6c:	ebfff7f3 	bl	5bcf40 <_ZN16InGameTextLayout13setBigMessageEPKci>
  5bef70:	e1a00004 	mov	r0, r4
  5bef74:	e3e01000 	mvn	r1, #0	; 0x0
  5bef78:	ebfff86e 	bl	5bd138 <_ZN16InGameTextLayout15setMissionTitleEi>
  5bef7c:	e1a00004 	mov	r0, r4
  5bef80:	e3e01000 	mvn	r1, #0	; 0x0
  5bef84:	ebfff8bd 	bl	5bd280 <_ZN16InGameTextLayout10setCarNameEi>
  5bef88:	e3a0c000 	mov	ip, #0	; 0x0
  5bef8c:	e1a0100c 	mov	r1, ip
  5bef90:	e1a0200c 	mov	r2, ip
  5bef94:	e1a0300c 	mov	r3, ip
  5bef98:	e1a00004 	mov	r0, r4
  5bef9c:	e58dc000 	str	ip, [sp]
  5befa0:	ebfff90a 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  5befa4:	e1a00004 	mov	r0, r4
  5befa8:	e3e01000 	mvn	r1, #0	; 0x0
  5befac:	ebfff947 	bl	5bd4d0 <_ZN16InGameTextLayout10setWarningEi>
  5befb0:	e1a00004 	mov	r0, r4
  5befb4:	e1a01005 	mov	r1, r5
  5befb8:	ebfff996 	bl	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  5befbc:	e1a00004 	mov	r0, r4
  5befc0:	e1a01005 	mov	r1, r5
  5befc4:	ebfffa73 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  5befc8:	e1a00004 	mov	r0, r4
  5befcc:	e3e01000 	mvn	r1, #0	; 0x0
  5befd0:	ebfffa9c 	bl	5bda48 <_ZN16InGameTextLayout19setLoadingCinematicEi>
  5befd4:	e1a00004 	mov	r0, r4
  5befd8:	e3e01000 	mvn	r1, #0	; 0x0
  5befdc:	ebfffaeb 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  5befe0:	e1a00004 	mov	r0, r4
  5befe4:	ebfffed1 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  5befe8:	e1a00004 	mov	r0, r4
  5befec:	e1a01005 	mov	r1, r5
  5beff0:	ebfffbcb 	bl	5bdf24 <_ZN16InGameTextLayout10setlevelUpEPKc>
  5beff4:	e1a00004 	mov	r0, r4
  5beff8:	e1a01005 	mov	r1, r5
  5beffc:	ebfffa0b 	bl	5bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>
  5bf000:	e1a00004 	mov	r0, r4
  5bf004:	e1a01005 	mov	r1, r5
  5bf008:	e28dd00c 	add	sp, sp, #12	; 0xc
  5bf00c:	e8bd4030 	pop	{r4, r5, lr}
  5bf010:	eafff9ac 	b	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  5bf014:	007b5598 	.word	0x007b5598
