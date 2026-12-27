/* _ZN7Jetpack14_cleanupSoundsEb
 * Jetpack::_cleanupSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23784
 * Address: 0x004eff3c  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 23784
 * Status: analysis listing
 */

004eff3c <_ZN7Jetpack14_cleanupSoundsEb>:
  4eff3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4eff40:	e1a04000 	mov	r4, r0
  4eff44:	eb04dc1a 	bl	626fb4 <_ZN7Vehicle14_cleanupSoundsEb>
  4eff48:	e59f30d0 	ldr	r3, [pc, #208]	; 4f0020 <_ZN7Jetpack14_cleanupSoundsEb+0xe4>
  4eff4c:	e79f5003 	ldr	r5, [pc, r3]
  4eff50:	e5957000 	ldr	r7, [r5]
  4eff54:	e3570000 	cmp	r7, #0	; 0x0
  4eff58:	0a000023 	beq	4effec <_ZN7Jetpack14_cleanupSoundsEb+0xb0>
  4eff5c:	e1a00007 	mov	r0, r7
  4eff60:	e5941824 	ldr	r1, [r4, #2084]
  4eff64:	eb014932 	bl	542434 <_ZN12SoundManager9getVolumeERN3vox13EmitterHandleE>
  4eff68:	eef67a00 	fconsts	s15, #96
  4eff6c:	ee070a10 	fmsr	s14, r0
  4eff70:	eeb47a67 	fcmps	s14, s15
  4eff74:	eef1fa10 	fmstat
  4eff78:	5a000003 	bpl	4eff8c <_ZN7Jetpack14_cleanupSoundsEb+0x50>
  4eff7c:	ee172a90 	fmrs	r2, s15
  4eff80:	e1a00007 	mov	r0, r7
  4eff84:	e5941824 	ldr	r1, [r4, #2084]
  4eff88:	eb014923 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4eff8c:	e59f2090 	ldr	r2, [pc, #144]	; 4f0024 <_ZN7Jetpack14_cleanupSoundsEb+0xe8>
  4eff90:	e1a00007 	mov	r0, r7
  4eff94:	e5941824 	ldr	r1, [r4, #2084]
  4eff98:	e08f2002 	add	r2, pc, r2
  4eff9c:	eb014717 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  4effa0:	e5941824 	ldr	r1, [r4, #2084]
  4effa4:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4effa8:	e1a00007 	mov	r0, r7
  4effac:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  4effb0:	e2811028 	add	r1, r1, #40	; 0x28
  4effb4:	eb014542 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4effb8:	e5941824 	ldr	r1, [r4, #2084]
  4effbc:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4effc0:	e1a00007 	mov	r0, r7
  4effc4:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  4effc8:	e2811050 	add	r1, r1, #80	; 0x50
  4effcc:	eb01453c 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4effd0:	e5941824 	ldr	r1, [r4, #2084]
  4effd4:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4effd8:	e1a00007 	mov	r0, r7
  4effdc:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  4effe0:	e2811078 	add	r1, r1, #120	; 0x78
  4effe4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4effe8:	ea014535 	b	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4effec:	eb1081b9 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4efff0:	e59f1030 	ldr	r1, [pc, #48]	; 4f0028 <_ZN7Jetpack14_cleanupSoundsEb+0xec>
  4efff4:	e30021df 	movw	r2, #479	; 0x1df
  4efff8:	e3a03001 	mov	r3, #1	; 0x1
  4efffc:	e08f1001 	add	r1, pc, r1
  4f0000:	e1a06000 	mov	r6, r0
  4f0004:	e3a00f56 	mov	r0, #344	; 0x158
  4f0008:	ebfa70a7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f000c:	e1a01006 	mov	r1, r6
  4f0010:	e1a07000 	mov	r7, r0
  4f0014:	eb01417d 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4f0018:	e5857000 	str	r7, [r5]
  4f001c:	eaffffce 	b	4eff5c <_ZN7Jetpack14_cleanupSoundsEb+0x20>
  4f0020:	0099702c 	.word	0x0099702c
  4f0024:	00851c38 	.word	0x00851c38
  4f0028:	00839f3c 	.word	0x00839f3c
