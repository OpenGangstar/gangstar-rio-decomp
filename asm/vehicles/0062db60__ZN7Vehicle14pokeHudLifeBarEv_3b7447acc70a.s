/* _ZN7Vehicle14pokeHudLifeBarEv
 * Vehicle::pokeHudLifeBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11605
 * Address: 0x0062db60  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11605
 * Status: analysis listing
 */

0062db60 <_ZN7Vehicle14pokeHudLifeBarEv>:
  62db60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62db64:	e5d0370c 	ldrb	r3, [r0, #1804]
  62db68:	e59f40e0 	ldr	r4, [pc, #224]	; 62dc50 <_ZN7Vehicle14pokeHudLifeBarEv+0xf0>
  62db6c:	e3530000 	cmp	r3, #0	; 0x0
  62db70:	e08f4004 	add	r4, pc, r4
  62db74:	1a00001a 	bne	62dbe4 <_ZN7Vehicle14pokeHudLifeBarEv+0x84>
  62db78:	e59f30d4 	ldr	r3, [pc, #212]	; 62dc54 <_ZN7Vehicle14pokeHudLifeBarEv+0xf4>
  62db7c:	e7946003 	ldr	r6, [r4, r3]
  62db80:	e5963000 	ldr	r3, [r6]
  62db84:	e3130001 	tst	r3, #1	; 0x1
  62db88:	0a000004 	beq	62dba0 <_ZN7Vehicle14pokeHudLifeBarEv+0x40>
  62db8c:	e59f50c4 	ldr	r5, [pc, #196]	; 62dc58 <_ZN7Vehicle14pokeHudLifeBarEv+0xf8>
  62db90:	e7940005 	ldr	r0, [r4, r5]
  62db94:	e3a01000 	mov	r1, #0	; 0x0
  62db98:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  62db9c:	eaf7db40 	b	4248a4 <_ZN11CHudManager10pokeCarBarEb>
  62dba0:	e1a00006 	mov	r0, r6
  62dba4:	ebf50cc3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62dba8:	e3500000 	cmp	r0, #0	; 0x0
  62dbac:	0afffff6 	beq	62db8c <_ZN7Vehicle14pokeHudLifeBarEv+0x2c>
  62dbb0:	e59f50a0 	ldr	r5, [pc, #160]	; 62dc58 <_ZN7Vehicle14pokeHudLifeBarEv+0xf8>
  62dbb4:	e7947005 	ldr	r7, [r4, r5]
  62dbb8:	e1a00007 	mov	r0, r7
  62dbbc:	ebf7c9cd 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62dbc0:	e1a00006 	mov	r0, r6
  62dbc4:	ebf50d69 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62dbc8:	e59f308c 	ldr	r3, [pc, #140]	; 62dc5c <_ZN7Vehicle14pokeHudLifeBarEv+0xfc>
  62dbcc:	e1a00007 	mov	r0, r7
  62dbd0:	e7941003 	ldr	r1, [r4, r3]
  62dbd4:	e59f3084 	ldr	r3, [pc, #132]	; 62dc60 <_ZN7Vehicle14pokeHudLifeBarEv+0x100>
  62dbd8:	e7942003 	ldr	r2, [r4, r3]
  62dbdc:	ebf50b8f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62dbe0:	eaffffea 	b	62db90 <_ZN7Vehicle14pokeHudLifeBarEv+0x30>
  62dbe4:	e59f3068 	ldr	r3, [pc, #104]	; 62dc54 <_ZN7Vehicle14pokeHudLifeBarEv+0xf4>
  62dbe8:	e7946003 	ldr	r6, [r4, r3]
  62dbec:	e5963000 	ldr	r3, [r6]
  62dbf0:	e3130001 	tst	r3, #1	; 0x1
  62dbf4:	0a000004 	beq	62dc0c <_ZN7Vehicle14pokeHudLifeBarEv+0xac>
  62dbf8:	e59f5058 	ldr	r5, [pc, #88]	; 62dc58 <_ZN7Vehicle14pokeHudLifeBarEv+0xf8>
  62dbfc:	e7940005 	ldr	r0, [r4, r5]
  62dc00:	e3a01000 	mov	r1, #0	; 0x0
  62dc04:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  62dc08:	eaf7dae3 	b	42479c <_ZN11CHudManager13pokeHealthBarEb>
  62dc0c:	e1a00006 	mov	r0, r6
  62dc10:	ebf50ca8 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62dc14:	e3500000 	cmp	r0, #0	; 0x0
  62dc18:	0afffff6 	beq	62dbf8 <_ZN7Vehicle14pokeHudLifeBarEv+0x98>
  62dc1c:	e59f5034 	ldr	r5, [pc, #52]	; 62dc58 <_ZN7Vehicle14pokeHudLifeBarEv+0xf8>
  62dc20:	e7947005 	ldr	r7, [r4, r5]
  62dc24:	e1a00007 	mov	r0, r7
  62dc28:	ebf7c9b2 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62dc2c:	e1a00006 	mov	r0, r6
  62dc30:	ebf50d4e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62dc34:	e59f3020 	ldr	r3, [pc, #32]	; 62dc5c <_ZN7Vehicle14pokeHudLifeBarEv+0xfc>
  62dc38:	e1a00007 	mov	r0, r7
  62dc3c:	e7941003 	ldr	r1, [r4, r3]
  62dc40:	e59f3018 	ldr	r3, [pc, #24]	; 62dc60 <_ZN7Vehicle14pokeHudLifeBarEv+0x100>
  62dc44:	e7942003 	ldr	r2, [r4, r3]
  62dc48:	ebf50b74 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62dc4c:	eaffffea 	b	62dbfc <_ZN7Vehicle14pokeHudLifeBarEv+0x9c>
  62dc50:	00857934 	.word	0x00857934
  62dc54:	00002200 	.word	0x00002200
  62dc58:	00002558 	.word	0x00002558
  62dc5c:	00002714 	.word	0x00002714
  62dc60:	00001838 	.word	0x00001838
