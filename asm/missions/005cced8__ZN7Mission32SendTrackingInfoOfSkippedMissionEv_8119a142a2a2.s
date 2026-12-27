/* _ZN7Mission32SendTrackingInfoOfSkippedMissionEv
 * Mission::SendTrackingInfoOfSkippedMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24876
 * Address: 0x005cced8  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 24876
 * Status: analysis listing
 */

005cced8 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv>:
  5cced8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ccedc:	ed2d8b02 	vstmdb	sp!, {d8}
  5ccee0:	e24dd018 	sub	sp, sp, #24	; 0x18
  5ccee4:	e1a05000 	mov	r5, r0
  5ccee8:	eb000033 	bl	5ccfbc <_ZNK7Mission26getCurrentTrackMissionTypeEv>
  5cceec:	e2508000 	subs	r8, r0, #0	; 0x0
  5ccef0:	0a00002b 	beq	5ccfa4 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv+0xcc>
  5ccef4:	e59f20b4 	ldr	r2, [pc, #180]	; 5ccfb0 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv+0xd8>
  5ccef8:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ccefc:	e3403001 	movt	r3, #1	; 0x1
  5ccf00:	e79f2002 	ldr	r2, [pc, r2]
  5ccf04:	e5922000 	ldr	r2, [r2]
  5ccf08:	e7923003 	ldr	r3, [r2, r3]
  5ccf0c:	e593301c 	ldr	r3, [r3, #28]
  5ccf10:	e1a00003 	mov	r0, r3
  5ccf14:	e5933000 	ldr	r3, [r3]
  5ccf18:	e1a0e00f 	mov	lr, pc
  5ccf1c:	e593f010 	ldr	pc, [r3, #16]
  5ccf20:	e59f208c 	ldr	r2, [pc, #140]	; 5ccfb4 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv+0xdc>
  5ccf24:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  5ccf28:	e79f2002 	ldr	r2, [pc, r2]
  5ccf2c:	e3413062 	movt	r3, #4194	; 0x1062
  5ccf30:	e5926000 	ldr	r6, [r2]
  5ccf34:	e0666000 	rsb	r6, r6, r0
  5ccf38:	e0862693 	umull	r2, r6, r3, r6
  5ccf3c:	eb198f37 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5ccf40:	edd58a30 	flds	s17, [r5, #192]
  5ccf44:	ed958a2f 	flds	s16, [r5, #188]
  5ccf48:	e59f3068 	ldr	r3, [pc, #104]	; 5ccfb8 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv+0xe0>
  5ccf4c:	e5951014 	ldr	r1, [r5, #20]
  5ccf50:	e5952070 	ldr	r2, [r5, #112]
  5ccf54:	e79f3003 	ldr	r3, [pc, r3]
  5ccf58:	e5933000 	ldr	r3, [r3]
  5ccf5c:	e7922101 	ldr	r2, [r2, r1, lsl #2]
  5ccf60:	e1a06326 	lsr	r6, r6, #6
  5ccf64:	e593567c 	ldr	r5, [r3, #1660]
  5ccf68:	e5927034 	ldr	r7, [r2, #52]
  5ccf6c:	e2855001 	add	r5, r5, #1	; 0x1
  5ccf70:	e1a04000 	mov	r4, r0
  5ccf74:	e1a00003 	mov	r0, r3
  5ccf78:	ebfba0ed 	bl	4b5334 <_ZN6Player7getCashEv>
  5ccf7c:	e1a01008 	mov	r1, r8
  5ccf80:	e1a02007 	mov	r2, r7
  5ccf84:	e302332e 	movw	r3, #9006	; 0x232e
  5ccf88:	e58d6000 	str	r6, [sp]
  5ccf8c:	ed8d8a02 	fsts	s16, [sp, #8]
  5ccf90:	e58d5004 	str	r5, [sp, #4]
  5ccf94:	edcd8a03 	fsts	s17, [sp, #12]
  5ccf98:	e58d0010 	str	r0, [sp, #16]
  5ccf9c:	e1a00004 	mov	r0, r4
  5ccfa0:	eb0004c4 	bl	5ce2b8 <_ZNK7Mission17getMissionChapterEi+0x12a0>
  5ccfa4:	e28dd018 	add	sp, sp, #24	; 0x18
  5ccfa8:	ecbd8b02 	vldmia	sp!, {d8}
  5ccfac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5ccfb0:	008bcd84 	.word	0x008bcd84
  5ccfb4:	008b9620 	.word	0x008b9620
  5ccfb8:	008bbc98 	.word	0x008bbc98
