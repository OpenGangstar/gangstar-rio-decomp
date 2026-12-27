/* _Z18AddZipFileArchivesPN6glitch2io11IFileSystemE
 * AddZipFileArchives(glitch::io::IFileSystem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12839
 * Address: 0x00467158  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:AddZipFileArchives
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12839
 * Status: analysis listing
 */

00467158 <_Z18AddZipFileArchivesPN6glitch2io11IFileSystemE>:
  467158:	e59f1030 	ldr	r1, [pc, #48]	; 467190 <_Z18AddZipFileArchivesPN6glitch2io11IFileSystemE+0x38>
  46715c:	e3a03001 	mov	r3, #1	; 0x1
  467160:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  467164:	e79f1001 	ldr	r1, [pc, r1]
  467168:	e24dd00c 	sub	sp, sp, #12	; 0xc
  46716c:	e1a02003 	mov	r2, r3
  467170:	e590c000 	ldr	ip, [r0]
  467174:	e58d3000 	str	r3, [sp]
  467178:	e3a03000 	mov	r3, #0	; 0x0
  46717c:	e5911000 	ldr	r1, [r1]
  467180:	e1a0e00f 	mov	lr, pc
  467184:	e59cf01c 	ldr	pc, [ip, #28]
  467188:	e28dd00c 	add	sp, sp, #12	; 0xc
  46718c:	e8bd8000 	pop	{pc}
  467190:	00a22ce8 	.word	0x00a22ce8
