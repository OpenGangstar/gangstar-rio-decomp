/* _ZN7Vehicle14_cleanupSoundsEb
 * Vehicle::_cleanupSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7948
 * Address: 0x00626fb4  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7948
 * Status: analysis listing
 */

00626fb4 <_ZN7Vehicle14_cleanupSoundsEb>:
  626fb4:	e59f322c 	ldr	r3, [pc, #556]	; 6271e8 <_ZN7Vehicle14_cleanupSoundsEb+0x234>
  626fb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  626fbc:	e79f7003 	ldr	r7, [pc, r3]
  626fc0:	e24dd014 	sub	sp, sp, #20	; 0x14
  626fc4:	e1a04000 	mov	r4, r0
  626fc8:	e5975000 	ldr	r5, [r7]
  626fcc:	e1a06001 	mov	r6, r1
  626fd0:	e3550000 	cmp	r5, #0	; 0x0
  626fd4:	0a000076 	beq	6271b4 <_ZN7Vehicle14_cleanupSoundsEb+0x200>
  626fd8:	e59437d0 	ldr	r3, [r4, #2000]
  626fdc:	e3530000 	cmp	r3, #0	; 0x0
  626fe0:	da00001b 	ble	627054 <_ZN7Vehicle14_cleanupSoundsEb+0xa0>
  626fe4:	e59437dc 	ldr	r3, [r4, #2012]
  626fe8:	e5932000 	ldr	r2, [r3]
  626fec:	e3520000 	cmp	r2, #0	; 0x0
  626ff0:	0a000017 	beq	627054 <_ZN7Vehicle14_cleanupSoundsEb+0xa0>
  626ff4:	e5947364 	ldr	r7, [r4, #868]
  626ff8:	e3570000 	cmp	r7, #0	; 0x0
  626ffc:	0a000012 	beq	62704c <_ZN7Vehicle14_cleanupSoundsEb+0x98>
  627000:	e28d8004 	add	r8, sp, #4	; 0x4
  627004:	e5943000 	ldr	r3, [r4]
  627008:	e1a00008 	mov	r0, r8
  62700c:	e1a01004 	mov	r1, r4
  627010:	e1a0e00f 	mov	lr, pc
  627014:	e593f06c 	ldr	pc, [r3, #108]
  627018:	e59437d0 	ldr	r3, [r4, #2000]
  62701c:	e1a00007 	mov	r0, r7
  627020:	e1a01008 	mov	r1, r8
  627024:	e3530000 	cmp	r3, #0	; 0x0
  627028:	d3a02000 	movle	r2, #0	; 0x0
  62702c:	c59437dc 	ldrgt	r3, [r4, #2012]
  627030:	c5932000 	ldrgt	r2, [r3]
  627034:	ebf87f36 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  627038:	e59437d0 	ldr	r3, [r4, #2000]
  62703c:	e3530000 	cmp	r3, #0	; 0x0
  627040:	d3a00000 	movle	r0, #0	; 0x0
  627044:	c59437dc 	ldrgt	r3, [r4, #2012]
  627048:	da000000 	ble	627050 <_ZN7Vehicle14_cleanupSoundsEb+0x9c>
  62704c:	e5930000 	ldr	r0, [r3]
  627050:	ebfd49bc 	bl	579748 <_ZN9Character12stopShootingEv>
  627054:	e1a00004 	mov	r0, r4
  627058:	ebffe2e4 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  62705c:	e3500000 	cmp	r0, #0	; 0x0
  627060:	0a00003b 	beq	627154 <_ZN7Vehicle14_cleanupSoundsEb+0x1a0>
  627064:	e59530c0 	ldr	r3, [r5, #192]
  627068:	e2847b01 	add	r7, r4, #1024	; 0x400
  62706c:	e2877008 	add	r7, r7, #8	; 0x8
  627070:	e1a00005 	mov	r0, r5
  627074:	e1a01007 	mov	r1, r7
  627078:	e3a02000 	mov	r2, #0	; 0x0
  62707c:	e58433a4 	str	r3, [r4, #932]
  627080:	e284ae43 	add	sl, r4, #1072	; 0x430
  627084:	e2848fee 	add	r8, r4, #952	; 0x3b8
  627088:	e2849e3e 	add	r9, r4, #992	; 0x3e0
  62708c:	ebfc690c 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  627090:	e1a00005 	mov	r0, r5
  627094:	e1a0100a 	mov	r1, sl
  627098:	e3a02000 	mov	r2, #0	; 0x0
  62709c:	ebfc6908 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6270a0:	e3a03000 	mov	r3, #0	; 0x0
  6270a4:	e5c435d1 	strb	r3, [r4, #1489]
  6270a8:	e5c435d0 	strb	r3, [r4, #1488]
  6270ac:	e3a0b000 	mov	fp, #0	; 0x0
  6270b0:	e5943000 	ldr	r3, [r4]
  6270b4:	e584b590 	str	fp, [r4, #1424]
  6270b8:	e1a00004 	mov	r0, r4
  6270bc:	e1a0e00f 	mov	lr, pc
  6270c0:	e593f104 	ldr	pc, [r3, #260]
  6270c4:	e156000b 	cmp	r6, fp
  6270c8:	0a000002 	beq	6270d8 <_ZN7Vehicle14_cleanupSoundsEb+0x124>
  6270cc:	e5d431e8 	ldrb	r3, [r4, #488]
  6270d0:	e153000b 	cmp	r3, fp
  6270d4:	1a00002c 	bne	62718c <_ZN7Vehicle14_cleanupSoundsEb+0x1d8>
  6270d8:	e2846e5f 	add	r6, r4, #1520	; 0x5f0
  6270dc:	e1a00005 	mov	r0, r5
  6270e0:	e2866008 	add	r6, r6, #8	; 0x8
  6270e4:	e1a01006 	mov	r1, r6
  6270e8:	ebfc6cbc 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  6270ec:	e3500000 	cmp	r0, #0	; 0x0
  6270f0:	0a000003 	beq	627104 <_ZN7Vehicle14_cleanupSoundsEb+0x150>
  6270f4:	e1a00005 	mov	r0, r5
  6270f8:	e1a01006 	mov	r1, r6
  6270fc:	e3a02000 	mov	r2, #0	; 0x0
  627100:	ebfc68ef 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  627104:	e1a01007 	mov	r1, r7
  627108:	e1a00005 	mov	r0, r5
  62710c:	ebfc684f 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  627110:	e1a00005 	mov	r0, r5
  627114:	e1a0100a 	mov	r1, sl
  627118:	ebfc684c 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  62711c:	e1a00005 	mov	r0, r5
  627120:	e1a01008 	mov	r1, r8
  627124:	ebfc6849 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  627128:	e1a00005 	mov	r0, r5
  62712c:	e1a01009 	mov	r1, r9
  627130:	ebfc6846 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  627134:	e1a00005 	mov	r0, r5
  627138:	e1a01006 	mov	r1, r6
  62713c:	ebfc6843 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  627140:	e1a00005 	mov	r0, r5
  627144:	e2841e62 	add	r1, r4, #1568	; 0x620
  627148:	ebfc6840 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  62714c:	e28dd014 	add	sp, sp, #20	; 0x14
  627150:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  627154:	e2848fee 	add	r8, r4, #952	; 0x3b8
  627158:	e1a00005 	mov	r0, r5
  62715c:	e1a01008 	mov	r1, r8
  627160:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  627164:	e2849e3e 	add	r9, r4, #992	; 0x3e0
  627168:	ebfc68d5 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  62716c:	e2847b01 	add	r7, r4, #1024	; 0x400
  627170:	e1a00005 	mov	r0, r5
  627174:	e1a01009 	mov	r1, r9
  627178:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  62717c:	ebfc68d0 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  627180:	e2877008 	add	r7, r7, #8	; 0x8
  627184:	e284ae43 	add	sl, r4, #1072	; 0x430
  627188:	eaffffc7 	b	6270ac <_ZN7Vehicle14_cleanupSoundsEb+0xf8>
  62718c:	e2846d07 	add	r6, r4, #448	; 0x1c0
  627190:	e3a02000 	mov	r2, #0	; 0x0
  627194:	e1a00005 	mov	r0, r5
  627198:	e1a01006 	mov	r1, r6
  62719c:	ebfc68c8 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6271a0:	e1a00005 	mov	r0, r5
  6271a4:	e1a01006 	mov	r1, r6
  6271a8:	ebfc6828 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  6271ac:	e5c4b1e8 	strb	fp, [r4, #488]
  6271b0:	eaffffc8 	b	6270d8 <_ZN7Vehicle14_cleanupSoundsEb+0x124>
  6271b4:	eb0ba547 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  6271b8:	e59f102c 	ldr	r1, [pc, #44]	; 6271ec <_ZN7Vehicle14_cleanupSoundsEb+0x238>
  6271bc:	e30021df 	movw	r2, #479	; 0x1df
  6271c0:	e3a03001 	mov	r3, #1	; 0x1
  6271c4:	e08f1001 	add	r1, pc, r1
  6271c8:	e1a08000 	mov	r8, r0
  6271cc:	e3a00f56 	mov	r0, #344	; 0x158
  6271d0:	ebf59435 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6271d4:	e1a01008 	mov	r1, r8
  6271d8:	e1a05000 	mov	r5, r0
  6271dc:	ebfc650b 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  6271e0:	e5875000 	str	r5, [r7]
  6271e4:	eaffff7b 	b	626fd8 <_ZN7Vehicle14_cleanupSoundsEb+0x24>
  6271e8:	0085ffbc 	.word	0x0085ffbc
  6271ec:	00702d74 	.word	0x00702d74
