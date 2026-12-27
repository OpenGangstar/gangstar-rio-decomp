/* _ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi
 * WantedLevelManager::isSpottedWhileCommitingCrime(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27899
 * Address: 0x00451a30  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 27899
 * Status: analysis listing
 */

00451a30 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi>:
  451a30:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  451a34:	e59f5178 	ldr	r5, [pc, #376]	; 451bb4 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x184>
  451a38:	e59f8178 	ldr	r8, [pc, #376]	; 451bb8 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x188>
  451a3c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  451a40:	e08f5005 	add	r5, pc, r5
  451a44:	e3a01000 	mov	r1, #0	; 0x0
  451a48:	e7950008 	ldr	r0, [r5, r8]
  451a4c:	eb0630a3 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  451a50:	e2504000 	subs	r4, r0, #0	; 0x0
  451a54:	0a00004f 	beq	451b98 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x168>
  451a58:	e59f915c 	ldr	r9, [pc, #348]	; 451bbc <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x18c>
  451a5c:	e3a06002 	mov	r6, #2	; 0x2
  451a60:	e3a07000 	mov	r7, #0	; 0x0
  451a64:	e28da01c 	add	sl, sp, #28	; 0x1c
  451a68:	e28db010 	add	fp, sp, #16	; 0x10
  451a6c:	e58da004 	str	sl, [sp, #4]
  451a70:	e58db000 	str	fp, [sp]
  451a74:	e594304c 	ldr	r3, [r4, #76]
  451a78:	e1c301d8 	ldrd	r0, [r3, #24]
  451a7c:	e0002006 	and	r2, r0, r6
  451a80:	e0013007 	and	r3, r1, r7
  451a84:	e1921003 	orrs	r1, r2, r3
  451a88:	0a00003f 	beq	451b8c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x15c>
  451a8c:	e5943050 	ldr	r3, [r4, #80]
  451a90:	e1a01004 	mov	r1, r4
  451a94:	e7952008 	ldr	r2, [r5, r8]
  451a98:	e59d0004 	ldr	r0, [sp, #4]
  451a9c:	e1a0c303 	lsl	ip, r3, #6
  451aa0:	e5922010 	ldr	r2, [r2, #16]
  451aa4:	e04c3183 	sub	r3, ip, r3, lsl #3
  451aa8:	e0822003 	add	r2, r2, r3
  451aac:	e5923028 	ldr	r3, [r2, #40]
  451ab0:	e5922024 	ldr	r2, [r2, #36]
  451ab4:	e1520003 	cmp	r2, r3
  451ab8:	0a000033 	beq	451b8c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x15c>
  451abc:	e5923000 	ldr	r3, [r2]
  451ac0:	e3530000 	cmp	r3, #0	; 0x0
  451ac4:	ba000030 	blt	451b8c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x15c>
  451ac8:	e5943000 	ldr	r3, [r4]
  451acc:	e1a0e00f 	mov	lr, pc
  451ad0:	e593f06c 	ldr	pc, [r3, #108]
  451ad4:	e7953009 	ldr	r3, [r5, r9]
  451ad8:	e59d0000 	ldr	r0, [sp]
  451adc:	e5933000 	ldr	r3, [r3]
  451ae0:	e1a01003 	mov	r1, r3
  451ae4:	e5933000 	ldr	r3, [r3]
  451ae8:	e1a0e00f 	mov	lr, pc
  451aec:	e593f06c 	ldr	pc, [r3, #108]
  451af0:	ed9d7a08 	flds	s14, [sp, #32]
  451af4:	eddd7a05 	flds	s15, [sp, #20]
  451af8:	ee777a67 	fsubs	s15, s14, s15
  451afc:	ed9d6a07 	flds	s12, [sp, #28]
  451b00:	eddd6a04 	flds	s13, [sp, #16]
  451b04:	e2842e93 	add	r2, r4, #2352	; 0x930
  451b08:	e1a00004 	mov	r0, r4
  451b0c:	e2822008 	add	r2, r2, #8	; 0x8
  451b10:	ed927a00 	flds	s14, [r2]
  451b14:	ee677aa7 	fmuls	s15, s15, s15
  451b18:	ee766a66 	fsubs	s13, s12, s13
  451b1c:	ed9d6a09 	flds	s12, [sp, #36]
  451b20:	ee467aa6 	fmacs	s15, s13, s13
  451b24:	eddd6a06 	flds	s13, [sp, #24]
  451b28:	ee766a66 	fsubs	s13, s12, s13
  451b2c:	ee467aa6 	fmacs	s15, s13, s13
  451b30:	ee277a07 	fmuls	s14, s14, s14
  451b34:	eeb47ae7 	fcmpes	s14, s15
  451b38:	eef1fa10 	fmstat
  451b3c:	ba000012 	blt	451b8c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x15c>
  451b40:	e5943884 	ldr	r3, [r4, #2180]
  451b44:	e3530000 	cmp	r3, #0	; 0x0
  451b48:	0a000009 	beq	451b74 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x144>
  451b4c:	e300b8b8 	movw	fp, #2232	; 0x8b8
  451b50:	e18ba0d4 	ldrd	sl, [fp, r4]
  451b54:	e1a0200a 	mov	r2, sl
  451b58:	e3a0ac01 	mov	sl, #256	; 0x100
  451b5c:	e002200a 	and	r2, r2, sl
  451b60:	e1a0300b 	mov	r3, fp
  451b64:	e3520c01 	cmp	r2, #256	; 0x100
  451b68:	e3a0b000 	mov	fp, #0	; 0x0
  451b6c:	e003300b 	and	r3, r3, fp
  451b70:	0a00000b 	beq	451ba4 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x174>
  451b74:	e7953009 	ldr	r3, [r5, r9]
  451b78:	e5931000 	ldr	r1, [r3]
  451b7c:	eb04b368 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  451b80:	e3500000 	cmp	r0, #0	; 0x0
  451b84:	13a00001 	movne	r0, #1	; 0x1
  451b88:	1a000003 	bne	451b9c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x16c>
  451b8c:	e5944014 	ldr	r4, [r4, #20]
  451b90:	e3540000 	cmp	r4, #0	; 0x0
  451b94:	1affffb6 	bne	451a74 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x44>
  451b98:	e3a00000 	mov	r0, #0	; 0x0
  451b9c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  451ba0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  451ba4:	e3530000 	cmp	r3, #0	; 0x0
  451ba8:	1afffff1 	bne	451b74 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x144>
  451bac:	e3a00001 	mov	r0, #1	; 0x1
  451bb0:	eafffff9 	b	451b9c <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi+0x16c>
  451bb4:	00a33a64 	.word	0x00a33a64
  451bb8:	00003600 	.word	0x00003600
  451bbc:	00003748 	.word	0x00003748
