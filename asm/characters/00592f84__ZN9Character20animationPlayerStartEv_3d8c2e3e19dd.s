/* _ZN9Character20animationPlayerStartEv
 * Character::animationPlayerStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7308
 * Address: 0x00592f84  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7308
 * Status: analysis listing
 */

00592f84 <_ZN9Character20animationPlayerStartEv>:
  592f84:	e92d4030 	push	{r4, r5, lr}
  592f88:	e5902ad4 	ldr	r2, [r0, #2772]
  592f8c:	e5903ad8 	ldr	r3, [r0, #2776]
  592f90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  592f94:	e1a05000 	mov	r5, r0
  592f98:	e1520003 	cmp	r2, r3
  592f9c:	0a00001d 	beq	593018 <_ZN9Character20animationPlayerStartEv+0x94>
  592fa0:	e59f2078 	ldr	r2, [pc, #120]	; 593020 <_ZN9Character20animationPlayerStartEv+0x9c>
  592fa4:	e3a04000 	mov	r4, #0	; 0x0
  592fa8:	e3073abc 	movw	r3, #31420	; 0x7abc
  592fac:	e5804ae0 	str	r4, [r0, #2784]
  592fb0:	e79f2002 	ldr	r2, [pc, r2]
  592fb4:	e5804ae8 	str	r4, [r0, #2792]
  592fb8:	e5804aec 	str	r4, [r0, #2796]
  592fbc:	e3403001 	movt	r3, #1	; 0x1
  592fc0:	e5922000 	ldr	r2, [r2]
  592fc4:	e7923003 	ldr	r3, [r2, r3]
  592fc8:	e593301c 	ldr	r3, [r3, #28]
  592fcc:	e1a00003 	mov	r0, r3
  592fd0:	e5933000 	ldr	r3, [r3]
  592fd4:	e1a0e00f 	mov	lr, pc
  592fd8:	e593f010 	ldr	pc, [r3, #16]
  592fdc:	e5850ae4 	str	r0, [r5, #2788]
  592fe0:	e59f003c 	ldr	r0, [pc, #60]	; 593024 <_ZN9Character20animationPlayerStartEv+0xa0>
  592fe4:	e08f0000 	add	r0, pc, r0
  592fe8:	eb0dc7c6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592fec:	e5952ad4 	ldr	r2, [r5, #2772]
  592ff0:	e5951ae0 	ldr	r1, [r5, #2784]
  592ff4:	e1a00005 	mov	r0, r5
  592ff8:	e59fc028 	ldr	ip, [pc, #40]	; 593028 <_ZN9Character20animationPlayerStartEv+0xa4>
  592ffc:	e595352c 	ldr	r3, [r5, #1324]
  593000:	e7921101 	ldr	r1, [r2, r1, lsl #2]
  593004:	e79fc00c 	ldr	ip, [pc, ip]
  593008:	e5952524 	ldr	r2, [r5, #1316]
  59300c:	e58d4004 	str	r4, [sp, #4]
  593010:	e58dc000 	str	ip, [sp]
  593014:	ebff9099 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  593018:	e28dd00c 	add	sp, sp, #12	; 0xc
  59301c:	e8bd8030 	pop	{r4, r5, pc}
  593020:	008f6cd4 	.word	0x008f6cd4
  593024:	007bc71c 	.word	0x007bc71c
  593028:	008f2f78 	.word	0x008f2f78
