/* _ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE
 * DP_Melee::onKeyboardInput(glf::KeyboardEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25257
 * Address: 0x005281b4  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Melee
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25257
 * Status: analysis listing
 */

005281b4 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE>:
  5281b4:	e92d4030 	push	{r4, r5, lr}
  5281b8:	e1a04001 	mov	r4, r1
  5281bc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5281c0:	e1a05000 	mov	r5, r0
  5281c4:	eb000502 	bl	5295d4 <_ZN12DebugProfile15onKeyboardInputERKN3glf13KeyboardEventE>
  5281c8:	e5943014 	ldr	r3, [r4, #20]
  5281cc:	e2433001 	sub	r3, r3, #1	; 0x1
  5281d0:	e3530004 	cmp	r3, #4	; 0x4
  5281d4:	908ff103 	addls	pc, pc, r3, lsl #2
  5281d8:	ea000007 	b	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  5281dc:	ea000008 	b	528204 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x50>
  5281e0:	ea00000e 	b	528220 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x6c>
  5281e4:	ea000013 	b	528238 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x84>
  5281e8:	ea00002a 	b	528298 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0xe4>
  5281ec:	eaffffff 	b	5281f0 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x3c>
  5281f0:	ebff64eb 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5281f4:	e3a01001 	mov	r1, #1	; 0x1
  5281f8:	ebff6f74 	bl	503fd0 <_ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE>
  5281fc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  528200:	e8bd8030 	pop	{r4, r5, pc}
  528204:	e1d430b0 	ldrh	r3, [r4]
  528208:	e35300cd 	cmp	r3, #205	; 0xcd
  52820c:	1afffffa 	bne	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528210:	e3a00006 	mov	r0, #6	; 0x6
  528214:	ebfe61ba 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  528218:	e585000c 	str	r0, [r5, #12]
  52821c:	eafffff6 	b	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528220:	e1d430b0 	ldrh	r3, [r4]
  528224:	e35300cd 	cmp	r3, #205	; 0xcd
  528228:	1afffff3 	bne	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  52822c:	e3a00f4a 	mov	r0, #296	; 0x128
  528230:	ebfe61b3 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  528234:	eafffff0 	b	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528238:	e595500c 	ldr	r5, [r5, #12]
  52823c:	e3550000 	cmp	r5, #0	; 0x0
  528240:	0affffed 	beq	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528244:	e1d430b0 	ldrh	r3, [r4]
  528248:	e35300cd 	cmp	r3, #205	; 0xcd
  52824c:	1affffea 	bne	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528250:	e59f3050 	ldr	r3, [pc, #80]	; 5282a8 <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0xf4>
  528254:	e28d400c 	add	r4, sp, #12	; 0xc
  528258:	e1a00004 	mov	r0, r4
  52825c:	e79f3003 	ldr	r3, [pc, r3]
  528260:	e5933000 	ldr	r3, [r3]
  528264:	e1a01003 	mov	r1, r3
  528268:	e5933000 	ldr	r3, [r3]
  52826c:	e1a0e00f 	mov	lr, pc
  528270:	e593f06c 	ldr	pc, [r3, #108]
  528274:	e1a00005 	mov	r0, r5
  528278:	e1a01004 	mov	r1, r4
  52827c:	e3a02064 	mov	r2, #100	; 0x64
  528280:	e3a03001 	mov	r3, #1	; 0x1
  528284:	e3a0c000 	mov	ip, #0	; 0x0
  528288:	e58dc004 	str	ip, [sp, #4]
  52828c:	e58dc000 	str	ip, [sp]
  528290:	eb012417 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  528294:	eaffffd8 	b	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  528298:	ebff64c1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  52829c:	e3a01000 	mov	r1, #0	; 0x0
  5282a0:	ebff6f4a 	bl	503fd0 <_ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE>
  5282a4:	eaffffd4 	b	5281fc <_ZN8DP_Melee15onKeyboardInputERKN3glf13KeyboardEventE+0x48>
  5282a8:	00960990 	.word	0x00960990
