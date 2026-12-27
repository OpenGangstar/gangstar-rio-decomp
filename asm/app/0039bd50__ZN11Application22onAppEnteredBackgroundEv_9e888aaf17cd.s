/* _ZN11Application22onAppEnteredBackgroundEv
 * Application::onAppEnteredBackground()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5741
 * Address: 0x0039bd50  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 5741
 * Status: analysis listing
 */

0039bd50 <_ZN11Application22onAppEnteredBackgroundEv>:
  39bd50:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  39bd54:	e59f3088 	ldr	r3, [pc, #136]	; 39bde4 <_ZN11Application22onAppEnteredBackgroundEv+0x94>
  39bd58:	e59f7088 	ldr	r7, [pc, #136]	; 39bde8 <_ZN11Application22onAppEnteredBackgroundEv+0x98>
  39bd5c:	e3074abc 	movw	r4, #31420	; 0x7abc
  39bd60:	e59f8084 	ldr	r8, [pc, #132]	; 39bdec <_ZN11Application22onAppEnteredBackgroundEv+0x9c>
  39bd64:	e1a05000 	mov	r5, r0
  39bd68:	e59fa080 	ldr	sl, [pc, #128]	; 39bdf0 <_ZN11Application22onAppEnteredBackgroundEv+0xa0>
  39bd6c:	e79f6003 	ldr	r6, [pc, r3]
  39bd70:	e3404001 	movt	r4, #1	; 0x1
  39bd74:	e08f7007 	add	r7, pc, r7
  39bd78:	e08f8008 	add	r8, pc, r8
  39bd7c:	e08fa00a 	add	sl, pc, sl
  39bd80:	ea000002 	b	39bd90 <_ZN11Application22onAppEnteredBackgroundEv+0x40>
  39bd84:	eb12054e 	bl	81d2c4 <_ZN6glitch7IDevice3runEv>
  39bd88:	e3a00005 	mov	r0, #5	; 0x5
  39bd8c:	eb157cba 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  39bd90:	e1a00006 	mov	r0, r6
  39bd94:	eb157d2c 	bl	8fb24c <_ZN3glf5Mutex7TryLockEv>
  39bd98:	e3500000 	cmp	r0, #0	; 0x0
  39bd9c:	1a000009 	bne	39bdc8 <_ZN11Application22onAppEnteredBackgroundEv+0x78>
  39bda0:	e7950004 	ldr	r0, [r5, r4]
  39bda4:	e3500000 	cmp	r0, #0	; 0x0
  39bda8:	1afffff5 	bne	39bd84 <_ZN11Application22onAppEnteredBackgroundEv+0x34>
  39bdac:	e1a00007 	mov	r0, r7
  39bdb0:	e3a010a6 	mov	r1, #166	; 0xa6
  39bdb4:	e1a02008 	mov	r2, r8
  39bdb8:	e1a0300a 	mov	r3, sl
  39bdbc:	ebff556f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39bdc0:	e7950004 	ldr	r0, [r5, r4]
  39bdc4:	eaffffee 	b	39bd84 <_ZN11Application22onAppEnteredBackgroundEv+0x34>
  39bdc8:	ebffd5fe 	bl	3915c8 <_Z14GetVideoDriverv>
  39bdcc:	e5903000 	ldr	r3, [r0]
  39bdd0:	e1a0e00f 	mov	lr, pc
  39bdd4:	e593f090 	ldr	pc, [r3, #144]
  39bdd8:	ebffd5fe 	bl	3915d8 <_Z17GetTextureManagerv>
  39bddc:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  39bde0:	ea0f03da 	b	75cd50 <_ZN6glitch5video15CTextureManager32unloadTexturesMarkedAsUnloadableEv>
  39bde4:	00aeb990 	.word	0x00aeb990
  39bde8:	0098e020 	.word	0x0098e020
  39bdec:	0099a630 	.word	0x0099a630
  39bdf0:	0098e054 	.word	0x0098e054
