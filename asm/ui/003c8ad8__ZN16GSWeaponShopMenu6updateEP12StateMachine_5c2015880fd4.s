/* _ZN16GSWeaponShopMenu6updateEP12StateMachine
 * GSWeaponShopMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31846
 * Address: 0x003c8ad8  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31846
 * Status: analysis listing
 */

003c8ad8 <_ZN16GSWeaponShopMenu6updateEP12StateMachine>:
  3c8ad8:	e92d4070 	push	{r4, r5, r6, lr}
  3c8adc:	e59f4204 	ldr	r4, [pc, #516]	; 3c8ce8 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x210>
  3c8ae0:	e59f3204 	ldr	r3, [pc, #516]	; 3c8cec <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x214>
  3c8ae4:	e3a02001 	mov	r2, #1	; 0x1
  3c8ae8:	e08f4004 	add	r4, pc, r4
  3c8aec:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c8af0:	e1a06001 	mov	r6, r1
  3c8af4:	e7943003 	ldr	r3, [r4, r3]
  3c8af8:	e5c32000 	strb	r2, [r3]
  3c8afc:	ebff1fc2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8b00:	e590301c 	ldr	r3, [r0, #28]
  3c8b04:	e3530000 	cmp	r3, #0	; 0x0
  3c8b08:	0a00000a 	beq	3c8b38 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x60>
  3c8b0c:	ebff1fbe 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8b10:	e590501c 	ldr	r5, [r0, #28]
  3c8b14:	e1a00006 	mov	r0, r6
  3c8b18:	e5953000 	ldr	r3, [r5]
  3c8b1c:	e5936008 	ldr	r6, [r3, #8]
  3c8b20:	ebff765a 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c8b24:	ec410b16 	vmov	d6, r0, r1
  3c8b28:	eefd7bc6 	ftosizd	s15, d6
  3c8b2c:	e1a00005 	mov	r0, r5
  3c8b30:	ee171a90 	fmrs	r1, s15
  3c8b34:	e12fff36 	blx	r6
  3c8b38:	ebff770b 	bl	3a676c <_ZN7DayTime3GetEv>
  3c8b3c:	e3a02000 	mov	r2, #0	; 0x0
  3c8b40:	e3a0100c 	mov	r1, #12	; 0xc
  3c8b44:	eb08264b 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  3c8b48:	ebff7707 	bl	3a676c <_ZN7DayTime3GetEv>
  3c8b4c:	e5903000 	ldr	r3, [r0]
  3c8b50:	e1a06000 	mov	r6, r0
  3c8b54:	e5935008 	ldr	r5, [r3, #8]
  3c8b58:	ebff20df 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c8b5c:	ebff764b 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c8b60:	e1a02000 	mov	r2, r0
  3c8b64:	e1a03001 	mov	r3, r1
  3c8b68:	e1a00006 	mov	r0, r6
  3c8b6c:	e12fff35 	blx	r5
  3c8b70:	ebff1fa5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8b74:	e5d030c8 	ldrb	r3, [r0, #200]
  3c8b78:	e3530000 	cmp	r3, #0	; 0x0
  3c8b7c:	1a000027 	bne	3c8c20 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x148>
  3c8b80:	ebff1fa1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8b84:	e5d030b6 	ldrb	r3, [r0, #182]
  3c8b88:	e3530000 	cmp	r3, #0	; 0x0
  3c8b8c:	0a000001 	beq	3c8b98 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0xc0>
  3c8b90:	e28dd008 	add	sp, sp, #8	; 0x8
  3c8b94:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c8b98:	ebff1f9b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8b9c:	e5d030c8 	ldrb	r3, [r0, #200]
  3c8ba0:	e3530000 	cmp	r3, #0	; 0x0
  3c8ba4:	0a000035 	beq	3c8c80 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x1a8>
  3c8ba8:	ebff07d2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8bac:	e59f613c 	ldr	r6, [pc, #316]	; 3c8cf0 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x218>
  3c8bb0:	eb016888 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c8bb4:	ebff07cf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8bb8:	eb0168a8 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c8bbc:	ebff07cd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8bc0:	eb016eee 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c8bc4:	e59f3128 	ldr	r3, [pc, #296]	; 3c8cf4 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x21c>
  3c8bc8:	e7943003 	ldr	r3, [r4, r3]
  3c8bcc:	e5930000 	ldr	r0, [r3]
  3c8bd0:	eb059a70 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c8bd4:	ebff20c0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c8bd8:	ebff7608 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c8bdc:	e7943006 	ldr	r3, [r4, r6]
  3c8be0:	e5d33000 	ldrb	r3, [r3]
  3c8be4:	e3530000 	cmp	r3, #0	; 0x0
  3c8be8:	1a00003a 	bne	3c8cd8 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x200>
  3c8bec:	e1a0000d 	mov	r0, sp
  3c8bf0:	e1a0500d 	mov	r5, sp
  3c8bf4:	eb023a41 	bl	457500 <_ZN8SaveGameC1Ev>
  3c8bf8:	eb024df3 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3c8bfc:	e1a01000 	mov	r1, r0
  3c8c00:	e1a0000d 	mov	r0, sp
  3c8c04:	eb023a97 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3c8c08:	e7943006 	ldr	r3, [r4, r6]
  3c8c0c:	e3a02000 	mov	r2, #0	; 0x0
  3c8c10:	e1a0000d 	mov	r0, sp
  3c8c14:	e5c32000 	strb	r2, [r3]
  3c8c18:	eb023a53 	bl	45756c <_ZN8SaveGameD1Ev>
  3c8c1c:	eaffffdb 	b	3c8b90 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0xb8>
  3c8c20:	ebff1ffe 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c8c24:	e59f10cc 	ldr	r1, [pc, #204]	; 3c8cf8 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x220>
  3c8c28:	e3a02000 	mov	r2, #0	; 0x0
  3c8c2c:	e08f1001 	add	r1, pc, r1
  3c8c30:	eb0636bf 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c8c34:	e1a05000 	mov	r5, r0
  3c8c38:	eb02ea93 	bl	48368c <_ZN6Script3runEv>
  3c8c3c:	e1a00005 	mov	r0, r5
  3c8c40:	e3a01000 	mov	r1, #0	; 0x0
  3c8c44:	eb02e97a 	bl	483234 <_ZN6Script6updateEi>
  3c8c48:	ebff1ff4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c8c4c:	e59f10a8 	ldr	r1, [pc, #168]	; 3c8cfc <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x224>
  3c8c50:	e3a02000 	mov	r2, #0	; 0x0
  3c8c54:	e08f1001 	add	r1, pc, r1
  3c8c58:	eb0636b5 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c8c5c:	e1a05000 	mov	r5, r0
  3c8c60:	eb02ea89 	bl	48368c <_ZN6Script3runEv>
  3c8c64:	e1a00005 	mov	r0, r5
  3c8c68:	e3a01000 	mov	r1, #0	; 0x0
  3c8c6c:	eb02e970 	bl	483234 <_ZN6Script6updateEi>
  3c8c70:	ebff1f65 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8c74:	e3a03004 	mov	r3, #4	; 0x4
  3c8c78:	e58030e4 	str	r3, [r0, #228]
  3c8c7c:	eaffffbf 	b	3c8b80 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0xa8>
  3c8c80:	ebff079c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8c84:	e59f6064 	ldr	r6, [pc, #100]	; 3c8cf0 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x218>
  3c8c88:	eb01674d 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c8c8c:	ebff0799 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8c90:	eb016eb6 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3c8c94:	ebff0797 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c8c98:	eb016873 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3c8c9c:	e59f3050 	ldr	r3, [pc, #80]	; 3c8cf4 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x21c>
  3c8ca0:	e7943003 	ldr	r3, [r4, r3]
  3c8ca4:	e5930000 	ldr	r0, [r3]
  3c8ca8:	eb059a3a 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c8cac:	e59f304c 	ldr	r3, [pc, #76]	; 3c8d00 <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x228>
  3c8cb0:	e3a01001 	mov	r1, #1	; 0x1
  3c8cb4:	e7943003 	ldr	r3, [r4, r3]
  3c8cb8:	e5930000 	ldr	r0, [r3]
  3c8cbc:	ebff40a5 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c8cc0:	ebff2085 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c8cc4:	ebff75cd 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c8cc8:	e7943006 	ldr	r3, [r4, r6]
  3c8ccc:	e5d33000 	ldrb	r3, [r3]
  3c8cd0:	e3530000 	cmp	r3, #0	; 0x0
  3c8cd4:	0affffc4 	beq	3c8bec <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x114>
  3c8cd8:	ebff1f4b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8cdc:	e5900018 	ldr	r0, [r0, #24]
  3c8ce0:	eb07e740 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  3c8ce4:	eaffffc0 	b	3c8bec <_ZN16GSWeaponShopMenu6updateEP12StateMachine+0x114>
  3c8ce8:	00abc9bc 	.word	0x00abc9bc
  3c8cec:	00000814 	.word	0x00000814
  3c8cf0:	00003d30 	.word	0x00003d30
  3c8cf4:	00000654 	.word	0x00000654
  3c8cf8:	00964c6c 	.word	0x00964c6c
  3c8cfc:	00961a9c 	.word	0x00961a9c
  3c8d00:	000047e0 	.word	0x000047e0
