/* _ZN21GSSpaceCheckAtStartup14doStartupCheckEv
 * GSSpaceCheckAtStartup::doStartupCheck()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22566
 * Address: 0x003c40b8  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSpaceCheckAtStartup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22566
 * Status: analysis listing
 */

003c40b8 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv>:
  3c40b8:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  3c40bc:	e3a03000 	mov	r3, #0	; 0x0
  3c40c0:	e3a02000 	mov	r2, #0	; 0x0
  3c40c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c40c8:	e1c020f8 	strd	r2, [r0, #8]
  3c40cc:	e1a04000 	mov	r4, r0
  3c40d0:	eb00c74f 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c40d4:	ebff18e1 	bl	38a460 <_ZNK16GameDataFilesMgr28getSpaceRequiredForGameFilesEv>
  3c40d8:	e1a07001 	mov	r7, r1
  3c40dc:	e1a06000 	mov	r6, r0
  3c40e0:	eb00c74b 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c40e4:	ebff18b8 	bl	38a3cc <_ZNK16GameDataFilesMgr12getFreeSpaceEv>
  3c40e8:	e1a08000 	mov	r8, r0
  3c40ec:	e1a09001 	mov	r9, r1
  3c40f0:	eb00c747 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c40f4:	e5d03014 	ldrb	r3, [r0, #20]
  3c40f8:	e3530000 	cmp	r3, #0	; 0x0
  3c40fc:	1a000015 	bne	3c4158 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0xa0>
  3c4100:	e59f2074 	ldr	r2, [pc, #116]	; 3c417c <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0xc4>
  3c4104:	e3073a98 	movw	r3, #31384	; 0x7a98
  3c4108:	e3403001 	movt	r3, #1	; 0x1
  3c410c:	e79f2002 	ldr	r2, [pc, r2]
  3c4110:	e5922000 	ldr	r2, [r2]
  3c4114:	e7d23003 	ldrb	r3, [r2, r3]
  3c4118:	e3530000 	cmp	r3, #0	; 0x0
  3c411c:	1a000001 	bne	3c4128 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0x70>
  3c4120:	e28dd00c 	add	sp, sp, #12	; 0xc
  3c4124:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  3c4128:	e1a0000d 	mov	r0, sp
  3c412c:	e1a0500d 	mov	r5, sp
  3c4130:	eb02463a 	bl	455a20 <_ZN11PreferencesC1Ev>
  3c4134:	e1a0000d 	mov	r0, sp
  3c4138:	eb024aec 	bl	456cf0 <_ZN11Preferences20LoadBasicPreferencesEv>
  3c413c:	e3500000 	cmp	r0, #0	; 0x0
  3c4140:	0a00000a 	beq	3c4170 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0xb8>
  3c4144:	e3a03001 	mov	r3, #1	; 0x1
  3c4148:	e1a0000d 	mov	r0, sp
  3c414c:	e5c43010 	strb	r3, [r4, #16]
  3c4150:	eb02464c 	bl	455a88 <_ZN11PreferencesD1Ev>
  3c4154:	eafffff1 	b	3c4120 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0x68>
  3c4158:	e1a02006 	mov	r2, r6
  3c415c:	e1a03007 	mov	r3, r7
  3c4160:	e0522008 	subs	r2, r2, r8
  3c4164:	e0c33009 	sbc	r3, r3, r9
  3c4168:	e1c420f8 	strd	r2, [r4, #8]
  3c416c:	eaffffeb 	b	3c4120 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0x68>
  3c4170:	ebff32ee 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c4174:	eb05f969 	bl	542720 <_ZN12SoundManager25setDefaultVolumesIfNotSetEv>
  3c4178:	eafffff1 	b	3c4144 <_ZN21GSSpaceCheckAtStartup14doStartupCheckEv+0x8c>
  3c417c:	00ac5b78 	.word	0x00ac5b78
