/* _Z17DeletePreferencesb
 * DeletePreferences(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12357
 * Address: 0x003bb008  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DeletePreferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12357
 * Status: analysis listing
 */

003bb008 <_Z17DeletePreferencesb>:
  3bb008:	e59f3080 	ldr	r3, [pc, #128]	; 3bb090 <_Z17DeletePreferencesb+0x88>
  3bb00c:	e92d4030 	push	{r4, r5, lr}
  3bb010:	e79f3003 	ldr	r3, [pc, r3]
  3bb014:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3bb018:	e5d33000 	ldrb	r3, [r3]
  3bb01c:	e3530000 	cmp	r3, #0	; 0x0
  3bb020:	0a000018 	beq	3bb088 <_Z17DeletePreferencesb+0x80>
  3bb024:	e59f3068 	ldr	r3, [pc, #104]	; 3bb094 <_Z17DeletePreferencesb+0x8c>
  3bb028:	e1a0400d 	mov	r4, sp
  3bb02c:	e79f0003 	ldr	r0, [pc, r3]
  3bb030:	eb029365 	bl	45fdcc <_ZN18AchievementManager6DeleteEv>
  3bb034:	e59f305c 	ldr	r3, [pc, #92]	; 3bb098 <_Z17DeletePreferencesb+0x90>
  3bb038:	e3a01000 	mov	r1, #0	; 0x0
  3bb03c:	e79f5003 	ldr	r5, [pc, r3]
  3bb040:	e5950000 	ldr	r0, [r5]
  3bb044:	eb03f1a5 	bl	4b76e0 <_ZN6Player13setReputationEi>
  3bb048:	e3a02001 	mov	r2, #1	; 0x1
  3bb04c:	e3a01000 	mov	r1, #0	; 0x0
  3bb050:	e5950000 	ldr	r0, [r5]
  3bb054:	eb03f234 	bl	4b792c <_ZN6Player8setLevelEib>
  3bb058:	e1a0000d 	mov	r0, sp
  3bb05c:	eb026a6f 	bl	455a20 <_ZN11PreferencesC1Ev>
  3bb060:	eb027098 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  3bb064:	e1a01000 	mov	r1, r0
  3bb068:	e1a0000d 	mov	r0, sp
  3bb06c:	eb0270b0 	bl	457334 <_ZN11Preferences10DeleteFileEPKc>
  3bb070:	eb027094 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  3bb074:	e1a01000 	mov	r1, r0
  3bb078:	e1a0000d 	mov	r0, sp
  3bb07c:	eb026a95 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  3bb080:	e1a0000d 	mov	r0, sp
  3bb084:	eb026a7f 	bl	455a88 <_ZN11PreferencesD1Ev>
  3bb088:	e28dd00c 	add	sp, sp, #12	; 0xc
  3bb08c:	e8bd8030 	pop	{r4, r5, pc}
  3bb090:	00ace034 	.word	0x00ace034
  3bb094:	00acbae8 	.word	0x00acbae8
  3bb098:	00acdbb0 	.word	0x00acdbb0
