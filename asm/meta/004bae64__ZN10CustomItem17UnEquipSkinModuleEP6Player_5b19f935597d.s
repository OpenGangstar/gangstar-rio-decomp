/* _ZN10CustomItem17UnEquipSkinModuleEP6Player
 * CustomItem::UnEquipSkinModule(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34
 * Address: 0x004bae64  Size: 0x204
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34
 * Status: analysis listing
 */

004bae64 <_ZN10CustomItem17UnEquipSkinModuleEP6Player>:
  4bae64:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bae68:	e59f41d4 	ldr	r4, [pc, #468]	; 4bb044 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1e0>
  4bae6c:	e59f21d4 	ldr	r2, [pc, #468]	; 4bb048 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1e4>
  4bae70:	e24dd054 	sub	sp, sp, #84	; 0x54
  4bae74:	e59fb1d0 	ldr	fp, [pc, #464]	; 4bb04c <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1e8>
  4bae78:	e08f4004 	add	r4, pc, r4
  4bae7c:	e3073aec 	movw	r3, #31468	; 0x7aec
  4bae80:	e28d900c 	add	r9, sp, #12	; 0xc
  4bae84:	e794c002 	ldr	ip, [r4, r2]
  4bae88:	e3403001 	movt	r3, #1	; 0x1
  4bae8c:	e794e00b 	ldr	lr, [r4, fp]
  4bae90:	e3a02040 	mov	r2, #64	; 0x40
  4bae94:	e58d0000 	str	r0, [sp]
  4bae98:	e1a00009 	mov	r0, r9
  4bae9c:	e59cc000 	ldr	ip, [ip]
  4baea0:	e59ee000 	ldr	lr, [lr]
  4baea4:	e58d1004 	str	r1, [sp, #4]
  4baea8:	e3a01000 	mov	r1, #0	; 0x0
  4baeac:	e58de04c 	str	lr, [sp, #76]
  4baeb0:	e79c5003 	ldr	r5, [ip, r3]
  4baeb4:	ebfad72d 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4baeb8:	e59d3000 	ldr	r3, [sp]
  4baebc:	e5958054 	ldr	r8, [r5, #84]
  4baec0:	e593603c 	ldr	r6, [r3, #60]
  4baec4:	e1a01008 	mov	r1, r8
  4baec8:	e518a00c 	ldr	sl, [r8, #-12]
  4baecc:	e1a00006 	mov	r0, r6
  4baed0:	e516700c 	ldr	r7, [r6, #-12]
  4baed4:	e15a0007 	cmp	sl, r7
  4baed8:	31a0200a 	movcc	r2, sl
  4baedc:	21a02007 	movcs	r2, r7
  4baee0:	ebfad78b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4baee4:	e3500000 	cmp	r0, #0	; 0x0
  4baee8:	1a000001 	bne	4baef4 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x90>
  4baeec:	e157000a 	cmp	r7, sl
  4baef0:	0a000047 	beq	4bb014 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1b0>
  4baef4:	e595805c 	ldr	r8, [r5, #92]
  4baef8:	e1a00006 	mov	r0, r6
  4baefc:	e1a01008 	mov	r1, r8
  4baf00:	e518a00c 	ldr	sl, [r8, #-12]
  4baf04:	e15a0007 	cmp	sl, r7
  4baf08:	31a0200a 	movcc	r2, sl
  4baf0c:	21a02007 	movcs	r2, r7
  4baf10:	ebfad77f 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4baf14:	e3500000 	cmp	r0, #0	; 0x0
  4baf18:	1a000001 	bne	4baf24 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0xc0>
  4baf1c:	e157000a 	cmp	r7, sl
  4baf20:	0a000031 	beq	4bafec <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x188>
  4baf24:	e5957058 	ldr	r7, [r5, #88]
  4baf28:	e1a00006 	mov	r0, r6
  4baf2c:	e516800c 	ldr	r8, [r6, #-12]
  4baf30:	e1a05006 	mov	r5, r6
  4baf34:	e1a01007 	mov	r1, r7
  4baf38:	e517600c 	ldr	r6, [r7, #-12]
  4baf3c:	e1560008 	cmp	r6, r8
  4baf40:	31a02006 	movcc	r2, r6
  4baf44:	21a02008 	movcs	r2, r8
  4baf48:	ebfad771 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4baf4c:	e3500000 	cmp	r0, #0	; 0x0
  4baf50:	1a000001 	bne	4baf5c <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0xf8>
  4baf54:	e1580006 	cmp	r8, r6
  4baf58:	0a000019 	beq	4bafc4 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x160>
  4baf5c:	e1a01005 	mov	r1, r5
  4baf60:	e1a02009 	mov	r2, r9
  4baf64:	e59d0004 	ldr	r0, [sp, #4]
  4baf68:	eb02a23c 	bl	563860 <_ZN9Character13setSkinModuleEPKcS1_>
  4baf6c:	ebff386d 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4baf70:	e5903004 	ldr	r3, [r0, #4]
  4baf74:	e3530000 	cmp	r3, #0	; 0x0
  4baf78:	0a00000a 	beq	4bafa8 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x144>
  4baf7c:	ebff3869 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4baf80:	e5903004 	ldr	r3, [r0, #4]
  4baf84:	e59330e4 	ldr	r3, [r3, #228]
  4baf88:	e3530000 	cmp	r3, #0	; 0x0
  4baf8c:	0a000005 	beq	4bafa8 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x144>
  4baf90:	ebff3864 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4baf94:	e5903004 	ldr	r3, [r0, #4]
  4baf98:	e59d0004 	ldr	r0, [sp, #4]
  4baf9c:	e59330e4 	ldr	r3, [r3, #228]
  4bafa0:	e5d31008 	ldrb	r1, [r3, #8]
  4bafa4:	ebfc4bbb 	bl	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  4bafa8:	e794300b 	ldr	r3, [r4, fp]
  4bafac:	e59d204c 	ldr	r2, [sp, #76]
  4bafb0:	e5933000 	ldr	r3, [r3]
  4bafb4:	e1520003 	cmp	r2, r3
  4bafb8:	1a000020 	bne	4bb040 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1dc>
  4bafbc:	e28dd054 	add	sp, sp, #84	; 0x54
  4bafc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bafc4:	e59f1084 	ldr	r1, [pc, #132]	; 4bb050 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1ec>
  4bafc8:	e1a02007 	mov	r2, r7
  4bafcc:	e59f3080 	ldr	r3, [pc, #128]	; 4bb054 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1f0>
  4bafd0:	e1a00009 	mov	r0, r9
  4bafd4:	e08f1001 	add	r1, pc, r1
  4bafd8:	e08f3003 	add	r3, pc, r3
  4bafdc:	ebfad88a 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4bafe0:	e59d3000 	ldr	r3, [sp]
  4bafe4:	e593503c 	ldr	r5, [r3, #60]
  4bafe8:	eaffffdb 	b	4baf5c <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0xf8>
  4bafec:	e59f1064 	ldr	r1, [pc, #100]	; 4bb058 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1f4>
  4baff0:	e1a02008 	mov	r2, r8
  4baff4:	e59f3060 	ldr	r3, [pc, #96]	; 4bb05c <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1f8>
  4baff8:	e1a00009 	mov	r0, r9
  4baffc:	e08f1001 	add	r1, pc, r1
  4bb000:	e08f3003 	add	r3, pc, r3
  4bb004:	ebfad880 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4bb008:	e59d3000 	ldr	r3, [sp]
  4bb00c:	e593603c 	ldr	r6, [r3, #60]
  4bb010:	eaffffc3 	b	4baf24 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0xc0>
  4bb014:	e59f1044 	ldr	r1, [pc, #68]	; 4bb060 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x1fc>
  4bb018:	e1a02008 	mov	r2, r8
  4bb01c:	e59f3040 	ldr	r3, [pc, #64]	; 4bb064 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x200>
  4bb020:	e1a00009 	mov	r0, r9
  4bb024:	e08f1001 	add	r1, pc, r1
  4bb028:	e08f3003 	add	r3, pc, r3
  4bb02c:	ebfad876 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4bb030:	e59d3000 	ldr	r3, [sp]
  4bb034:	e593603c 	ldr	r6, [r3, #60]
  4bb038:	e516700c 	ldr	r7, [r6, #-12]
  4bb03c:	eaffffac 	b	4baef4 <_ZN10CustomItem17UnEquipSkinModuleEP6Player+0x90>
  4bb040:	ebfad679 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4bb044:	009ca62c 	.word	0x009ca62c
  4bb048:	000047e0 	.word	0x000047e0
  4bb04c:	00004038 	.word	0x00004038
  4bb050:	008800dc 	.word	0x008800dc
  4bb054:	00880104 	.word	0x00880104
  4bb058:	008800b4 	.word	0x008800b4
  4bb05c:	008800cc 	.word	0x008800cc
  4bb060:	0088008c 	.word	0x0088008c
  4bb064:	0088009c 	.word	0x0088009c
