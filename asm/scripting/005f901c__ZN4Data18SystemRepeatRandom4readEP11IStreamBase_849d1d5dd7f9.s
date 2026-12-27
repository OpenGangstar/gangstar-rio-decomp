/* _ZN4Data18SystemRepeatRandom4readEP11IStreamBase
 * Data::SystemRepeatRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17061
 * Address: 0x005f901c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemRepeatRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17061
 * Status: analysis listing
 */

005f901c <_ZN4Data18SystemRepeatRandom4readEP11IStreamBase>:
  5f901c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f9020:	e2807004 	add	r7, r0, #4	; 0x4
  5f9024:	e1a04001 	mov	r4, r1
  5f9028:	e1a05000 	mov	r5, r0
  5f902c:	e591c000 	ldr	ip, [r1]
  5f9030:	e3a02004 	mov	r2, #4	; 0x4
  5f9034:	e3a03000 	mov	r3, #0	; 0x0
  5f9038:	e1a00001 	mov	r0, r1
  5f903c:	e1a01007 	mov	r1, r7
  5f9040:	e2856008 	add	r6, r5, #8	; 0x8
  5f9044:	e1a0e00f 	mov	lr, pc
  5f9048:	e59cf014 	ldr	pc, [ip, #20]
  5f904c:	e1a00007 	mov	r0, r7
  5f9050:	ebfd3bdc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9054:	e594c000 	ldr	ip, [r4]
  5f9058:	e3a02004 	mov	r2, #4	; 0x4
  5f905c:	e3a03000 	mov	r3, #0	; 0x0
  5f9060:	e1a00004 	mov	r0, r4
  5f9064:	e1a01006 	mov	r1, r6
  5f9068:	e1a0e00f 	mov	lr, pc
  5f906c:	e59cf014 	ldr	pc, [ip, #20]
  5f9070:	e285700c 	add	r7, r5, #12	; 0xc
  5f9074:	e1a00006 	mov	r0, r6
  5f9078:	e2855010 	add	r5, r5, #16	; 0x10
  5f907c:	ebfd3bd1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9080:	e594c000 	ldr	ip, [r4]
  5f9084:	e3a02004 	mov	r2, #4	; 0x4
  5f9088:	e3a03000 	mov	r3, #0	; 0x0
  5f908c:	e1a00004 	mov	r0, r4
  5f9090:	e1a01007 	mov	r1, r7
  5f9094:	e1a0e00f 	mov	lr, pc
  5f9098:	e59cf014 	ldr	pc, [ip, #20]
  5f909c:	e1a00007 	mov	r0, r7
  5f90a0:	ebfd3bc8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f90a4:	e1a00004 	mov	r0, r4
  5f90a8:	e594c000 	ldr	ip, [r4]
  5f90ac:	e1a01005 	mov	r1, r5
  5f90b0:	e3a02004 	mov	r2, #4	; 0x4
  5f90b4:	e3a03000 	mov	r3, #0	; 0x0
  5f90b8:	e1a0e00f 	mov	lr, pc
  5f90bc:	e59cf014 	ldr	pc, [ip, #20]
  5f90c0:	e1a00005 	mov	r0, r5
  5f90c4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5f90c8:	eafd3bbe 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
