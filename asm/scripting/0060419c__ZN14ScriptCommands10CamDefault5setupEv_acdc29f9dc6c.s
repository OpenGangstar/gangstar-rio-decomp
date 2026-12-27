/* _ZN14ScriptCommands10CamDefault5setupEv
 * ScriptCommands::CamDefault::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11089
 * Address: 0x0060419c  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11089
 * Status: analysis listing
 */

0060419c <_ZN14ScriptCommands10CamDefault5setupEv>:
  60419c:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  6041a0:	e59f4180 	ldr	r4, [pc, #384]	; 604328 <_ZN14ScriptCommands10CamDefault5setupEv+0x18c>
  6041a4:	e59f3180 	ldr	r3, [pc, #384]	; 60432c <_ZN14ScriptCommands10CamDefault5setupEv+0x190>
  6041a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  6041ac:	e08f4004 	add	r4, pc, r4
  6041b0:	e1a05000 	mov	r5, r0
  6041b4:	e7943003 	ldr	r3, [r4, r3]
  6041b8:	e5d33000 	ldrb	r3, [r3]
  6041bc:	e3530000 	cmp	r3, #0	; 0x0
  6041c0:	1a000028 	bne	604268 <_ZN14ScriptCommands10CamDefault5setupEv+0xcc>
  6041c4:	ebfbf4f6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  6041c8:	e59f6160 	ldr	r6, [pc, #352]	; 604330 <_ZN14ScriptCommands10CamDefault5setupEv+0x194>
  6041cc:	e3a03000 	mov	r3, #0	; 0x0
  6041d0:	e7947006 	ldr	r7, [r4, r6]
  6041d4:	e5803028 	str	r3, [r0, #40]
  6041d8:	e5973000 	ldr	r3, [r7]
  6041dc:	e1a00003 	mov	r0, r3
  6041e0:	e5933000 	ldr	r3, [r3]
  6041e4:	e1a0e00f 	mov	lr, pc
  6041e8:	e593f140 	ldr	pc, [r3, #320]
  6041ec:	e2508000 	subs	r8, r0, #0	; 0x0
  6041f0:	0a00000e 	beq	604230 <_ZN14ScriptCommands10CamDefault5setupEv+0x94>
  6041f4:	ebf71ffe 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  6041f8:	e3500000 	cmp	r0, #0	; 0x0
  6041fc:	0a00000b 	beq	604230 <_ZN14ScriptCommands10CamDefault5setupEv+0x94>
  604200:	e5973000 	ldr	r3, [r7]
  604204:	e5932884 	ldr	r2, [r3, #2180]
  604208:	e3520000 	cmp	r2, #0	; 0x0
  60420c:	0a000007 	beq	604230 <_ZN14ScriptCommands10CamDefault5setupEv+0x94>
  604210:	e30028b8 	movw	r2, #2232	; 0x8b8
  604214:	e3a00c01 	mov	r0, #256	; 0x100
  604218:	e3a01000 	mov	r1, #0	; 0x0
  60421c:	e183a0d2 	ldrd	sl, [r3, r2]
  604220:	e00a2000 	and	r2, sl, r0
  604224:	e00b3001 	and	r3, fp, r1
  604228:	e3520c01 	cmp	r2, #256	; 0x100
  60422c:	0a000013 	beq	604280 <_ZN14ScriptCommands10CamDefault5setupEv+0xe4>
  604230:	ebfbf4db 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  604234:	ed957a04 	flds	s14, [r5, #16]
  604238:	eeb87ac7 	fsitos	s14, s14
  60423c:	e7942006 	ldr	r2, [r4, r6]
  604240:	e3a03000 	mov	r3, #0	; 0x0
  604244:	e58d3000 	str	r3, [sp]
  604248:	e1a01003 	mov	r1, r3
  60424c:	e5922000 	ldr	r2, [r2]
  604250:	eddf7a33 	flds	s15, [pc, #204]
  604254:	eec76a27 	fdivs	s13, s14, s15
  604258:	ee163a90 	fmrs	r3, s13
  60425c:	ebfbf817 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604260:	e28dd008 	add	sp, sp, #8	; 0x8
  604264:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  604268:	e1a01000 	mov	r1, r0
  60426c:	e5902010 	ldr	r2, [r0, #16]
  604270:	e59f00bc 	ldr	r0, [pc, #188]	; 604334 <_ZN14ScriptCommands10CamDefault5setupEv+0x198>
  604274:	e08f0000 	add	r0, pc, r0
  604278:	eb0c0322 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60427c:	eaffffd0 	b	6041c4 <_ZN14ScriptCommands10CamDefault5setupEv+0x28>
  604280:	e3530000 	cmp	r3, #0	; 0x0
  604284:	1affffe9 	bne	604230 <_ZN14ScriptCommands10CamDefault5setupEv+0x94>
  604288:	e59f30a8 	ldr	r3, [pc, #168]	; 604338 <_ZN14ScriptCommands10CamDefault5setupEv+0x19c>
  60428c:	e5980050 	ldr	r0, [r8, #80]
  604290:	e7942003 	ldr	r2, [r4, r3]
  604294:	e1a03300 	lsl	r3, r0, #6
  604298:	e5922010 	ldr	r2, [r2, #16]
  60429c:	e0433180 	sub	r3, r3, r0, lsl #3
  6042a0:	e0823003 	add	r3, r2, r3
  6042a4:	e5933010 	ldr	r3, [r3, #16]
  6042a8:	e3530007 	cmp	r3, #7	; 0x7
  6042ac:	0a000002 	beq	6042bc <_ZN14ScriptCommands10CamDefault5setupEv+0x120>
  6042b0:	ebff59c7 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  6042b4:	e2504000 	subs	r4, r0, #0	; 0x0
  6042b8:	0a000007 	beq	6042dc <_ZN14ScriptCommands10CamDefault5setupEv+0x140>
  6042bc:	ebfbf4b8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  6042c0:	ed957a04 	flds	s14, [r5, #16]
  6042c4:	e3a03000 	mov	r3, #0	; 0x0
  6042c8:	e1a02008 	mov	r2, r8
  6042cc:	e3a01002 	mov	r1, #2	; 0x2
  6042d0:	eeb87ac7 	fsitos	s14, s14
  6042d4:	e58d3000 	str	r3, [sp]
  6042d8:	eaffffdc 	b	604250 <_ZN14ScriptCommands10CamDefault5setupEv+0xb4>
  6042dc:	e5980050 	ldr	r0, [r8, #80]
  6042e0:	ebff59c7 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  6042e4:	e2506000 	subs	r6, r0, #0	; 0x0
  6042e8:	0a000006 	beq	604308 <_ZN14ScriptCommands10CamDefault5setupEv+0x16c>
  6042ec:	ebfbf4ac 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  6042f0:	ed957a04 	flds	s14, [r5, #16]
  6042f4:	e1a02008 	mov	r2, r8
  6042f8:	e3a01007 	mov	r1, #7	; 0x7
  6042fc:	e58d4000 	str	r4, [sp]
  604300:	eeb87ac7 	fsitos	s14, s14
  604304:	eaffffd1 	b	604250 <_ZN14ScriptCommands10CamDefault5setupEv+0xb4>
  604308:	ebfbf4a5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  60430c:	ed957a04 	flds	s14, [r5, #16]
  604310:	e1a02008 	mov	r2, r8
  604314:	e3a01001 	mov	r1, #1	; 0x1
  604318:	e58d6000 	str	r6, [sp]
  60431c:	eeb87ac7 	fsitos	s14, s14
  604320:	eaffffca 	b	604250 <_ZN14ScriptCommands10CamDefault5setupEv+0xb4>
  604324:	447a0000 	.word	0x447a0000
  604328:	008812f8 	.word	0x008812f8
  60432c:	000044e4 	.word	0x000044e4
  604330:	00003748 	.word	0x00003748
  604334:	0074fbb4 	.word	0x0074fbb4
  604338:	00003600 	.word	0x00003600
