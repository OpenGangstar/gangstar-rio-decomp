/* _ZNK22RandomEncounterManager5debugEv
 * RandomEncounterManager::debug() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4885
 * Address: 0x00481ef4  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 4885
 * Status: analysis listing
 */

00481ef4 <_ZNK22RandomEncounterManager5debugEv>:
  481ef4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  481ef8:	e1a04000 	mov	r4, r0
  481efc:	e59f01cc 	ldr	r0, [pc, #460]	; 4820d0 <_ZNK22RandomEncounterManager5debugEv+0x1dc>
  481f00:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  481f04:	e59f71c8 	ldr	r7, [pc, #456]	; 4820d4 <_ZNK22RandomEncounterManager5debugEv+0x1e0>
  481f08:	e08f0000 	add	r0, pc, r0
  481f0c:	eb120bfd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481f10:	e59f31c0 	ldr	r3, [pc, #448]	; 4820d8 <_ZNK22RandomEncounterManager5debugEv+0x1e4>
  481f14:	e08f7007 	add	r7, pc, r7
  481f18:	e3a01003 	mov	r1, #3	; 0x3
  481f1c:	e7970003 	ldr	r0, [r7, r3]
  481f20:	eb056f6e 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  481f24:	e2505000 	subs	r5, r0, #0	; 0x0
  481f28:	0a000015 	beq	481f84 <_ZNK22RandomEncounterManager5debugEv+0x90>
  481f2c:	e59f61a8 	ldr	r6, [pc, #424]	; 4820dc <_ZNK22RandomEncounterManager5debugEv+0x1e8>
  481f30:	e59f81a8 	ldr	r8, [pc, #424]	; 4820e0 <_ZNK22RandomEncounterManager5debugEv+0x1ec>
  481f34:	e08f6006 	add	r6, pc, r6
  481f38:	e08f8008 	add	r8, pc, r8
  481f3c:	ea000002 	b	481f4c <_ZNK22RandomEncounterManager5debugEv+0x58>
  481f40:	e5955014 	ldr	r5, [r5, #20]
  481f44:	e3550000 	cmp	r5, #0	; 0x0
  481f48:	0a00000d 	beq	481f84 <_ZNK22RandomEncounterManager5debugEv+0x90>
  481f4c:	e595304c 	ldr	r3, [r5, #76]
  481f50:	e5933010 	ldr	r3, [r3, #16]
  481f54:	e353001c 	cmp	r3, #28	; 0x1c
  481f58:	1afffff8 	bne	481f40 <_ZNK22RandomEncounterManager5debugEv+0x4c>
  481f5c:	e5943020 	ldr	r3, [r4, #32]
  481f60:	e1530005 	cmp	r3, r5
  481f64:	0a000056 	beq	4820c4 <_ZNK22RandomEncounterManager5debugEv+0x1d0>
  481f68:	e5951050 	ldr	r1, [r5, #80]
  481f6c:	e1a00006 	mov	r0, r6
  481f70:	e5952030 	ldr	r2, [r5, #48]
  481f74:	eb120be3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481f78:	e5955014 	ldr	r5, [r5, #20]
  481f7c:	e3550000 	cmp	r5, #0	; 0x0
  481f80:	1afffff1 	bne	481f4c <_ZNK22RandomEncounterManager5debugEv+0x58>
  481f84:	e59f0158 	ldr	r0, [pc, #344]	; 4820e4 <_ZNK22RandomEncounterManager5debugEv+0x1f0>
  481f88:	e08f0000 	add	r0, pc, r0
  481f8c:	eb120bdd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481f90:	e5943008 	ldr	r3, [r4, #8]
  481f94:	e3530000 	cmp	r3, #0	; 0x0
  481f98:	da000047 	ble	4820bc <_ZNK22RandomEncounterManager5debugEv+0x1c8>
  481f9c:	e59f3144 	ldr	r3, [pc, #324]	; 4820e8 <_ZNK22RandomEncounterManager5debugEv+0x1f4>
  481fa0:	e3a05000 	mov	r5, #0	; 0x0
  481fa4:	e1a06005 	mov	r6, r5
  481fa8:	e59fb13c 	ldr	fp, [pc, #316]	; 4820ec <_ZNK22RandomEncounterManager5debugEv+0x1f8>
  481fac:	e08f3003 	add	r3, pc, r3
  481fb0:	e58d3008 	str	r3, [sp, #8]
  481fb4:	e59f3134 	ldr	r3, [pc, #308]	; 4820f0 <_ZNK22RandomEncounterManager5debugEv+0x1fc>
  481fb8:	e59f9134 	ldr	r9, [pc, #308]	; 4820f4 <_ZNK22RandomEncounterManager5debugEv+0x200>
  481fbc:	e08f3003 	add	r3, pc, r3
  481fc0:	e58d300c 	str	r3, [sp, #12]
  481fc4:	e59f312c 	ldr	r3, [pc, #300]	; 4820f8 <_ZNK22RandomEncounterManager5debugEv+0x204>
  481fc8:	e58d3010 	str	r3, [sp, #16]
  481fcc:	e59f3128 	ldr	r3, [pc, #296]	; 4820fc <_ZNK22RandomEncounterManager5debugEv+0x208>
  481fd0:	e58d3014 	str	r3, [sp, #20]
  481fd4:	ea00000c 	b	48200c <_ZNK22RandomEncounterManager5debugEv+0x118>
  481fd8:	e592101c 	ldr	r1, [r2, #28]
  481fdc:	e2866001 	add	r6, r6, #1	; 0x1
  481fe0:	e7970009 	ldr	r0, [r7, r9]
  481fe4:	e2855020 	add	r5, r5, #32	; 0x20
  481fe8:	eb036408 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  481fec:	e1a0100a 	mov	r1, sl
  481ff0:	e1a02008 	mov	r2, r8
  481ff4:	e1a03000 	mov	r3, r0
  481ff8:	e59d0008 	ldr	r0, [sp, #8]
  481ffc:	eb120bc1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482000:	e5943008 	ldr	r3, [r4, #8]
  482004:	e1530006 	cmp	r3, r6
  482008:	da00002b 	ble	4820bc <_ZNK22RandomEncounterManager5debugEv+0x1c8>
  48200c:	e5943028 	ldr	r3, [r4, #40]
  482010:	e3530000 	cmp	r3, #0	; 0x0
  482014:	0a000025 	beq	4820b0 <_ZNK22RandomEncounterManager5debugEv+0x1bc>
  482018:	e5942014 	ldr	r2, [r4, #20]
  48201c:	e593101c 	ldr	r1, [r3, #28]
  482020:	e0822005 	add	r2, r2, r5
  482024:	e592301c 	ldr	r3, [r2, #28]
  482028:	e1510003 	cmp	r1, r3
  48202c:	0a00001d 	beq	4820a8 <_ZNK22RandomEncounterManager5debugEv+0x1b4>
  482030:	e797300b 	ldr	r3, [r7, fp]
  482034:	e592a018 	ldr	sl, [r2, #24]
  482038:	e5928014 	ldr	r8, [r2, #20]
  48203c:	e5931000 	ldr	r1, [r3]
  482040:	e3110001 	tst	r1, #1	; 0x1
  482044:	1affffe3 	bne	481fd8 <_ZNK22RandomEncounterManager5debugEv+0xe4>
  482048:	e1a00003 	mov	r0, r3
  48204c:	e58d3000 	str	r3, [sp]
  482050:	ebfbbb98 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  482054:	e59d3000 	ldr	r3, [sp]
  482058:	e3500000 	cmp	r0, #0	; 0x0
  48205c:	0a00000e 	beq	48209c <_ZNK22RandomEncounterManager5debugEv+0x1a8>
  482060:	e7972009 	ldr	r2, [r7, r9]
  482064:	e58d3000 	str	r3, [sp]
  482068:	e1a00002 	mov	r0, r2
  48206c:	e58d2004 	str	r2, [sp, #4]
  482070:	eb033c5a 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  482074:	e59d3000 	ldr	r3, [sp]
  482078:	e1a00003 	mov	r0, r3
  48207c:	ebfbbc3b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  482080:	e59d3010 	ldr	r3, [sp, #16]
  482084:	e59d2004 	ldr	r2, [sp, #4]
  482088:	e7971003 	ldr	r1, [r7, r3]
  48208c:	e1a00002 	mov	r0, r2
  482090:	e59d3014 	ldr	r3, [sp, #20]
  482094:	e7972003 	ldr	r2, [r7, r3]
  482098:	ebfbba60 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  48209c:	e5942014 	ldr	r2, [r4, #20]
  4820a0:	e0822005 	add	r2, r2, r5
  4820a4:	eaffffcb 	b	481fd8 <_ZNK22RandomEncounterManager5debugEv+0xe4>
  4820a8:	e59d000c 	ldr	r0, [sp, #12]
  4820ac:	eb120b95 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4820b0:	e5942014 	ldr	r2, [r4, #20]
  4820b4:	e0822005 	add	r2, r2, r5
  4820b8:	eaffffdc 	b	482030 <_ZNK22RandomEncounterManager5debugEv+0x13c>
  4820bc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4820c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4820c4:	e1a00008 	mov	r0, r8
  4820c8:	eb120b8e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4820cc:	eaffffa5 	b	481f68 <_ZNK22RandomEncounterManager5debugEv+0x74>
  4820d0:	008b6c7c 	.word	0x008b6c7c
  4820d4:	00a03590 	.word	0x00a03590
  4820d8:	00003600 	.word	0x00003600
  4820dc:	008b6c68 	.word	0x008b6c68
  4820e0:	00952300 	.word	0x00952300
  4820e4:	008b6c30 	.word	0x008b6c30
  4820e8:	008b6c28 	.word	0x008b6c28
  4820ec:	00001684 	.word	0x00001684
  4820f0:	0095227c 	.word	0x0095227c
  4820f4:	00000e9c 	.word	0x00000e9c
  4820f8:	00004830 	.word	0x00004830
  4820fc:	00001838 	.word	0x00001838
