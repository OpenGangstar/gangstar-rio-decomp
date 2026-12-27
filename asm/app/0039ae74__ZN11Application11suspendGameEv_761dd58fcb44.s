/* _ZN11Application11suspendGameEv
 * Application::suspendGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13087
 * Address: 0x0039ae74  Size: 0xedc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 13087
 * Status: analysis listing
 */

0039ae74 <_ZN11Application11suspendGameEv>:
  39ae74:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39ae78:	e59f4e54 	ldr	r4, [pc, #3668]	; 39bcd4 <_ZN11Application11suspendGameEv+0xe60>
  39ae7c:	e59f3e54 	ldr	r3, [pc, #3668]	; 39bcd8 <_ZN11Application11suspendGameEv+0xe64>
  39ae80:	e24ddfc5 	sub	sp, sp, #788	; 0x314
  39ae84:	e08f4004 	add	r4, pc, r4
  39ae88:	e1a05000 	mov	r5, r0
  39ae8c:	e7943003 	ldr	r3, [r4, r3]
  39ae90:	e5d33000 	ldrb	r3, [r3]
  39ae94:	e3530000 	cmp	r3, #0	; 0x0
  39ae98:	0a000001 	beq	39aea4 <_ZN11Application11suspendGameEv+0x30>
  39ae9c:	e28ddfc5 	add	sp, sp, #788	; 0x314
  39aea0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39aea4:	ebffd75d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39aea8:	eb06ee97 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  39aeac:	ebffd75b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39aeb0:	eb0700b8 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  39aeb4:	ebffd759 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39aeb8:	eb06ee93 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  39aebc:	e3500000 	cmp	r0, #0	; 0x0
  39aec0:	0a00032c 	beq	39bb78 <_ZN11Application11suspendGameEv+0xd04>
  39aec4:	ebffd755 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39aec8:	eb06e924 	bl	555360 <_ZN13ScriptManager5pauseEv>
  39aecc:	ebffd797 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  39aed0:	eb0698ff 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  39aed4:	e59f3e00 	ldr	r3, [pc, #3584]	; 39bcdc <_ZN11Application11suspendGameEv+0xe68>
  39aed8:	e7943003 	ldr	r3, [r4, r3]
  39aedc:	e5933000 	ldr	r3, [r3]
  39aee0:	e3530000 	cmp	r3, #0	; 0x0
  39aee4:	0a000005 	beq	39af00 <_ZN11Application11suspendGameEv+0x8c>
  39aee8:	e1a00003 	mov	r0, r3
  39aeec:	e5933000 	ldr	r3, [r3]
  39aef0:	e1a0e00f 	mov	lr, pc
  39aef4:	e593f184 	ldr	pc, [r3, #388]
  39aef8:	e3500000 	cmp	r0, #0	; 0x0
  39aefc:	1a00030f 	bne	39bb40 <_ZN11Application11suspendGameEv+0xccc>
  39af00:	e59f2dd8 	ldr	r2, [pc, #3544]	; 39bce0 <_ZN11Application11suspendGameEv+0xe6c>
  39af04:	e3073b28 	movw	r3, #31528	; 0x7b28
  39af08:	e3403001 	movt	r3, #1	; 0x1
  39af0c:	e3a07001 	mov	r7, #1	; 0x1
  39af10:	e3a08000 	mov	r8, #0	; 0x0
  39af14:	e7940002 	ldr	r0, [r4, r2]
  39af18:	e59f2dc4 	ldr	r2, [pc, #3524]	; 39bce4 <_ZN11Application11suspendGameEv+0xe70>
  39af1c:	e5808000 	str	r8, [r0]
  39af20:	e7941002 	ldr	r1, [r4, r2]
  39af24:	e59f2dbc 	ldr	r2, [pc, #3516]	; 39bce8 <_ZN11Application11suspendGameEv+0xe74>
  39af28:	e5c17000 	strb	r7, [r1]
  39af2c:	e7942002 	ldr	r2, [r4, r2]
  39af30:	e5c27000 	strb	r7, [r2]
  39af34:	e7953003 	ldr	r3, [r5, r3]
  39af38:	e1530008 	cmp	r3, r8
  39af3c:	0a00001f 	beq	39afc0 <_ZN11Application11suspendGameEv+0x14c>
  39af40:	e3073abc 	movw	r3, #31420	; 0x7abc
  39af44:	e1a01007 	mov	r1, r7
  39af48:	e3403001 	movt	r3, #1	; 0x1
  39af4c:	e1a00005 	mov	r0, r5
  39af50:	e7953003 	ldr	r3, [r5, r3]
  39af54:	e5936008 	ldr	r6, [r3, #8]
  39af58:	ebff6825 	bl	374ff4 <_ZN3glf3App7PrepareEi>
  39af5c:	e1a01008 	mov	r1, r8
  39af60:	e7c71018 	bfi	r1, r8, #0, #8
  39af64:	e1a00006 	mov	r0, r6
  39af68:	e7cf1418 	bfi	r1, r8, #8, #8
  39af6c:	e5963000 	ldr	r3, [r6]
  39af70:	e7d71818 	bfi	r1, r8, #16, #8
  39af74:	e3c114ff 	bic	r1, r1, #-16777216	; 0xff000000
  39af78:	e1a0e00f 	mov	lr, pc
  39af7c:	e593f0c0 	ldr	pc, [r3, #192]
  39af80:	e5963000 	ldr	r3, [r6]
  39af84:	e1a00006 	mov	r0, r6
  39af88:	e1a0e00f 	mov	lr, pc
  39af8c:	e593f00c 	ldr	pc, [r3, #12]
  39af90:	e3a01007 	mov	r1, #7	; 0x7
  39af94:	e1a00006 	mov	r0, r6
  39af98:	e5963000 	ldr	r3, [r6]
  39af9c:	e1a0e00f 	mov	lr, pc
  39afa0:	e593f08c 	ldr	pc, [r3, #140]
  39afa4:	e1a00006 	mov	r0, r6
  39afa8:	e5963000 	ldr	r3, [r6]
  39afac:	e1a0e00f 	mov	lr, pc
  39afb0:	e593f010 	ldr	pc, [r3, #16]
  39afb4:	e1a00005 	mov	r0, r5
  39afb8:	e1a01007 	mov	r1, r7
  39afbc:	ebff680f 	bl	375000 <_ZN3glf3App7PresentEi>
  39afc0:	e28d301c 	add	r3, sp, #28	; 0x1c
  39afc4:	e58d3008 	str	r3, [sp, #8]
  39afc8:	e59f3d1c 	ldr	r3, [pc, #3356]	; 39bcec <_ZN11Application11suspendGameEv+0xe78>
  39afcc:	e3a02000 	mov	r2, #0	; 0x0
  39afd0:	e7943003 	ldr	r3, [r4, r3]
  39afd4:	e5c32000 	strb	r2, [r3]
  39afd8:	eb225710 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39afdc:	e30233d4 	movw	r3, #9172	; 0x23d4
  39afe0:	e58d3304 	str	r3, [sp, #772]
  39afe4:	e59f3d04 	ldr	r3, [pc, #3332]	; 39bcf0 <_ZN11Application11suspendGameEv+0xe7c>
  39afe8:	e7943003 	ldr	r3, [r4, r3]
  39afec:	e5933000 	ldr	r3, [r3]
  39aff0:	e58d3014 	str	r3, [sp, #20]
  39aff4:	e1a06000 	mov	r6, r0
  39aff8:	e59d0008 	ldr	r0, [sp, #8]
  39affc:	eb01fd06 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  39b000:	e286c058 	add	ip, r6, #88	; 0x58
  39b004:	e596305c 	ldr	r3, [r6, #92]
  39b008:	e1a0000c 	mov	r0, ip
  39b00c:	e3530000 	cmp	r3, #0	; 0x0
  39b010:	0a000007 	beq	39b034 <_ZN11Application11suspendGameEv+0x1c0>
  39b014:	e59d1304 	ldr	r1, [sp, #772]
  39b018:	e5932010 	ldr	r2, [r3, #16]
  39b01c:	e1520001 	cmp	r2, r1
  39b020:	a1a00003 	movge	r0, r3
  39b024:	b593300c 	ldrlt	r3, [r3, #12]
  39b028:	a5933008 	ldrge	r3, [r3, #8]
  39b02c:	e3530000 	cmp	r3, #0	; 0x0
  39b030:	1afffff8 	bne	39b018 <_ZN11Application11suspendGameEv+0x1a4>
  39b034:	e15c0000 	cmp	ip, r0
  39b038:	0a000003 	beq	39b04c <_ZN11Application11suspendGameEv+0x1d8>
  39b03c:	e5903010 	ldr	r3, [r0, #16]
  39b040:	e59d2304 	ldr	r2, [sp, #772]
  39b044:	e1520003 	cmp	r2, r3
  39b048:	aa000000 	bge	39b050 <_ZN11Application11suspendGameEv+0x1dc>
  39b04c:	e1a0000c 	mov	r0, ip
  39b050:	e15c0000 	cmp	ip, r0
  39b054:	0a0002ee 	beq	39bc14 <_ZN11Application11suspendGameEv+0xda0>
  39b058:	e28d1fc1 	add	r1, sp, #772	; 0x304
  39b05c:	e2860054 	add	r0, r6, #84	; 0x54
  39b060:	eb01a8c0 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  39b064:	e28d3fa2 	add	r3, sp, #648	; 0x288
  39b068:	e58d300c 	str	r3, [sp, #12]
  39b06c:	e28d7fba 	add	r7, sp, #744	; 0x2e8
  39b070:	e3a01007 	mov	r1, #7	; 0x7
  39b074:	e28dbfae 	add	fp, sp, #696	; 0x2b8
  39b078:	e28d9faa 	add	r9, sp, #680	; 0x2a8
  39b07c:	e28dafa6 	add	sl, sp, #664	; 0x298
  39b080:	e28d5fb6 	add	r5, sp, #728	; 0x2d8
  39b084:	e5900000 	ldr	r0, [r0]
  39b088:	e58d0010 	str	r0, [sp, #16]
  39b08c:	e1a00007 	mov	r0, r7
  39b090:	eb1c0aea 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39b094:	e59f1c58 	ldr	r1, [pc, #3160]	; 39bcf4 <_ZN11Application11suspendGameEv+0xe80>
  39b098:	e1a00007 	mov	r0, r7
  39b09c:	e59d8010 	ldr	r8, [sp, #16]
  39b0a0:	e08f1001 	add	r1, pc, r1
  39b0a4:	eb1c1382 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b0a8:	e59d1304 	ldr	r1, [sp, #772]
  39b0ac:	e1a03000 	mov	r3, r0
  39b0b0:	e1a0000b 	mov	r0, fp
  39b0b4:	e58d3004 	str	r3, [sp, #4]
  39b0b8:	eb1c0b14 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b0bc:	e59d3004 	ldr	r3, [sp, #4]
  39b0c0:	e1a0100b 	mov	r1, fp
  39b0c4:	e1a00003 	mov	r0, r3
  39b0c8:	eb1c0f0e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b0cc:	e1a0000b 	mov	r0, fp
  39b0d0:	eb1c0e5b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b0d4:	e59f1c1c 	ldr	r1, [pc, #3100]	; 39bcf8 <_ZN11Application11suspendGameEv+0xe84>
  39b0d8:	e1a00007 	mov	r0, r7
  39b0dc:	e08f1001 	add	r1, pc, r1
  39b0e0:	eb1c1373 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b0e4:	e59f1c10 	ldr	r1, [pc, #3088]	; 39bcfc <_ZN11Application11suspendGameEv+0xe88>
  39b0e8:	e08f1001 	add	r1, pc, r1
  39b0ec:	e1a0b000 	mov	fp, r0
  39b0f0:	e1a00009 	mov	r0, r9
  39b0f4:	eb1c0b59 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39b0f8:	e1a01009 	mov	r1, r9
  39b0fc:	e1a0000b 	mov	r0, fp
  39b100:	eb1c0f00 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b104:	e1a00009 	mov	r0, r9
  39b108:	eb1c0e4d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b10c:	e59f1bec 	ldr	r1, [pc, #3052]	; 39bd00 <_ZN11Application11suspendGameEv+0xe8c>
  39b110:	e1a00007 	mov	r0, r7
  39b114:	e08f1001 	add	r1, pc, r1
  39b118:	eb1c1365 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b11c:	e59f1be0 	ldr	r1, [pc, #3040]	; 39bd04 <_ZN11Application11suspendGameEv+0xe90>
  39b120:	e08f1001 	add	r1, pc, r1
  39b124:	e1a09000 	mov	r9, r0
  39b128:	e1a0000a 	mov	r0, sl
  39b12c:	eb1c0b4b 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39b130:	e1a0100a 	mov	r1, sl
  39b134:	e1a00009 	mov	r0, r9
  39b138:	eb1c0ef2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b13c:	e1a0000a 	mov	r0, sl
  39b140:	eb1c0e3f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b144:	e3a01007 	mov	r1, #7	; 0x7
  39b148:	e1a00005 	mov	r0, r5
  39b14c:	eb1c0abb 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39b150:	e59f1bb0 	ldr	r1, [pc, #2992]	; 39bd08 <_ZN11Application11suspendGameEv+0xe94>
  39b154:	e1a00005 	mov	r0, r5
  39b158:	e08f1001 	add	r1, pc, r1
  39b15c:	eb1c1354 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b160:	e2861098 	add	r1, r6, #152	; 0x98
  39b164:	e1a0a000 	mov	sl, r0
  39b168:	e59d000c 	ldr	r0, [sp, #12]
  39b16c:	eb1c0c15 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  39b170:	e1a0000a 	mov	r0, sl
  39b174:	e59d100c 	ldr	r1, [sp, #12]
  39b178:	eb1c0ee2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b17c:	e59d000c 	ldr	r0, [sp, #12]
  39b180:	eb1c0e2f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b184:	e5b8a01c 	ldr	sl, [r8, #28]!
  39b188:	e15a0008 	cmp	sl, r8
  39b18c:	0a000025 	beq	39b228 <_ZN11Application11suspendGameEv+0x3b4>
  39b190:	e59a3008 	ldr	r3, [sl, #8]
  39b194:	e3530000 	cmp	r3, #0	; 0x0
  39b198:	0a00000c 	beq	39b1d0 <_ZN11Application11suspendGameEv+0x35c>
  39b19c:	e5931004 	ldr	r1, [r3, #4]
  39b1a0:	e1a00005 	mov	r0, r5
  39b1a4:	eb1c1342 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b1a8:	e28d9f9e 	add	r9, sp, #632	; 0x278
  39b1ac:	e59d1014 	ldr	r1, [sp, #20]
  39b1b0:	e1a0b000 	mov	fp, r0
  39b1b4:	e1a00009 	mov	r0, r9
  39b1b8:	eb1c0ae0 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39b1bc:	e1a0000b 	mov	r0, fp
  39b1c0:	e1a01009 	mov	r1, r9
  39b1c4:	eb1c0ecf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b1c8:	e1a00009 	mov	r0, r9
  39b1cc:	eb1c0e1c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b1d0:	e15a0008 	cmp	sl, r8
  39b1d4:	0a000013 	beq	39b228 <_ZN11Application11suspendGameEv+0x3b4>
  39b1d8:	e59aa000 	ldr	sl, [sl]
  39b1dc:	e158000a 	cmp	r8, sl
  39b1e0:	01a0a008 	moveq	sl, r8
  39b1e4:	0a00000f 	beq	39b228 <_ZN11Application11suspendGameEv+0x3b4>
  39b1e8:	e59a3008 	ldr	r3, [sl, #8]
  39b1ec:	e3530000 	cmp	r3, #0	; 0x0
  39b1f0:	0a00000c 	beq	39b228 <_ZN11Application11suspendGameEv+0x3b4>
  39b1f4:	e5931004 	ldr	r1, [r3, #4]
  39b1f8:	e1a00005 	mov	r0, r5
  39b1fc:	eb1c132c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b200:	e28d9f9a 	add	r9, sp, #616	; 0x268
  39b204:	e3a01000 	mov	r1, #0	; 0x0
  39b208:	e1a0b000 	mov	fp, r0
  39b20c:	e1a00009 	mov	r0, r9
  39b210:	eb1c0abe 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b214:	e1a0000b 	mov	r0, fp
  39b218:	e1a01009 	mov	r1, r9
  39b21c:	eb1c0eb9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b220:	e1a00009 	mov	r0, r9
  39b224:	eb1c0e06 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b228:	e158000a 	cmp	r8, sl
  39b22c:	0a000276 	beq	39bc0c <_ZN11Application11suspendGameEv+0xd98>
  39b230:	e59aa000 	ldr	sl, [sl]
  39b234:	e158000a 	cmp	r8, sl
  39b238:	0a000273 	beq	39bc0c <_ZN11Application11suspendGameEv+0xd98>
  39b23c:	e59a3008 	ldr	r3, [sl, #8]
  39b240:	e3530000 	cmp	r3, #0	; 0x0
  39b244:	0a00000c 	beq	39b27c <_ZN11Application11suspendGameEv+0x408>
  39b248:	e5931004 	ldr	r1, [r3, #4]
  39b24c:	e1a00005 	mov	r0, r5
  39b250:	eb1c1317 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b254:	e28d9f96 	add	r9, sp, #600	; 0x258
  39b258:	e3a01000 	mov	r1, #0	; 0x0
  39b25c:	e1a0b000 	mov	fp, r0
  39b260:	e1a00009 	mov	r0, r9
  39b264:	eb1c0aa9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b268:	e1a0000b 	mov	r0, fp
  39b26c:	e1a01009 	mov	r1, r9
  39b270:	eb1c0ea4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b274:	e1a00009 	mov	r0, r9
  39b278:	eb1c0df1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b27c:	e158000a 	cmp	r8, sl
  39b280:	0a00025f 	beq	39bc04 <_ZN11Application11suspendGameEv+0xd90>
  39b284:	e59aa000 	ldr	sl, [sl]
  39b288:	e158000a 	cmp	r8, sl
  39b28c:	0a00025c 	beq	39bc04 <_ZN11Application11suspendGameEv+0xd90>
  39b290:	e59a3008 	ldr	r3, [sl, #8]
  39b294:	e3530000 	cmp	r3, #0	; 0x0
  39b298:	0a00000c 	beq	39b2d0 <_ZN11Application11suspendGameEv+0x45c>
  39b29c:	e5931004 	ldr	r1, [r3, #4]
  39b2a0:	e1a00005 	mov	r0, r5
  39b2a4:	eb1c1302 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b2a8:	e28d9f92 	add	r9, sp, #584	; 0x248
  39b2ac:	e3a01000 	mov	r1, #0	; 0x0
  39b2b0:	e1a0b000 	mov	fp, r0
  39b2b4:	e1a00009 	mov	r0, r9
  39b2b8:	eb1c0a94 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b2bc:	e1a0000b 	mov	r0, fp
  39b2c0:	e1a01009 	mov	r1, r9
  39b2c4:	eb1c0e8f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b2c8:	e1a00009 	mov	r0, r9
  39b2cc:	eb1c0ddc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b2d0:	e158000a 	cmp	r8, sl
  39b2d4:	0a000248 	beq	39bbfc <_ZN11Application11suspendGameEv+0xd88>
  39b2d8:	e59aa000 	ldr	sl, [sl]
  39b2dc:	e158000a 	cmp	r8, sl
  39b2e0:	0a000245 	beq	39bbfc <_ZN11Application11suspendGameEv+0xd88>
  39b2e4:	e59a3008 	ldr	r3, [sl, #8]
  39b2e8:	e3530000 	cmp	r3, #0	; 0x0
  39b2ec:	0a00000c 	beq	39b324 <_ZN11Application11suspendGameEv+0x4b0>
  39b2f0:	e5931004 	ldr	r1, [r3, #4]
  39b2f4:	e1a00005 	mov	r0, r5
  39b2f8:	eb1c12ed 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b2fc:	e28d9f8e 	add	r9, sp, #568	; 0x238
  39b300:	e3a01000 	mov	r1, #0	; 0x0
  39b304:	e1a0b000 	mov	fp, r0
  39b308:	e1a00009 	mov	r0, r9
  39b30c:	eb1c0a7f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b310:	e1a0000b 	mov	r0, fp
  39b314:	e1a01009 	mov	r1, r9
  39b318:	eb1c0e7a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b31c:	e1a00009 	mov	r0, r9
  39b320:	eb1c0dc7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b324:	e158000a 	cmp	r8, sl
  39b328:	0a000231 	beq	39bbf4 <_ZN11Application11suspendGameEv+0xd80>
  39b32c:	e59aa000 	ldr	sl, [sl]
  39b330:	e158000a 	cmp	r8, sl
  39b334:	0a00022e 	beq	39bbf4 <_ZN11Application11suspendGameEv+0xd80>
  39b338:	e59a3008 	ldr	r3, [sl, #8]
  39b33c:	e3530000 	cmp	r3, #0	; 0x0
  39b340:	0a00000c 	beq	39b378 <_ZN11Application11suspendGameEv+0x504>
  39b344:	e5931004 	ldr	r1, [r3, #4]
  39b348:	e1a00005 	mov	r0, r5
  39b34c:	eb1c12d8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b350:	e28d9f8a 	add	r9, sp, #552	; 0x228
  39b354:	e3a01000 	mov	r1, #0	; 0x0
  39b358:	e1a0b000 	mov	fp, r0
  39b35c:	e1a00009 	mov	r0, r9
  39b360:	eb1c0a6a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b364:	e1a0000b 	mov	r0, fp
  39b368:	e1a01009 	mov	r1, r9
  39b36c:	eb1c0e65 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b370:	e1a00009 	mov	r0, r9
  39b374:	eb1c0db2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b378:	e158000a 	cmp	r8, sl
  39b37c:	0a00021a 	beq	39bbec <_ZN11Application11suspendGameEv+0xd78>
  39b380:	e59aa000 	ldr	sl, [sl]
  39b384:	e158000a 	cmp	r8, sl
  39b388:	0a000217 	beq	39bbec <_ZN11Application11suspendGameEv+0xd78>
  39b38c:	e59a3008 	ldr	r3, [sl, #8]
  39b390:	e3530000 	cmp	r3, #0	; 0x0
  39b394:	0a00000c 	beq	39b3cc <_ZN11Application11suspendGameEv+0x558>
  39b398:	e5931004 	ldr	r1, [r3, #4]
  39b39c:	e1a00005 	mov	r0, r5
  39b3a0:	eb1c12c3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b3a4:	e28d9f86 	add	r9, sp, #536	; 0x218
  39b3a8:	e3a01000 	mov	r1, #0	; 0x0
  39b3ac:	e1a0b000 	mov	fp, r0
  39b3b0:	e1a00009 	mov	r0, r9
  39b3b4:	eb1c0a55 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b3b8:	e1a0000b 	mov	r0, fp
  39b3bc:	e1a01009 	mov	r1, r9
  39b3c0:	eb1c0e50 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b3c4:	e1a00009 	mov	r0, r9
  39b3c8:	eb1c0d9d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b3cc:	e158000a 	cmp	r8, sl
  39b3d0:	0a000203 	beq	39bbe4 <_ZN11Application11suspendGameEv+0xd70>
  39b3d4:	e59aa000 	ldr	sl, [sl]
  39b3d8:	e158000a 	cmp	r8, sl
  39b3dc:	0a000200 	beq	39bbe4 <_ZN11Application11suspendGameEv+0xd70>
  39b3e0:	e59a3008 	ldr	r3, [sl, #8]
  39b3e4:	e3530000 	cmp	r3, #0	; 0x0
  39b3e8:	0a00000c 	beq	39b420 <_ZN11Application11suspendGameEv+0x5ac>
  39b3ec:	e5931004 	ldr	r1, [r3, #4]
  39b3f0:	e1a00005 	mov	r0, r5
  39b3f4:	eb1c12ae 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b3f8:	e28d9f82 	add	r9, sp, #520	; 0x208
  39b3fc:	e3a01000 	mov	r1, #0	; 0x0
  39b400:	e1a0b000 	mov	fp, r0
  39b404:	e1a00009 	mov	r0, r9
  39b408:	eb1c0a40 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b40c:	e1a0000b 	mov	r0, fp
  39b410:	e1a01009 	mov	r1, r9
  39b414:	eb1c0e3b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b418:	e1a00009 	mov	r0, r9
  39b41c:	eb1c0d88 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b420:	e158000a 	cmp	r8, sl
  39b424:	0a0001ec 	beq	39bbdc <_ZN11Application11suspendGameEv+0xd68>
  39b428:	e59aa000 	ldr	sl, [sl]
  39b42c:	e158000a 	cmp	r8, sl
  39b430:	0a0001e9 	beq	39bbdc <_ZN11Application11suspendGameEv+0xd68>
  39b434:	e59a3008 	ldr	r3, [sl, #8]
  39b438:	e3530000 	cmp	r3, #0	; 0x0
  39b43c:	0a00000c 	beq	39b474 <_ZN11Application11suspendGameEv+0x600>
  39b440:	e5931004 	ldr	r1, [r3, #4]
  39b444:	e1a00005 	mov	r0, r5
  39b448:	eb1c1299 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b44c:	e28d9f7e 	add	r9, sp, #504	; 0x1f8
  39b450:	e3a01000 	mov	r1, #0	; 0x0
  39b454:	e1a0b000 	mov	fp, r0
  39b458:	e1a00009 	mov	r0, r9
  39b45c:	eb1c0a2b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b460:	e1a0000b 	mov	r0, fp
  39b464:	e1a01009 	mov	r1, r9
  39b468:	eb1c0e26 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b46c:	e1a00009 	mov	r0, r9
  39b470:	eb1c0d73 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b474:	e158000a 	cmp	r8, sl
  39b478:	0a0001d5 	beq	39bbd4 <_ZN11Application11suspendGameEv+0xd60>
  39b47c:	e59aa000 	ldr	sl, [sl]
  39b480:	e158000a 	cmp	r8, sl
  39b484:	0a0001d2 	beq	39bbd4 <_ZN11Application11suspendGameEv+0xd60>
  39b488:	e59a3008 	ldr	r3, [sl, #8]
  39b48c:	e3530000 	cmp	r3, #0	; 0x0
  39b490:	0a00000c 	beq	39b4c8 <_ZN11Application11suspendGameEv+0x654>
  39b494:	e5931004 	ldr	r1, [r3, #4]
  39b498:	e1a00005 	mov	r0, r5
  39b49c:	eb1c1284 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b4a0:	e28d9f7a 	add	r9, sp, #488	; 0x1e8
  39b4a4:	e3a01000 	mov	r1, #0	; 0x0
  39b4a8:	e1a0b000 	mov	fp, r0
  39b4ac:	e1a00009 	mov	r0, r9
  39b4b0:	eb1c0a16 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b4b4:	e1a0000b 	mov	r0, fp
  39b4b8:	e1a01009 	mov	r1, r9
  39b4bc:	eb1c0e11 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b4c0:	e1a00009 	mov	r0, r9
  39b4c4:	eb1c0d5e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b4c8:	e158000a 	cmp	r8, sl
  39b4cc:	0a0001be 	beq	39bbcc <_ZN11Application11suspendGameEv+0xd58>
  39b4d0:	e59aa000 	ldr	sl, [sl]
  39b4d4:	e158000a 	cmp	r8, sl
  39b4d8:	0a0001bb 	beq	39bbcc <_ZN11Application11suspendGameEv+0xd58>
  39b4dc:	e59a3008 	ldr	r3, [sl, #8]
  39b4e0:	e3530000 	cmp	r3, #0	; 0x0
  39b4e4:	0a00000c 	beq	39b51c <_ZN11Application11suspendGameEv+0x6a8>
  39b4e8:	e5931004 	ldr	r1, [r3, #4]
  39b4ec:	e1a00005 	mov	r0, r5
  39b4f0:	eb1c126f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b4f4:	e28d9f76 	add	r9, sp, #472	; 0x1d8
  39b4f8:	e3a01000 	mov	r1, #0	; 0x0
  39b4fc:	e1a0b000 	mov	fp, r0
  39b500:	e1a00009 	mov	r0, r9
  39b504:	eb1c0a01 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b508:	e1a0000b 	mov	r0, fp
  39b50c:	e1a01009 	mov	r1, r9
  39b510:	eb1c0dfc 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b514:	e1a00009 	mov	r0, r9
  39b518:	eb1c0d49 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b51c:	e158000a 	cmp	r8, sl
  39b520:	0a0001a7 	beq	39bbc4 <_ZN11Application11suspendGameEv+0xd50>
  39b524:	e59aa000 	ldr	sl, [sl]
  39b528:	e158000a 	cmp	r8, sl
  39b52c:	0a0001a4 	beq	39bbc4 <_ZN11Application11suspendGameEv+0xd50>
  39b530:	e59a3008 	ldr	r3, [sl, #8]
  39b534:	e3530000 	cmp	r3, #0	; 0x0
  39b538:	0a00000c 	beq	39b570 <_ZN11Application11suspendGameEv+0x6fc>
  39b53c:	e5931004 	ldr	r1, [r3, #4]
  39b540:	e1a00005 	mov	r0, r5
  39b544:	eb1c125a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b548:	e28d9f72 	add	r9, sp, #456	; 0x1c8
  39b54c:	e3a01000 	mov	r1, #0	; 0x0
  39b550:	e1a0b000 	mov	fp, r0
  39b554:	e1a00009 	mov	r0, r9
  39b558:	eb1c09ec 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b55c:	e1a0000b 	mov	r0, fp
  39b560:	e1a01009 	mov	r1, r9
  39b564:	eb1c0de7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b568:	e1a00009 	mov	r0, r9
  39b56c:	eb1c0d34 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b570:	e158000a 	cmp	r8, sl
  39b574:	0a000190 	beq	39bbbc <_ZN11Application11suspendGameEv+0xd48>
  39b578:	e59aa000 	ldr	sl, [sl]
  39b57c:	e158000a 	cmp	r8, sl
  39b580:	0a00018d 	beq	39bbbc <_ZN11Application11suspendGameEv+0xd48>
  39b584:	e59a3008 	ldr	r3, [sl, #8]
  39b588:	e3530000 	cmp	r3, #0	; 0x0
  39b58c:	0a00000c 	beq	39b5c4 <_ZN11Application11suspendGameEv+0x750>
  39b590:	e5931004 	ldr	r1, [r3, #4]
  39b594:	e1a00005 	mov	r0, r5
  39b598:	eb1c1245 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b59c:	e28d9f6e 	add	r9, sp, #440	; 0x1b8
  39b5a0:	e3a01000 	mov	r1, #0	; 0x0
  39b5a4:	e1a0b000 	mov	fp, r0
  39b5a8:	e1a00009 	mov	r0, r9
  39b5ac:	eb1c09d7 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b5b0:	e1a0000b 	mov	r0, fp
  39b5b4:	e1a01009 	mov	r1, r9
  39b5b8:	eb1c0dd2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b5bc:	e1a00009 	mov	r0, r9
  39b5c0:	eb1c0d1f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b5c4:	e158000a 	cmp	r8, sl
  39b5c8:	0a000179 	beq	39bbb4 <_ZN11Application11suspendGameEv+0xd40>
  39b5cc:	e59aa000 	ldr	sl, [sl]
  39b5d0:	e158000a 	cmp	r8, sl
  39b5d4:	0a000176 	beq	39bbb4 <_ZN11Application11suspendGameEv+0xd40>
  39b5d8:	e59a3008 	ldr	r3, [sl, #8]
  39b5dc:	e3530000 	cmp	r3, #0	; 0x0
  39b5e0:	0a00000c 	beq	39b618 <_ZN11Application11suspendGameEv+0x7a4>
  39b5e4:	e5931004 	ldr	r1, [r3, #4]
  39b5e8:	e1a00005 	mov	r0, r5
  39b5ec:	eb1c1230 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b5f0:	e28d9f6a 	add	r9, sp, #424	; 0x1a8
  39b5f4:	e3a01000 	mov	r1, #0	; 0x0
  39b5f8:	e1a0b000 	mov	fp, r0
  39b5fc:	e1a00009 	mov	r0, r9
  39b600:	eb1c09c2 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b604:	e1a0000b 	mov	r0, fp
  39b608:	e1a01009 	mov	r1, r9
  39b60c:	eb1c0dbd 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b610:	e1a00009 	mov	r0, r9
  39b614:	eb1c0d0a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b618:	e158000a 	cmp	r8, sl
  39b61c:	0a000162 	beq	39bbac <_ZN11Application11suspendGameEv+0xd38>
  39b620:	e59aa000 	ldr	sl, [sl]
  39b624:	e158000a 	cmp	r8, sl
  39b628:	0a00015f 	beq	39bbac <_ZN11Application11suspendGameEv+0xd38>
  39b62c:	e59a3008 	ldr	r3, [sl, #8]
  39b630:	e3530000 	cmp	r3, #0	; 0x0
  39b634:	0a00000c 	beq	39b66c <_ZN11Application11suspendGameEv+0x7f8>
  39b638:	e5931004 	ldr	r1, [r3, #4]
  39b63c:	e1a00005 	mov	r0, r5
  39b640:	eb1c121b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b644:	e28d9f66 	add	r9, sp, #408	; 0x198
  39b648:	e3a01000 	mov	r1, #0	; 0x0
  39b64c:	e1a0b000 	mov	fp, r0
  39b650:	e1a00009 	mov	r0, r9
  39b654:	eb1c09ad 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b658:	e1a0000b 	mov	r0, fp
  39b65c:	e1a01009 	mov	r1, r9
  39b660:	eb1c0da8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b664:	e1a00009 	mov	r0, r9
  39b668:	eb1c0cf5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b66c:	e158000a 	cmp	r8, sl
  39b670:	0a00014b 	beq	39bba4 <_ZN11Application11suspendGameEv+0xd30>
  39b674:	e59aa000 	ldr	sl, [sl]
  39b678:	e158000a 	cmp	r8, sl
  39b67c:	0a000148 	beq	39bba4 <_ZN11Application11suspendGameEv+0xd30>
  39b680:	e59a3008 	ldr	r3, [sl, #8]
  39b684:	e3530000 	cmp	r3, #0	; 0x0
  39b688:	0a00000c 	beq	39b6c0 <_ZN11Application11suspendGameEv+0x84c>
  39b68c:	e5931004 	ldr	r1, [r3, #4]
  39b690:	e1a00005 	mov	r0, r5
  39b694:	eb1c1206 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b698:	e28d9f62 	add	r9, sp, #392	; 0x188
  39b69c:	e3a01000 	mov	r1, #0	; 0x0
  39b6a0:	e1a0b000 	mov	fp, r0
  39b6a4:	e1a00009 	mov	r0, r9
  39b6a8:	eb1c0998 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b6ac:	e1a0000b 	mov	r0, fp
  39b6b0:	e1a01009 	mov	r1, r9
  39b6b4:	eb1c0d93 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b6b8:	e1a00009 	mov	r0, r9
  39b6bc:	eb1c0ce0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b6c0:	e158000a 	cmp	r8, sl
  39b6c4:	0a000134 	beq	39bb9c <_ZN11Application11suspendGameEv+0xd28>
  39b6c8:	e59aa000 	ldr	sl, [sl]
  39b6cc:	e158000a 	cmp	r8, sl
  39b6d0:	0a000131 	beq	39bb9c <_ZN11Application11suspendGameEv+0xd28>
  39b6d4:	e59a3008 	ldr	r3, [sl, #8]
  39b6d8:	e3530000 	cmp	r3, #0	; 0x0
  39b6dc:	0a00000c 	beq	39b714 <_ZN11Application11suspendGameEv+0x8a0>
  39b6e0:	e5931004 	ldr	r1, [r3, #4]
  39b6e4:	e1a00005 	mov	r0, r5
  39b6e8:	eb1c11f1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b6ec:	e28d9f5e 	add	r9, sp, #376	; 0x178
  39b6f0:	e3a01000 	mov	r1, #0	; 0x0
  39b6f4:	e1a0b000 	mov	fp, r0
  39b6f8:	e1a00009 	mov	r0, r9
  39b6fc:	eb1c0983 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b700:	e1a0000b 	mov	r0, fp
  39b704:	e1a01009 	mov	r1, r9
  39b708:	eb1c0d7e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b70c:	e1a00009 	mov	r0, r9
  39b710:	eb1c0ccb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b714:	e158000a 	cmp	r8, sl
  39b718:	0a00011d 	beq	39bb94 <_ZN11Application11suspendGameEv+0xd20>
  39b71c:	e59aa000 	ldr	sl, [sl]
  39b720:	e158000a 	cmp	r8, sl
  39b724:	0a00011a 	beq	39bb94 <_ZN11Application11suspendGameEv+0xd20>
  39b728:	e59a3008 	ldr	r3, [sl, #8]
  39b72c:	e3530000 	cmp	r3, #0	; 0x0
  39b730:	0a00000c 	beq	39b768 <_ZN11Application11suspendGameEv+0x8f4>
  39b734:	e5931004 	ldr	r1, [r3, #4]
  39b738:	e1a00005 	mov	r0, r5
  39b73c:	eb1c11dc 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b740:	e28d9f5a 	add	r9, sp, #360	; 0x168
  39b744:	e3a01000 	mov	r1, #0	; 0x0
  39b748:	e1a0b000 	mov	fp, r0
  39b74c:	e1a00009 	mov	r0, r9
  39b750:	eb1c096e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b754:	e1a0000b 	mov	r0, fp
  39b758:	e1a01009 	mov	r1, r9
  39b75c:	eb1c0d69 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b760:	e1a00009 	mov	r0, r9
  39b764:	eb1c0cb6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b768:	e158000a 	cmp	r8, sl
  39b76c:	0a000106 	beq	39bb8c <_ZN11Application11suspendGameEv+0xd18>
  39b770:	e59aa000 	ldr	sl, [sl]
  39b774:	e158000a 	cmp	r8, sl
  39b778:	0a000103 	beq	39bb8c <_ZN11Application11suspendGameEv+0xd18>
  39b77c:	e59a3008 	ldr	r3, [sl, #8]
  39b780:	e3530000 	cmp	r3, #0	; 0x0
  39b784:	0a00000c 	beq	39b7bc <_ZN11Application11suspendGameEv+0x948>
  39b788:	e5931004 	ldr	r1, [r3, #4]
  39b78c:	e1a00005 	mov	r0, r5
  39b790:	eb1c11c7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b794:	e28d9f56 	add	r9, sp, #344	; 0x158
  39b798:	e3a01000 	mov	r1, #0	; 0x0
  39b79c:	e1a0b000 	mov	fp, r0
  39b7a0:	e1a00009 	mov	r0, r9
  39b7a4:	eb1c0959 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b7a8:	e1a0000b 	mov	r0, fp
  39b7ac:	e1a01009 	mov	r1, r9
  39b7b0:	eb1c0d54 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b7b4:	e1a00009 	mov	r0, r9
  39b7b8:	eb1c0ca1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b7bc:	e158000a 	cmp	r8, sl
  39b7c0:	0a000012 	beq	39b810 <_ZN11Application11suspendGameEv+0x99c>
  39b7c4:	e59a3000 	ldr	r3, [sl]
  39b7c8:	e1580003 	cmp	r8, r3
  39b7cc:	0a00000f 	beq	39b810 <_ZN11Application11suspendGameEv+0x99c>
  39b7d0:	e5933008 	ldr	r3, [r3, #8]
  39b7d4:	e3530000 	cmp	r3, #0	; 0x0
  39b7d8:	0a00000c 	beq	39b810 <_ZN11Application11suspendGameEv+0x99c>
  39b7dc:	e5931004 	ldr	r1, [r3, #4]
  39b7e0:	e1a00005 	mov	r0, r5
  39b7e4:	eb1c11b2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b7e8:	e28d8f52 	add	r8, sp, #328	; 0x148
  39b7ec:	e3a01000 	mov	r1, #0	; 0x0
  39b7f0:	e1a0a000 	mov	sl, r0
  39b7f4:	e1a00008 	mov	r0, r8
  39b7f8:	eb1c0944 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b7fc:	e1a0000a 	mov	r0, sl
  39b800:	e1a01008 	mov	r1, r8
  39b804:	eb1c0d3f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b808:	e1a00008 	mov	r0, r8
  39b80c:	eb1c0c8c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b810:	e59f14f4 	ldr	r1, [pc, #1268]	; 39bd0c <_ZN11Application11suspendGameEv+0xe98>
  39b814:	e1a00007 	mov	r0, r7
  39b818:	e3a08000 	mov	r8, #0	; 0x0
  39b81c:	e08f1001 	add	r1, pc, r1
  39b820:	eb1c11a3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b824:	e1a01005 	mov	r1, r5
  39b828:	eb1c0d36 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b82c:	e59d3008 	ldr	r3, [sp, #8]
  39b830:	e1a01007 	mov	r1, r7
  39b834:	e2830008 	add	r0, r3, #8	; 0x8
  39b838:	eb1c2c89 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39b83c:	e3a0000c 	mov	r0, #12	; 0xc
  39b840:	ebffc385 	bl	38c65c <_Znwj>
  39b844:	e59f24c4 	ldr	r2, [pc, #1220]	; 39bd10 <_ZN11Application11suspendGameEv+0xe9c>
  39b848:	e59f14c4 	ldr	r1, [pc, #1220]	; 39bd14 <_ZN11Application11suspendGameEv+0xea0>
  39b84c:	e7942002 	ldr	r2, [r4, r2]
  39b850:	e08f1001 	add	r1, pc, r1
  39b854:	e282200c 	add	r2, r2, #12	; 0xc
  39b858:	e1a03000 	mov	r3, r0
  39b85c:	e59d0010 	ldr	r0, [sp, #16]
  39b860:	e5838000 	str	r8, [r3]
  39b864:	e5838004 	str	r8, [r3, #4]
  39b868:	e5832008 	str	r2, [r3, #8]
  39b86c:	e58d3300 	str	r3, [sp, #768]
  39b870:	eb1b4cae 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  39b874:	e59f149c 	ldr	r1, [pc, #1180]	; 39bd18 <_ZN11Application11suspendGameEv+0xea4>
  39b878:	e08f1001 	add	r1, pc, r1
  39b87c:	e590a004 	ldr	sl, [r0, #4]
  39b880:	e1a0000a 	mov	r0, sl
  39b884:	ebff546b 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39b888:	e1500008 	cmp	r0, r8
  39b88c:	0a0000b5 	beq	39bb68 <_ZN11Application11suspendGameEv+0xcf4>
  39b890:	e59f1484 	ldr	r1, [pc, #1156]	; 39bd1c <_ZN11Application11suspendGameEv+0xea8>
  39b894:	e1a0000a 	mov	r0, sl
  39b898:	e08f1001 	add	r1, pc, r1
  39b89c:	ebff5465 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39b8a0:	e1500008 	cmp	r0, r8
  39b8a4:	0a0000af 	beq	39bb68 <_ZN11Application11suspendGameEv+0xcf4>
  39b8a8:	e59d3300 	ldr	r3, [sp, #768]
  39b8ac:	e5838004 	str	r8, [r3, #4]
  39b8b0:	e59d3300 	ldr	r3, [sp, #768]
  39b8b4:	e59d2304 	ldr	r2, [sp, #772]
  39b8b8:	e5832000 	str	r2, [r3]
  39b8bc:	e59d3300 	ldr	r3, [sp, #768]
  39b8c0:	e5933004 	ldr	r3, [r3, #4]
  39b8c4:	e3530002 	cmp	r3, #2	; 0x2
  39b8c8:	0a0000d4 	beq	39bc20 <_ZN11Application11suspendGameEv+0xdac>
  39b8cc:	e5d63120 	ldrb	r3, [r6, #288]
  39b8d0:	e3530000 	cmp	r3, #0	; 0x0
  39b8d4:	0a000071 	beq	39baa0 <_ZN11Application11suspendGameEv+0xc2c>
  39b8d8:	e28d8fb2 	add	r8, sp, #712	; 0x2c8
  39b8dc:	e3a01000 	mov	r1, #0	; 0x0
  39b8e0:	e1a00008 	mov	r0, r8
  39b8e4:	e28dbf4a 	add	fp, sp, #296	; 0x128
  39b8e8:	eb1c08d4 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39b8ec:	e59f142c 	ldr	r1, [pc, #1068]	; 39bd20 <_ZN11Application11suspendGameEv+0xeac>
  39b8f0:	e1a00008 	mov	r0, r8
  39b8f4:	e28d9f46 	add	r9, sp, #280	; 0x118
  39b8f8:	e08f1001 	add	r1, pc, r1
  39b8fc:	e28daf42 	add	sl, sp, #264	; 0x108
  39b900:	eb1c116b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b904:	e28d30f8 	add	r3, sp, #248	; 0xf8
  39b908:	e58d300c 	str	r3, [sp, #12]
  39b90c:	e28d30e8 	add	r3, sp, #232	; 0xe8
  39b910:	e58d3010 	str	r3, [sp, #16]
  39b914:	e28d30d8 	add	r3, sp, #216	; 0xd8
  39b918:	e58d3014 	str	r3, [sp, #20]
  39b91c:	e59d3300 	ldr	r3, [sp, #768]
  39b920:	e5931004 	ldr	r1, [r3, #4]
  39b924:	e1a02000 	mov	r2, r0
  39b928:	e1a0000b 	mov	r0, fp
  39b92c:	e58d2004 	str	r2, [sp, #4]
  39b930:	eb1c08f6 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b934:	e59d2004 	ldr	r2, [sp, #4]
  39b938:	e1a0100b 	mov	r1, fp
  39b93c:	e1a00002 	mov	r0, r2
  39b940:	eb1c0cf0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b944:	e1a0000b 	mov	r0, fp
  39b948:	eb1c0c3d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b94c:	e59f13d0 	ldr	r1, [pc, #976]	; 39bd24 <_ZN11Application11suspendGameEv+0xeb0>
  39b950:	e1a00008 	mov	r0, r8
  39b954:	e08f1001 	add	r1, pc, r1
  39b958:	eb1c1155 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b95c:	e1a01007 	mov	r1, r7
  39b960:	eb1c0ce8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b964:	e59f13bc 	ldr	r1, [pc, #956]	; 39bd28 <_ZN11Application11suspendGameEv+0xeb4>
  39b968:	e1a00008 	mov	r0, r8
  39b96c:	e08f1001 	add	r1, pc, r1
  39b970:	eb1c114f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b974:	e59f33b0 	ldr	r3, [pc, #944]	; 39bd2c <_ZN11Application11suspendGameEv+0xeb8>
  39b978:	e7943003 	ldr	r3, [r4, r3]
  39b97c:	e5931000 	ldr	r1, [r3]
  39b980:	e1a0b000 	mov	fp, r0
  39b984:	e1a00009 	mov	r0, r9
  39b988:	eb1c08e0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b98c:	e1a01009 	mov	r1, r9
  39b990:	e1a0000b 	mov	r0, fp
  39b994:	eb1c0cdb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b998:	e1a00009 	mov	r0, r9
  39b99c:	eb1c0c28 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b9a0:	e59f1388 	ldr	r1, [pc, #904]	; 39bd30 <_ZN11Application11suspendGameEv+0xebc>
  39b9a4:	e1a00008 	mov	r0, r8
  39b9a8:	e08f1001 	add	r1, pc, r1
  39b9ac:	eb1c1140 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b9b0:	e596108c 	ldr	r1, [r6, #140]
  39b9b4:	e1a04000 	mov	r4, r0
  39b9b8:	e1a0000a 	mov	r0, sl
  39b9bc:	eb1c08d3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b9c0:	e1a0100a 	mov	r1, sl
  39b9c4:	e1a00004 	mov	r0, r4
  39b9c8:	eb1c0cce 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39b9cc:	e1a0000a 	mov	r0, sl
  39b9d0:	eb1c0c1b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39b9d4:	e59f1358 	ldr	r1, [pc, #856]	; 39bd34 <_ZN11Application11suspendGameEv+0xec0>
  39b9d8:	e1a00008 	mov	r0, r8
  39b9dc:	e08f1001 	add	r1, pc, r1
  39b9e0:	eb1c1133 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39b9e4:	e1a04000 	mov	r4, r0
  39b9e8:	e2860008 	add	r0, r6, #8	; 0x8
  39b9ec:	eb01a6c8 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39b9f0:	e1a01000 	mov	r1, r0
  39b9f4:	e59d000c 	ldr	r0, [sp, #12]
  39b9f8:	eb1c08c4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39b9fc:	e59d100c 	ldr	r1, [sp, #12]
  39ba00:	e1a00004 	mov	r0, r4
  39ba04:	eb1c0cbf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ba08:	e59d000c 	ldr	r0, [sp, #12]
  39ba0c:	eb1c0c0c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ba10:	e59f1320 	ldr	r1, [pc, #800]	; 39bd38 <_ZN11Application11suspendGameEv+0xec4>
  39ba14:	e1a00008 	mov	r0, r8
  39ba18:	e08f1001 	add	r1, pc, r1
  39ba1c:	eb1c1124 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ba20:	e1a04000 	mov	r4, r0
  39ba24:	e2860014 	add	r0, r6, #20	; 0x14
  39ba28:	eb01a6b9 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39ba2c:	e1a01000 	mov	r1, r0
  39ba30:	e59d0010 	ldr	r0, [sp, #16]
  39ba34:	eb1c08b5 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39ba38:	e59d1010 	ldr	r1, [sp, #16]
  39ba3c:	e1a00004 	mov	r0, r4
  39ba40:	eb1c0cb0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ba44:	e59d0010 	ldr	r0, [sp, #16]
  39ba48:	eb1c0bfd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ba4c:	e59f12e8 	ldr	r1, [pc, #744]	; 39bd3c <_ZN11Application11suspendGameEv+0xec8>
  39ba50:	e1a00008 	mov	r0, r8
  39ba54:	e08f1001 	add	r1, pc, r1
  39ba58:	eb1c1115 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ba5c:	e1a04000 	mov	r4, r0
  39ba60:	e2860020 	add	r0, r6, #32	; 0x20
  39ba64:	eb01a6af 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  39ba68:	e1a01000 	mov	r1, r0
  39ba6c:	e59d0014 	ldr	r0, [sp, #20]
  39ba70:	eb1c08a6 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39ba74:	e59d1014 	ldr	r1, [sp, #20]
  39ba78:	e1a00004 	mov	r0, r4
  39ba7c:	eb1c0ca1 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ba80:	e59d0014 	ldr	r0, [sp, #20]
  39ba84:	eb1c0bee 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ba88:	e1a00006 	mov	r0, r6
  39ba8c:	e1a01008 	mov	r1, r8
  39ba90:	e3a02001 	mov	r2, #1	; 0x1
  39ba94:	eb225478 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  39ba98:	e1a00008 	mov	r0, r8
  39ba9c:	eb1c0be8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39baa0:	e59d3008 	ldr	r3, [sp, #8]
  39baa4:	e28d0fbe 	add	r0, sp, #760	; 0x2f8
  39baa8:	e59d8300 	ldr	r8, [sp, #768]
  39baac:	e2864048 	add	r4, r6, #72	; 0x48
  39bab0:	e283100c 	add	r1, r3, #12	; 0xc
  39bab4:	eb233d97 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  39bab8:	e59da2f8 	ldr	sl, [sp, #760]
  39babc:	e2888008 	add	r8, r8, #8	; 0x8
  39bac0:	e1a0000a 	mov	r0, sl
  39bac4:	ebff52a6 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  39bac8:	e1a0100a 	mov	r1, sl
  39bacc:	e1a02000 	mov	r2, r0
  39bad0:	e1a00008 	mov	r0, r8
  39bad4:	eb2350ab 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  39bad8:	e59d02f8 	ldr	r0, [sp, #760]
  39badc:	e28d1fc2 	add	r1, sp, #776	; 0x308
  39bae0:	e240000c 	sub	r0, r0, #12	; 0xc
  39bae4:	eb234923 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  39bae8:	e1a00004 	mov	r0, r4
  39baec:	eb156ba6 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  39baf0:	e5962040 	ldr	r2, [r6, #64]
  39baf4:	e5963038 	ldr	r3, [r6, #56]
  39baf8:	e2422004 	sub	r2, r2, #4	; 0x4
  39bafc:	e1530002 	cmp	r3, r2
  39bb00:	0a00006f 	beq	39bcc4 <_ZN11Application11suspendGameEv+0xe50>
  39bb04:	e3530000 	cmp	r3, #0	; 0x0
  39bb08:	159d2300 	ldrne	r2, [sp, #768]
  39bb0c:	15832000 	strne	r2, [r3]
  39bb10:	15963038 	ldrne	r3, [r6, #56]
  39bb14:	e2833004 	add	r3, r3, #4	; 0x4
  39bb18:	e5863038 	str	r3, [r6, #56]
  39bb1c:	e1a00004 	mov	r0, r4
  39bb20:	eb156b9d 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  39bb24:	e1a00005 	mov	r0, r5
  39bb28:	eb1c0bc5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39bb2c:	e1a00007 	mov	r0, r7
  39bb30:	eb1c0bc3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39bb34:	e59d0008 	ldr	r0, [sp, #8]
  39bb38:	eb233748 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39bb3c:	eafffcd6 	b	39ae9c <_ZN11Application11suspendGameEv+0x28>
  39bb40:	e59f01f8 	ldr	r0, [pc, #504]	; 39bd40 <_ZN11Application11suspendGameEv+0xecc>
  39bb44:	e3073af4 	movw	r3, #31476	; 0x7af4
  39bb48:	e3403001 	movt	r3, #1	; 0x1
  39bb4c:	e3a01001 	mov	r1, #1	; 0x1
  39bb50:	e3a02000 	mov	r2, #0	; 0x0
  39bb54:	e7940000 	ldr	r0, [r4, r0]
  39bb58:	e5900000 	ldr	r0, [r0]
  39bb5c:	e7900003 	ldr	r0, [r0, r3]
  39bb60:	eb0289df 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  39bb64:	eafffce5 	b	39af00 <_ZN11Application11suspendGameEv+0x8c>
  39bb68:	e59d3300 	ldr	r3, [sp, #768]
  39bb6c:	e3a02002 	mov	r2, #2	; 0x2
  39bb70:	e5832004 	str	r2, [r3, #4]
  39bb74:	eaffff4d 	b	39b8b0 <_ZN11Application11suspendGameEv+0xa3c>
  39bb78:	ebffd428 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39bb7c:	eb06fd85 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  39bb80:	e3500000 	cmp	r0, #0	; 0x0
  39bb84:	0afffcd0 	beq	39aecc <_ZN11Application11suspendGameEv+0x58>
  39bb88:	eafffccd 	b	39aec4 <_ZN11Application11suspendGameEv+0x50>
  39bb8c:	e1a0a008 	mov	sl, r8
  39bb90:	eaffff09 	b	39b7bc <_ZN11Application11suspendGameEv+0x948>
  39bb94:	e1a0a008 	mov	sl, r8
  39bb98:	eafffef2 	b	39b768 <_ZN11Application11suspendGameEv+0x8f4>
  39bb9c:	e1a0a008 	mov	sl, r8
  39bba0:	eafffedb 	b	39b714 <_ZN11Application11suspendGameEv+0x8a0>
  39bba4:	e1a0a008 	mov	sl, r8
  39bba8:	eafffec4 	b	39b6c0 <_ZN11Application11suspendGameEv+0x84c>
  39bbac:	e1a0a008 	mov	sl, r8
  39bbb0:	eafffead 	b	39b66c <_ZN11Application11suspendGameEv+0x7f8>
  39bbb4:	e1a0a008 	mov	sl, r8
  39bbb8:	eafffe96 	b	39b618 <_ZN11Application11suspendGameEv+0x7a4>
  39bbbc:	e1a0a008 	mov	sl, r8
  39bbc0:	eafffe7f 	b	39b5c4 <_ZN11Application11suspendGameEv+0x750>
  39bbc4:	e1a0a008 	mov	sl, r8
  39bbc8:	eafffe68 	b	39b570 <_ZN11Application11suspendGameEv+0x6fc>
  39bbcc:	e1a0a008 	mov	sl, r8
  39bbd0:	eafffe51 	b	39b51c <_ZN11Application11suspendGameEv+0x6a8>
  39bbd4:	e1a0a008 	mov	sl, r8
  39bbd8:	eafffe3a 	b	39b4c8 <_ZN11Application11suspendGameEv+0x654>
  39bbdc:	e1a0a008 	mov	sl, r8
  39bbe0:	eafffe23 	b	39b474 <_ZN11Application11suspendGameEv+0x600>
  39bbe4:	e1a0a008 	mov	sl, r8
  39bbe8:	eafffe0c 	b	39b420 <_ZN11Application11suspendGameEv+0x5ac>
  39bbec:	e1a0a008 	mov	sl, r8
  39bbf0:	eafffdf5 	b	39b3cc <_ZN11Application11suspendGameEv+0x558>
  39bbf4:	e1a0a008 	mov	sl, r8
  39bbf8:	eafffdde 	b	39b378 <_ZN11Application11suspendGameEv+0x504>
  39bbfc:	e1a0a008 	mov	sl, r8
  39bc00:	eafffdc7 	b	39b324 <_ZN11Application11suspendGameEv+0x4b0>
  39bc04:	e1a0a008 	mov	sl, r8
  39bc08:	eafffdb0 	b	39b2d0 <_ZN11Application11suspendGameEv+0x45c>
  39bc0c:	e1a0a008 	mov	sl, r8
  39bc10:	eafffd99 	b	39b27c <_ZN11Application11suspendGameEv+0x408>
  39bc14:	e59d0008 	ldr	r0, [sp, #8]
  39bc18:	eb233710 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39bc1c:	eafffc9e 	b	39ae9c <_ZN11Application11suspendGameEv+0x28>
  39bc20:	e59f111c 	ldr	r1, [pc, #284]	; 39bd44 <_ZN11Application11suspendGameEv+0xed0>
  39bc24:	e1a00005 	mov	r0, r5
  39bc28:	e28daf4e 	add	sl, sp, #312	; 0x138
  39bc2c:	e28d8fbf 	add	r8, sp, #764	; 0x2fc
  39bc30:	e08f1001 	add	r1, pc, r1
  39bc34:	eb1c109e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39bc38:	e3a01000 	mov	r1, #0	; 0x0
  39bc3c:	e1a09000 	mov	r9, r0
  39bc40:	e1a0000a 	mov	r0, sl
  39bc44:	eb1c0831 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39bc48:	e1a0100a 	mov	r1, sl
  39bc4c:	e1a00009 	mov	r0, r9
  39bc50:	eb1c0c2c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39bc54:	e1a0000a 	mov	r0, sl
  39bc58:	eb1c0b79 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39bc5c:	e59f10e4 	ldr	r1, [pc, #228]	; 39bd48 <_ZN11Application11suspendGameEv+0xed4>
  39bc60:	e1a00007 	mov	r0, r7
  39bc64:	e08f1001 	add	r1, pc, r1
  39bc68:	eb1c1091 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39bc6c:	e1a01005 	mov	r1, r5
  39bc70:	eb1c0c24 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39bc74:	e59f10d0 	ldr	r1, [pc, #208]	; 39bd4c <_ZN11Application11suspendGameEv+0xed8>
  39bc78:	e28d2fc3 	add	r2, sp, #780	; 0x30c
  39bc7c:	e1a00008 	mov	r0, r8
  39bc80:	e08f1001 	add	r1, pc, r1
  39bc84:	eb234b24 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  39bc88:	e59d3008 	ldr	r3, [sp, #8]
  39bc8c:	e1a01008 	mov	r1, r8
  39bc90:	e283000c 	add	r0, r3, #12	; 0xc
  39bc94:	eb232d20 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  39bc98:	e1a00008 	mov	r0, r8
  39bc9c:	eb234bf4 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  39bca0:	e59d3008 	ldr	r3, [sp, #8]
  39bca4:	e3a01000 	mov	r1, #0	; 0x0
  39bca8:	e2830034 	add	r0, r3, #52	; 0x34
  39bcac:	eb22b2b8 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  39bcb0:	e59d3008 	ldr	r3, [sp, #8]
  39bcb4:	e1a01007 	mov	r1, r7
  39bcb8:	e2830008 	add	r0, r3, #8	; 0x8
  39bcbc:	eb1c2b68 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39bcc0:	eaffff01 	b	39b8cc <_ZN11Application11suspendGameEv+0xa58>
  39bcc4:	e2860020 	add	r0, r6, #32	; 0x20
  39bcc8:	e28d1c03 	add	r1, sp, #768	; 0x300
  39bccc:	eb01d08e 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  39bcd0:	eaffff91 	b	39bb1c <_ZN11Application11suspendGameEv+0xca8>
  39bcd4:	00aea620 	.word	0x00aea620
  39bcd8:	000048d4 	.word	0x000048d4
  39bcdc:	00003748 	.word	0x00003748
  39bce0:	000013a0 	.word	0x000013a0
  39bce4:	00001dfc 	.word	0x00001dfc
  39bce8:	0000121c 	.word	0x0000121c
  39bcec:	00001a4c 	.word	0x00001a4c
  39bcf0:	00001304 	.word	0x00001304
  39bcf4:	00a17f58 	.word	0x00a17f58
  39bcf8:	009c9d98 	.word	0x009c9d98
  39bcfc:	0098f244 	.word	0x0098f244
  39bd00:	0098f228 	.word	0x0098f228
  39bd04:	0098f224 	.word	0x0098f224
  39bd08:	009f55e8 	.word	0x009f55e8
  39bd0c:	00a0279c 	.word	0x00a0279c
  39bd10:	00004b4c 	.word	0x00004b4c
  39bd14:	0098eb08 	.word	0x0098eb08
  39bd18:	009f532c 	.word	0x009f532c
  39bd1c:	0098eacc 	.word	0x0098eacc
  39bd20:	0098ea7c 	.word	0x0098ea7c
  39bd24:	00a132dc 	.word	0x00a132dc
  39bd28:	0098ea14 	.word	0x0098ea14
  39bd2c:	000012c8 	.word	0x000012c8
  39bd30:	0098e9e4 	.word	0x0098e9e4
  39bd34:	0098e9c0 	.word	0x0098e9c0
  39bd38:	0098e99c 	.word	0x0098e99c
  39bd3c:	0098e97c 	.word	0x0098e97c
  39bd40:	000047e0 	.word	0x000047e0
  39bd44:	0098e73c 	.word	0x0098e73c
  39bd48:	00a02354 	.word	0x00a02354
  39bd4c:	009d8864 	.word	0x009d8864
