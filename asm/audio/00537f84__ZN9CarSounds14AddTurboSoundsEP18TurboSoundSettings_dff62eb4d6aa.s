/* _ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings
 * CarSounds::AddTurboSounds(TurboSoundSettings*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5050
 * Address: 0x00537f84  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5050
 * Status: analysis listing
 */

00537f84 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings>:
  537f84:	e92d4070 	push	{r4, r5, r6, lr}
  537f88:	e5d03008 	ldrb	r3, [r0, #8]
  537f8c:	e1a04000 	mov	r4, r0
  537f90:	e1a06001 	mov	r6, r1
  537f94:	e3530000 	cmp	r3, #0	; 0x0
  537f98:	08bd8070 	popeq	{r4, r5, r6, pc}
  537f9c:	e5902044 	ldr	r2, [r0, #68]
  537fa0:	ee062a90 	fmsr	s13, r2
  537fa4:	eef87ae6 	fsitos	s15, s13
  537fa8:	ed9f7a6c 	flds	s14, [pc, #432]
  537fac:	e3a03001 	mov	r3, #1	; 0x1
  537fb0:	e5c03850 	strb	r3, [r0, #2128]
  537fb4:	e5d13044 	ldrb	r3, [r1, #68]
  537fb8:	e5901048 	ldr	r1, [r0, #72]
  537fbc:	e3530000 	cmp	r3, #0	; 0x0
  537fc0:	1580291c 	strne	r2, [r0, #2332]
  537fc4:	e5c038c4 	strb	r3, [r0, #2244]
  537fc8:	e5801854 	str	r1, [r0, #2132]
  537fcc:	e2861008 	add	r1, r6, #8	; 0x8
  537fd0:	ee676a87 	fmuls	s13, s15, s14
  537fd4:	ed9f7a62 	flds	s14, [pc, #392]
  537fd8:	ee276a87 	fmuls	s12, s15, s14
  537fdc:	ed9f7a61 	flds	s14, [pc, #388]
  537fe0:	ee277a87 	fmuls	s14, s15, s14
  537fe4:	eefd7ac6 	ftosizs	s15, s12
  537fe8:	eebd7ac7 	ftosizs	s14, s14
  537fec:	ee173a90 	fmrs	r3, s15
  537ff0:	e58038b4 	str	r3, [r0, #2228]
  537ff4:	eefd7ae6 	ftosizs	s15, s13
  537ff8:	ee173a10 	fmrs	r3, s14
  537ffc:	e58038bc 	str	r3, [r0, #2236]
  538000:	ee173a90 	fmrs	r3, s15
  538004:	e58038c0 	str	r3, [r0, #2240]
  538008:	13a03000 	movne	r3, #0	; 0x0
  53800c:	15803920 	strne	r3, [r0, #2336]
  538010:	e2800e86 	add	r0, r0, #2144	; 0x860
  538014:	eb0f8177 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538018:	eeb77a00 	fconsts	s14, #112
  53801c:	edd67a0c 	flds	s15, [r6, #48]
  538020:	e5d438c4 	ldrb	r3, [r4, #2244]
  538024:	e3530000 	cmp	r3, #0	; 0x0
  538028:	ee777a67 	fsubs	s15, s14, s15
  53802c:	ee173a90 	fmrs	r3, s15
  538030:	e58438b0 	str	r3, [r4, #2224]
  538034:	edd67a0e 	flds	s15, [r6, #56]
  538038:	ee173a90 	fmrs	r3, s15
  53803c:	e58438b8 	str	r3, [r4, #2232]
  538040:	1a00003a 	bne	538130 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x1ac>
  538044:	e596307c 	ldr	r3, [r6, #124]
  538048:	e3530000 	cmp	r3, #0	; 0x0
  53804c:	e5843924 	str	r3, [r4, #2340]
  538050:	d8bd8070 	pople	{r4, r5, r6, pc}
  538054:	e3a05000 	mov	r5, #0	; 0x0
  538058:	e3e03000 	mvn	r3, #0	; 0x0
  53805c:	e58439c8 	str	r3, [r4, #2504]
  538060:	e0851105 	add	r1, r5, r5, lsl #2
  538064:	e2855001 	add	r5, r5, #1	; 0x1
  538068:	e1a01181 	lsl	r1, r1, #3
  53806c:	e2810e92 	add	r0, r1, #2336	; 0x920
  538070:	e2811080 	add	r1, r1, #128	; 0x80
  538074:	e2800008 	add	r0, r0, #8	; 0x8
  538078:	e0861001 	add	r1, r6, r1
  53807c:	e0840000 	add	r0, r4, r0
  538080:	eb0f815c 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538084:	e5943924 	ldr	r3, [r4, #2340]
  538088:	e1530005 	cmp	r3, r5
  53808c:	cafffff3 	bgt	538060 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0xdc>
  538090:	e2833001 	add	r3, r3, #1	; 0x1
  538094:	e1a00103 	lsl	r0, r3, #2
  538098:	ebf9514c 	bl	38c5d0 <_Z8VoxAllocj>
  53809c:	e5943048 	ldr	r3, [r4, #72]
  5380a0:	e5843858 	str	r3, [r4, #2136]
  5380a4:	e3a03000 	mov	r3, #0	; 0x0
  5380a8:	e58409cc 	str	r0, [r4, #2508]
  5380ac:	e5803000 	str	r3, [r0]
  5380b0:	e59439cc 	ldr	r3, [r4, #2508]
  5380b4:	e5941044 	ldr	r1, [r4, #68]
  5380b8:	e5942924 	ldr	r2, [r4, #2340]
  5380bc:	e7831102 	str	r1, [r3, r2, lsl #2]
  5380c0:	ed947a11 	flds	s14, [r4, #68]
  5380c4:	e5943924 	ldr	r3, [r4, #2340]
  5380c8:	eeb87ac7 	fsitos	s14, s14
  5380cc:	ee063a90 	fmsr	s13, r3
  5380d0:	e2531001 	subs	r1, r3, #1	; 0x1
  5380d4:	eef87ae6 	fsitos	s15, s13
  5380d8:	eec77a27 	fdivs	s15, s14, s15
  5380dc:	eefd7ae7 	ftosizs	s15, s15
  5380e0:	ee175a90 	fmrs	r5, s15
  5380e4:	0a00000a 	beq	538114 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x190>
  5380e8:	e1a01101 	lsl	r1, r1, #2
  5380ec:	e1a02103 	lsl	r2, r3, #2
  5380f0:	e59409cc 	ldr	r0, [r4, #2508]
  5380f4:	e2433001 	sub	r3, r3, #1	; 0x1
  5380f8:	e3530001 	cmp	r3, #1	; 0x1
  5380fc:	e790c002 	ldr	ip, [r0, r2]
  538100:	e2422004 	sub	r2, r2, #4	; 0x4
  538104:	e065c00c 	rsb	ip, r5, ip
  538108:	e780c001 	str	ip, [r0, r1]
  53810c:	e2411004 	sub	r1, r1, #4	; 0x4
  538110:	1afffff6 	bne	5380f0 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x16c>
  538114:	edd67a40 	flds	s15, [r6, #256]
  538118:	ee173a90 	fmrs	r3, s15
  53811c:	e58439d4 	str	r3, [r4, #2516]
  538120:	edd67a3f 	flds	s15, [r6, #252]
  538124:	ee173a90 	fmrs	r3, s15
  538128:	e58439d0 	str	r3, [r4, #2512]
  53812c:	e8bd8070 	pop	{r4, r5, r6, pc}
  538130:	e2840d23 	add	r0, r4, #2240	; 0x8c0
  538134:	e2861048 	add	r1, r6, #72	; 0x48
  538138:	e2800008 	add	r0, r0, #8	; 0x8
  53813c:	eb0f812d 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  538140:	edd67a1c 	flds	s15, [r6, #112]
  538144:	ee173a90 	fmrs	r3, s15
  538148:	e5843918 	str	r3, [r4, #2328]
  53814c:	e596307c 	ldr	r3, [r6, #124]
  538150:	e3530000 	cmp	r3, #0	; 0x0
  538154:	e5843924 	str	r3, [r4, #2340]
  538158:	caffffbd 	bgt	538054 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0xd0>
  53815c:	e8bd8070 	pop	{r4, r5, r6, pc}
  538160:	3da3d70a 	.word	0x3da3d70a
  538164:	3e99999a 	.word	0x3e99999a
  538168:	3f19999a 	.word	0x3f19999a
