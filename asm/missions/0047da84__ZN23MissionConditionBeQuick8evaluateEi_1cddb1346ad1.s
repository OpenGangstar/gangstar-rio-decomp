/* _ZN23MissionConditionBeQuick8evaluateEi
 * MissionConditionBeQuick::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2693
 * Address: 0x0047da84  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2693
 * Status: analysis listing
 */

0047da84 <_ZN23MissionConditionBeQuick8evaluateEi>:
  47da84:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  47da88:	e5903004 	ldr	r3, [r0, #4]
  47da8c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47da90:	e1a04000 	mov	r4, r0
  47da94:	e3530000 	cmp	r3, #0	; 0x0
  47da98:	e1a05001 	mov	r5, r1
  47da9c:	da000038 	ble	47db84 <_ZN23MissionConditionBeQuick8evaluateEi+0x100>
  47daa0:	ebfceec5 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  47daa4:	e2506000 	subs	r6, r0, #0	; 0x0
  47daa8:	0a000028 	beq	47db50 <_ZN23MissionConditionBeQuick8evaluateEi+0xcc>
  47daac:	ebfc4bd6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47dab0:	e5903004 	ldr	r3, [r0, #4]
  47dab4:	e3530000 	cmp	r3, #0	; 0x0
  47dab8:	0a00001e 	beq	47db38 <_ZN23MissionConditionBeQuick8evaluateEi+0xb4>
  47dabc:	ebfc4bd2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47dac0:	e3046dd3 	movw	r6, #19923	; 0x4dd3
  47dac4:	e594c004 	ldr	ip, [r4, #4]
  47dac8:	e3416062 	movt	r6, #4194	; 0x1062
  47dacc:	e30b2273 	movw	r2, #45683	; 0xb273
  47dad0:	e3088889 	movw	r8, #34953	; 0x8889
  47dad4:	e34425e7 	movt	r2, #17895	; 0x45e7
  47dad8:	e3488888 	movt	r8, #34952	; 0x8888
  47dadc:	e0c63c96 	smull	r3, r6, r6, ip
  47dae0:	e1a0efcc 	asr	lr, ip, #31
  47dae4:	e0c27c92 	smull	r7, r2, r2, ip
  47dae8:	e3a07ffa 	mov	r7, #1000	; 0x3e8
  47daec:	e3063667 	movw	r3, #26215	; 0x6667
  47daf0:	e3a01001 	mov	r1, #1	; 0x1
  47daf4:	e06e6346 	rsb	r6, lr, r6, asr #6
  47daf8:	e3463666 	movt	r3, #26214	; 0x6666
  47dafc:	e06cc697 	mls	ip, r7, r6, ip
  47db00:	e06e2742 	rsb	r2, lr, r2, asr #14
  47db04:	e0c8a698 	smull	sl, r8, r8, r6
  47db08:	e1a07fc6 	asr	r7, r6, #31
  47db0c:	e0888006 	add	r8, r8, r6
  47db10:	e1a0efcc 	asr	lr, ip, #31
  47db14:	e0ccac93 	smull	sl, ip, r3, ip
  47db18:	e06732c8 	rsb	r3, r7, r8, asr #5
  47db1c:	e1a07303 	lsl	r7, r3, #6
  47db20:	e0473103 	sub	r3, r7, r3, lsl #2
  47db24:	e0633006 	rsb	r3, r3, r6
  47db28:	e06ec14c 	rsb	ip, lr, ip, asr #2
  47db2c:	e5900004 	ldr	r0, [r0, #4]
  47db30:	e58dc000 	str	ip, [sp]
  47db34:	eb04fe25 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47db38:	e5943004 	ldr	r3, [r4, #4]
  47db3c:	e3a00001 	mov	r0, #1	; 0x1
  47db40:	e0655003 	rsb	r5, r5, r3
  47db44:	e5845004 	str	r5, [r4, #4]
  47db48:	e28dd00c 	add	sp, sp, #12	; 0xc
  47db4c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  47db50:	ebfc4bad 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47db54:	e5903004 	ldr	r3, [r0, #4]
  47db58:	e3530000 	cmp	r3, #0	; 0x0
  47db5c:	0a000006 	beq	47db7c <_ZN23MissionConditionBeQuick8evaluateEi+0xf8>
  47db60:	ebfc4ba9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47db64:	e1a01006 	mov	r1, r6
  47db68:	e1a02006 	mov	r2, r6
  47db6c:	e1a03006 	mov	r3, r6
  47db70:	e5900004 	ldr	r0, [r0, #4]
  47db74:	e58d6000 	str	r6, [sp]
  47db78:	eb04fe14 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47db7c:	e3a00001 	mov	r0, #1	; 0x1
  47db80:	eafffff0 	b	47db48 <_ZN23MissionConditionBeQuick8evaluateEi+0xc4>
  47db84:	ebfc4ba0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47db88:	e5903004 	ldr	r3, [r0, #4]
  47db8c:	e3530000 	cmp	r3, #0	; 0x0
  47db90:	0a000007 	beq	47dbb4 <_ZN23MissionConditionBeQuick8evaluateEi+0x130>
  47db94:	ebfc4b9c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47db98:	e3a0c000 	mov	ip, #0	; 0x0
  47db9c:	e1a0100c 	mov	r1, ip
  47dba0:	e1a0200c 	mov	r2, ip
  47dba4:	e1a0300c 	mov	r3, ip
  47dba8:	e5900004 	ldr	r0, [r0, #4]
  47dbac:	e58dc000 	str	ip, [sp]
  47dbb0:	eb04fe06 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47dbb4:	e5940008 	ldr	r0, [r4, #8]
  47dbb8:	eb03680b 	bl	557bec <_ZN13ScriptManager18setFailureScriptIDEi>
  47dbbc:	e3a00000 	mov	r0, #0	; 0x0
  47dbc0:	eaffffe0 	b	47db48 <_ZN23MissionConditionBeQuick8evaluateEi+0xc4>
