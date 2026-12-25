Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239997;
	b=4PCawR7N7zC2w51UzjFVXOi1GVBcn7nmCuy6YaC6GJ6hrsW1CwaXDoT+b82xEsCMhFPr
	 HZZOEConHAvThMgbYglR3s0FvMnoxSsCcTLWiTW5fMfE95gDNLeoQl/PjG2D5yJHEzSLe
	 3cEPPAF+l5WWE1u86Gf9FuGxWzo+kOv/hb/Vd2upENlYCpv1nyEmhkyTGi1JBcj/vBJbG
	 aYCDcQBGIeYQRZT35sMw1UCdCGB5EuyCrRkefnUvKUZE1L4+9T4/XwwmJ3Spr6FwHKjUC
	 KBycueAagUjfTkZC+zV6QRdpa6kqRiBH+qFWkkfNI8V8Su6EITlc7nMphnryYjxxjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239997;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=C/AnoBr7Sphlac8Tn8V1/PuQHlC6ZGMTbtpHTl254TQ=;
	b=v1ZmIl/6vjuxDDCyWlbPCvFmd3nWbpMDwTC9cOdKa+beVW4LpBmrKS5zsxeltH7JcgR+
	 ljLCnb++Y/XOcHklQE+vENdbHVK/eKyAZiGA7ejixZ/UaW2RT2xyckEO1T7PtaOsWS/cK
	 iAvIwOuPj48gN/i38m4jQUjwsbjTnmYkGH4c0cpRDVYIrLK0YPFz7swbb83mmezZu0m1O
	 Vksl+Fo0Q/6+VQE9a3bGc9gBntnIWPSaoprKLbOUcmYGiJnyJDRgIU03gFyoc4U4pr52J
	 3hD+yb3ltfW8CyL+WCv0g7FLh3sxGcN38OKX7KcRClsNJQbIQpKmlCPjTSNNeaKgRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2BD606A31A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 23:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-462dec1c4c5so1667779fac.0
        for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 15:06:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239996; x=1798844796;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C/AnoBr7Sphlac8Tn8V1/PuQHlC6ZGMTbtpHTl254TQ=;
        b=0c+btk+5KiRFyGlR5A+ncTPmHrvfxwNAHcHHC+8AeShEUE42StRyAjYrgle2+PJ5+C
         srbvZ0CZrFwMuGcjganzQIwpXFtA+K9/p5bZOwdZLKLm7H8XlatJu0x44749lun+iv+p
         JeW8cnYBZ1RHmtUjQPlU2LknIZMoxRJOmBO+QR1xcyloWNJL72OV2Nm75VCLLDceyN9q
         59b/q+saBSmTulIlkzQ/Tv7OmqfdTEs7Dt60mcjcIS3CrUjf90XJK5gDpNr9MsarydmW
         EphDZvF4F6Z/MimfWjT3HYYJRKBKtsKdtYbknjvOwht/XUGR3q8LKF5lgRDZQ7Iz0v+f
         +vrA==
X-Forwarded-Encrypted: i=1; AL+hErHrHvur9zIinRMGay1GeTHFsbxYZrTHMft5Fj2M7wapdBVWT714R/kw9/2wMp2jedcnTCupKknNbKTB2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJN+DsK0iph3HeQNyh3QeY/JBGbYfyLigCzjgdexf4J9fo4NfN
	FODTSpLiXLVjbY9RWKM93AxI1wUk5O7gSNvWmRcETUUfgOWQNsFxguk8rQI5nq9GrakaNyPOLEU
	i+GnQbVxXoGr/4tCtVrU/1ej8JZjFWn5EXw/QpBhL4OsL5cK2qezSi+Ux+Lg=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1314:b0:571:d998:332a with SMTP id
 5614622812f47-5899d3b2beamr10681397b6e.47.1798239995779; Fri, 25 Dec 2026
 15:06:35 -0800 (PST)
Date: Fri, 25 Dec 2026 15:06:35 -0800
In-Reply-To: <6b14f7ed.fe9f304b.d2479.00dc.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ef6fb.7f7ffe79.20474.0004.GAE@google.com>
Subject: Re: [syzbot] [media?] general protection fault in dmx_section_feed_release_filter
From: syzbot <syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com>
To: 906344049@qq.com, care@chinamailservice.com, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, mchehab@kernel.org, mchehab@redhat.com, 
	nogunix@gmail.com, obi@linuxtv.org, support@mslogicmx.net, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=108368ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7e8d55f22b0423eb
dashboard link: https://syzkaller.appspot.com/bug?extid=504c8fb32a90d697fc6a
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1559d8ed580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11ceffbb580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/3855cc981d3a/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/41446fb6e147/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 1cb662a3144992259edfd3cf9f54a6b25a913a0f
Author: Andreas Oberritter <obi@linuxtv.org>
Date:   Tue Jul 14 23:28:50 2009 +0000

    V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID

reasoning:      https://syzkaller.appspot.com/ai_job?id=48f7f65f-cc0e-41a6-bfed-71167b888559

AI-generated root cause summary:
In dvb_dmxdev_start_feed() (drivers/media/dvb-core/dmxdev.c), when tsfeed->set()
or tsfeed->start_filtering() fails, release_ts_feed() is called without
resetting feed->ts to NULL, leaving a dangling pointer on the dmxdev_filter's
feed.ts list. A concurrent open demux handle can reallocate the freed
dvb_demux_feed and dvb_demux_filter slots as a section feed (DMX_TYPE_SEC),
after which dvb_dmxdev_remove_pid() (DMX_REMOVE_PID) uses the dangling feed->ts
pointer to stop and prematurely release that active section feed via
dvbdmx_release_ts_feed(). A third handle can then reallocate the same feed and
filter slots, causing two open handles to share ownership; closing them
sequentially unlinks the filter on the first close (leaving dvbdmxfeed->filter
== NULL while dvbdmxfilter->feed still points to dvbdmxfeed) and causes
dmx_section_feed_release_filter() (drivers/media/dvb-core/dvb_demux.c) to
dereference NULL->next at offset 0x70 on the second close.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=504c8fb32a90d697fc6a

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")

dvb_demux: dvb_demux_feed_del: feed not in list (type=0 state=0 pid=ffff)
Oops: general protection fault, probably for non-canonical address 0xdffffc000000000e: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000070-0x0000000000000077]
CPU: 3 UID: 0 PID: 6186 Comm: syz.3.69 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:dmx_section_feed_release_filter+0x11a/0x2b0 drivers/media/dvb-core/dvb_demux.c:1044
Code: 11 00 00 49 bc 00 00 00 00 00 fc ff df 48 39 dd 75 08 e9 08 01 00 00 48 89 c3 e8 41 4e b1 f9 48 8d 7b 70 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00 0f 85 3f 01 00 00 48 8b 43 70 48 39 e8 75 d9 e8 1d
RSP: 0018:ffffc90002cd7bb0 EFLAGS: 00010002
RAX: 000000000000000e RBX: 0000000000000000 RCX: 0000000000000001
RDX: ffff888024f10000 RSI: 0000000000000004 RDI: 0000000000000070
RBP: ffffc90007571000 R08: 0000000000000001 R09: fffff5200059af68
R10: 0000000000000003 R11: 0000000000000000 R12: dffffc0000000000
R13: ffff888025ff84b0 R14: ffff888025ff8428 R15: ffffc9000eef1000
FS:  0000000000000000(0000) GS:ffff88809528d000(0063) knlGS:00000000566ee480
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 0000000080001e00 CR3: 0000000025bdc000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 dvb_dmxdev_filter_stop+0x17e/0x390 drivers/media/dvb-core/dmxdev.c:565
 dvb_dmxdev_filter_free drivers/media/dvb-core/dmxdev.c:856 [inline]
 dvb_demux_release+0x92/0x560 drivers/media/dvb-core/dmxdev.c:1256
 __fput+0x3fb/0xb50 fs/file_table.c:512
 fput_close_sync+0x118/0x250 fs/file_table.c:618
 filp_close_sync+0x75/0xa0 fs/open.c:1632
 __range_close+0x4a6/0x8b0 fs/file.c:919
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range fs/file.c:954 [inline]
 __ia32_sys_close_range+0x1f8/0x430 fs/file.c:954
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf708effc
Code: Unable to access opcode bytes at 0xf708efd2.
RSP: 002b:00000000ff8fa7dc EFLAGS: 00000202 ORIG_RAX: 00000000000001b4
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 000000000000001e
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:dmx_section_feed_release_filter+0x11a/0x2b0 drivers/media/dvb-core/dvb_demux.c:1044
Code: 11 00 00 49 bc 00 00 00 00 00 fc ff df 48 39 dd 75 08 e9 08 01 00 00 48 89 c3 e8 41 4e b1 f9 48 8d 7b 70 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00 0f 85 3f 01 00 00 48 8b 43 70 48 39 e8 75 d9 e8 1d
RSP: 0018:ffffc90002cd7bb0 EFLAGS: 00010002
RAX: 000000000000000e RBX: 0000000000000000 RCX: 0000000000000001
RDX: ffff888024f10000 RSI: 0000000000000004 RDI: 0000000000000070
RBP: ffffc90007571000 R08: 0000000000000001 R09: fffff5200059af68
R10: 0000000000000003 R11: 0000000000000000 R12: dffffc0000000000
R13: ffff888025ff84b0 R14: ffff888025ff8428 R15: ffffc9000eef1000
FS:  0000000000000000(0000) GS:ffff88809528d000(0063) knlGS:00000000566ee480
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 00000000f708f000 CR3: 0000000025bdc000 CR4: 0000000000352ef0
----------------
Code disassembly (best guess):
   0:	11 00                	adc    %eax,(%rax)
   2:	00 49 bc             	add    %cl,-0x44(%rcx)
   5:	00 00                	add    %al,(%rax)
   7:	00 00                	add    %al,(%rax)
   9:	00 fc                	add    %bh,%ah
   b:	ff                   	lcall  (bad)
   c:	df 48 39             	fisttps 0x39(%rax)
   f:	dd 75 08             	fnsave 0x8(%rbp)
  12:	e9 08 01 00 00       	jmp    0x11f
  17:	48 89 c3             	mov    %rax,%rbx
  1a:	e8 41 4e b1 f9       	call   0xf9b14e60
  1f:	48 8d 7b 70          	lea    0x70(%rbx),%rdi
  23:	48 89 f8             	mov    %rdi,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	42 80 3c 20 00       	cmpb   $0x0,(%rax,%r12,1) <-- trapping instruction
  2f:	0f 85 3f 01 00 00    	jne    0x174
  35:	48 8b 43 70          	mov    0x70(%rbx),%rax
  39:	48 39 e8             	cmp    %rbp,%rax
  3c:	75 d9                	jne    0x17
  3e:	e8                   	.byte 0xe8
  3f:	1d                   	.byte 0x1d
