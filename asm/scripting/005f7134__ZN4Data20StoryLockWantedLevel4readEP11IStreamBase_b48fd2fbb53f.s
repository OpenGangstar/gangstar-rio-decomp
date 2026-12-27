/* _ZN4Data20StoryLockWantedLevel4readEP11IStreamBase
 * Data::StoryLockWantedLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9023
 * Address: 0x005f7134  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryLockWantedLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9023
 * Status: analysis listing
 */

005f7134 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase>:
  5f7134:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f7138:	e2807004 	add	r7, r0, #4	; 0x4
  5f713c:	e1a04001 	mov	r4, r1
  5f7140:	e1a05000 	mov	r5, r0
  5f7144:	e591c000 	ldr	ip, [r1]
  5f7148:	e3a02004 	mov	r2, #4	; 0x4
  5f714c:	e3a03000 	mov	r3, #0	; 0x0
  5f7150:	e1a00001 	mov	r0, r1
  5f7154:	e1a01007 	mov	r1, r7
  5f7158:	e285600c 	add	r6, r5, #12	; 0xc
  5f715c:	e1a0e00f 	mov	lr, pc
  5f7160:	e59cf014 	ldr	pc, [ip, #20]
  5f7164:	e1a00007 	mov	r0, r7
  5f7168:	ebfd4396 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f716c:	e594c000 	ldr	ip, [r4]
  5f7170:	e3a02001 	mov	r2, #1	; 0x1
  5f7174:	e3a03000 	mov	r3, #0	; 0x0
  5f7178:	e1a00004 	mov	r0, r4
  5f717c:	e2851008 	add	r1, r5, #8	; 0x8
  5f7180:	e1a0e00f 	mov	lr, pc
  5f7184:	e59cf014 	ldr	pc, [ip, #20]
  5f7188:	e594c000 	ldr	ip, [r4]
  5f718c:	e3a02004 	mov	r2, #4	; 0x4
  5f7190:	e3a03000 	mov	r3, #0	; 0x0
  5f7194:	e1a00004 	mov	r0, r4
  5f7198:	e1a01006 	mov	r1, r6
  5f719c:	e1a0e00f 	mov	lr, pc
  5f71a0:	e59cf014 	ldr	pc, [ip, #20]
  5f71a4:	e2855010 	add	r5, r5, #16	; 0x10
  5f71a8:	e1a00006 	mov	r0, r6
  5f71ac:	ebfd4385 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f71b0:	e1a00004 	mov	r0, r4
  5f71b4:	e594c000 	ldr	ip, [r4]
  5f71b8:	e1a01005 	mov	r1, r5
  5f71bc:	e3a02004 	mov	r2, #4	; 0x4
  5f71c0:	e3a03000 	mov	r3, #0	; 0x0
  5f71c4:	e1a0e00f 	mov	lr, pc
  5f71c8:	e59cf014 	ldr	pc, [ip, #20]
  5f71cc:	e1a00005 	mov	r0, r5
  5f71d0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5f71d4:	eafd437b 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
