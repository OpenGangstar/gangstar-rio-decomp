/* _ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb
 * AchievementManager::addCompletedAchievement(AchievementManager::Achievement*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27021
 * Address: 0x0045fb1c  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27021
 * Status: analysis listing
 */

0045fb1c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb>:
  45fb1c:	e92d4070 	push	{r4, r5, r6, lr}
  45fb20:	e59f4128 	ldr	r4, [pc, #296]	; 45fc50 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x134>
  45fb24:	e59f3128 	ldr	r3, [pc, #296]	; 45fc54 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x138>
  45fb28:	e24dd010 	sub	sp, sp, #16	; 0x10
  45fb2c:	e08f4004 	add	r4, pc, r4
  45fb30:	e1a05000 	mov	r5, r0
  45fb34:	e1a06002 	mov	r6, r2
  45fb38:	e7943003 	ldr	r3, [r4, r3]
  45fb3c:	e5d33000 	ldrb	r3, [r3]
  45fb40:	e3530000 	cmp	r3, #0	; 0x0
  45fb44:	1a000004 	bne	45fb5c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x40>
  45fb48:	e59f3108 	ldr	r3, [pc, #264]	; 45fc58 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x13c>
  45fb4c:	e7943003 	ldr	r3, [r4, r3]
  45fb50:	e5d33000 	ldrb	r3, [r3]
  45fb54:	e3530000 	cmp	r3, #0	; 0x0
  45fb58:	0a000032 	beq	45fc28 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x10c>
  45fb5c:	ebfcc6a1 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45fb60:	e3500000 	cmp	r0, #0	; 0x0
  45fb64:	1a00002c 	bne	45fc1c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x100>
  45fb68:	e3560000 	cmp	r6, #0	; 0x0
  45fb6c:	1a000001 	bne	45fb78 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x5c>
  45fb70:	e28dd010 	add	sp, sp, #16	; 0x10
  45fb74:	e8bd8070 	pop	{r4, r5, r6, pc}
  45fb78:	ebfcc4d7 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  45fb7c:	e5902010 	ldr	r2, [r0, #16]
  45fb80:	e5903014 	ldr	r3, [r0, #20]
  45fb84:	e0622003 	rsb	r2, r2, r3
  45fb88:	e1b02122 	lsrs	r2, r2, #2
  45fb8c:	0a000013 	beq	45fbe0 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0xc4>
  45fb90:	e5133004 	ldr	r3, [r3, #-4]
  45fb94:	e3530000 	cmp	r3, #0	; 0x0
  45fb98:	0a000010 	beq	45fbe0 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0xc4>
  45fb9c:	e1a00003 	mov	r0, r3
  45fba0:	e5933000 	ldr	r3, [r3]
  45fba4:	e1a0e00f 	mov	lr, pc
  45fba8:	e593f008 	ldr	pc, [r3, #8]
  45fbac:	e3500000 	cmp	r0, #0	; 0x0
  45fbb0:	0a00000a 	beq	45fbe0 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0xc4>
  45fbb4:	e59f20a0 	ldr	r2, [pc, #160]	; 45fc5c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x140>
  45fbb8:	e7943002 	ldr	r3, [r4, r2]
  45fbbc:	e1500003 	cmp	r0, r3
  45fbc0:	1a000003 	bne	45fbd4 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0xb8>
  45fbc4:	eaffffe9 	b	45fb70 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x54>
  45fbc8:	e7943002 	ldr	r3, [r4, r2]
  45fbcc:	e1500003 	cmp	r0, r3
  45fbd0:	0affffe6 	beq	45fb70 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x54>
  45fbd4:	e5900004 	ldr	r0, [r0, #4]
  45fbd8:	e3500000 	cmp	r0, #0	; 0x0
  45fbdc:	1afffff9 	bne	45fbc8 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0xac>
  45fbe0:	e59f3078 	ldr	r3, [pc, #120]	; 45fc60 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x144>
  45fbe4:	e7943003 	ldr	r3, [r4, r3]
  45fbe8:	e5d33000 	ldrb	r3, [r3]
  45fbec:	e3530000 	cmp	r3, #0	; 0x0
  45fbf0:	1affffde 	bne	45fb70 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x54>
  45fbf4:	e28d4008 	add	r4, sp, #8	; 0x8
  45fbf8:	e1a00004 	mov	r0, r4
  45fbfc:	ebffd787 	bl	455a20 <_ZN11PreferencesC1Ev>
  45fc00:	ebffddb0 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  45fc04:	e1a01000 	mov	r1, r0
  45fc08:	e1a00004 	mov	r0, r4
  45fc0c:	ebffd7b1 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  45fc10:	e1a00004 	mov	r0, r4
  45fc14:	ebffd79b 	bl	455a88 <_ZN11PreferencesD1Ev>
  45fc18:	eaffffd4 	b	45fb70 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x54>
  45fc1c:	e1a00005 	mov	r0, r5
  45fc20:	eb0002d2 	bl	460770 <_ZN18AchievementManager18updateProgressStatEv>
  45fc24:	eaffffcf 	b	45fb68 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x4c>
  45fc28:	e3a0000c 	mov	r0, #12	; 0xc
  45fc2c:	e58d1004 	str	r1, [sp, #4]
  45fc30:	ebfcb1cc 	bl	38c368 <_Z11CustomAllocj>
  45fc34:	e59d1004 	ldr	r1, [sp, #4]
  45fc38:	e59f3024 	ldr	r3, [pc, #36]	; 45fc64 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x148>
  45fc3c:	e3700008 	cmn	r0, #8	; 0x8
  45fc40:	15801008 	strne	r1, [r0, #8]
  45fc44:	e7941003 	ldr	r1, [r4, r3]
  45fc48:	eb1f6df4 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  45fc4c:	eaffffc2 	b	45fb5c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb+0x40>
  45fc50:	00a25978 	.word	0x00a25978
  45fc54:	00004014 	.word	0x00004014
  45fc58:	00002770 	.word	0x00002770
  45fc5c:	00002df4 	.word	0x00002df4
  45fc60:	00000c08 	.word	0x00000c08
  45fc64:	00003bbc 	.word	0x00003bbc
