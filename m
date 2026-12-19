Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692207;
	b=GXRLSKMKIwCUrxM8cZO9wDTKPWXj4chcRCFgkHt25oYBxLbvP8VRgJ07KgBzoL/d93R4
	 kqxR5elVsu4XjupFYSdQw0+QRqDsaKJ6GQ0pH+oI3190qmi6+H08JCs/XjTKZu9T165my
	 ahkKQ+JZ1XxEVYVdYTnfQZCDq6sHfWYiRFY0RCQ1vGuvl/u4QylAnuMFOS/mOV3Tsm7B9
	 45I1p8iyL3pdtMzgwcMFK/S/5VsvKRN+xCGk+hgV2d1o6ezGONw0wYLm/lUk5KqOTz+fJ
	 tA4NB1QSUl9E7J6eGvkDWsQ/yvprW2xPKTelmAsAwJ5Ci5d0bSvNDDU6H2HrquaEkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692207;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=pKGs/zEFC3BuEGx2cViomVKgHxFDRbasoxRbQIWpjaE=;
	b=yBEDaLLmezZfa3EQ8zE3ahPmlz+Vf1oGSfHgs1yRgAoD+K4r85uKPziFp5qCPs6FlbR4
	 S/rOyPbm2sosUMxsSozDo7LpYS6b0zTJy0+2pOP48iYHHKyA4ABbqJlkIamYKwGcJbSZF
	 HmXQphjN4tRWeLlGBTQhXo20XYnMyaxd2VrtEV8uHb5qL+3rPZa+J1zDSMZkmlO4sb/le
	 ehiWeTP+Z9eROvwjO/ModNlvoVqm99QAHwanvTtix7p5dnqKpGvIoEt5mO3jsA/0acchW
	 O8O1//smXfcMoRywTDoEFAjWGwjBe7A1shsJlwsevoxC2Oq6I1nWIGWIYVs119Aon6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6BA606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 14:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-864cea376b5so444708a34.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 06:56:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692205; x=1798297005;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKGs/zEFC3BuEGx2cViomVKgHxFDRbasoxRbQIWpjaE=;
        b=yEtFARFdcxywDCF0qebX0qUuwD0ydwQxVcHi6o7j6pt4ho+0nfyzjy5/uYAyH5YYqe
         lwCzE499al0siVN1q5VfwPmjY9i2clQRdSKGAzAD3gxFud0HhwgIiG85Uwz51f+6CNfo
         T7Bl3zfpf5S2lAfzGY/aYo4Dj96BIgNTBqkOfPo+SGojjMludbn93UxSoeqWgZnqYLc7
         Km8P6TXg+VDWqH8RMLvg2kLbamTKbYEBXOGA68h5kiuz93Q1uz2kejLU0GjVJyNlVCMl
         GFAddd0LyLDo/yVCNX4ipayGaHQwrrq7YYzrRTVYGiT2TQr2VxG0lLFjvqy2tMN/42dP
         Igsw==
X-Forwarded-Encrypted: i=1; AL+hErF25BvN4bPELrnoKEhM7CXxt2+Bk2ZPP90AglvCPS0vxThGPT2NMYGrXHiF5JfxYHvd9XlpnFMY8LFIZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2CXn1rdWbF4YcqTF2/Pph9khwDwmEXygUrEbWCfAEdUS3k410
	ngZezuTkn/EoVCO3Z14NTdRQ4Pe7jx82pSrPi/BRReogrjGuHVV9waO/niwOQLTCrLQbLH+edES
	vu89dMUFH36GrrtUN9sV61mbsXyl8uGfR00LRZz03RRtImtKs8Epo5d4r1kY=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:178e:b0:4f3:e98f:fa19 with SMTP id
 5614622812f47-5856c22ea88mr1379442b6e.61.1797692205702; Sat, 19 Dec 2026
 06:56:45 -0800 (PST)
Date: Sat, 19 Dec 2026 06:56:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b269b2d.b189765f.35f1dd.008e.GAE@google.com>
Subject: [syzbot] [media?] WARNING in media_request_object_unbind
From: syzbot <syzbot+ce89b1d0cca4a6feb390@syzkaller.appspotmail.com>
To: hans.verkuil@cisco.com, laurent.pinchart@ideasonboard.com, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab+samsung@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    741be8d29b7e Merge tag 'for_linus' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=14cea37d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
dashboard link: https://syzkaller.appspot.com/bug?extid=ce89b1d0cca4a6feb390
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16cea37d580000

The issue was bisected by AI to:

commit 6fa6f831f0950bf46934e6c3a9766b258a9ea85f
Author: Hans Verkuil <hans.verkuil@cisco.com>
Date:   Mon May 21 08:54:40 2018 +0000

    media: v4l2-ctrls: add core request support

reasoning:      https://syzkaller.appspot.com/ai_job?id=008c4885-a9c1-46c1-ad52-ab3ded5ec283

AI-generated root cause summary:
A lifecycle and locking race occurs between closing a V4L2 video device fd
(`v4l2_ctrl_handler_free()` -> `v4l2_ctrl_handler_free_request()`) and closing
an associated media request fd (`media_request_release()` ->
`media_request_clean()`). `v4l2_ctrl_handler_free_request()` iterates
`hdl->requests` without holding `hdl->lock` and without taking a reference on
the request control handler objects, calling `media_request_object_unbind()` and
`media_request_object_put()` concurrently with `media_request_clean()` doing the
same on the single-kref `req_obj`. Furthermore, `media_request_object_unbind()`
reads `obj->req` without synchronization, so when the concurrent
`media_request_clean()` clears `obj->req = NULL` first,
`v4l2_ctrl_handler_free_request()` triggers `WARN_ON(!req)` and then proceeds to
double-put/use-after-free the request control handler and/or race with
`v4l2_ctrl_request_unbind()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ce89b1d0cca4a6feb390

AI patch candidate, your feedback is welcome:
media: mc, v4l2: fix request object unbind race on teardown
https://lore.kernel.org/all/c365569f-8a44-405f-9bf6-855a01f35993@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ce89b1d0cca4a6feb390@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")

------------[ cut here ]------------
!req
WARNING: drivers/media/mc/mc-request.c:441 at media_request_object_unbind+0x3d6/0x4d0 drivers/media/mc/mc-request.c:441, CPU#0: syz-executor425/6067
Modules linked in:
CPU: 0 UID: 0 PID: 6067 Comm: syz-executor425 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
RIP: 0010:media_request_object_unbind+0x3d6/0x4d0 drivers/media/mc/mc-request.c:441
Code: 00 00 00 41 c7 46 28 03 00 00 00 49 8d 7e 50 be 01 00 00 00 31 d2 31 c9 e8 e7 fd 01 fa b3 01 e9 de fd ff ff e8 bb 0e 2a fa 90 <0f> 0b 90 e9 36 ff ff ff e8 ad 0e 2a fa 90 0f 0b 90 e9 c0 fd ff ff
RSP: 0018:ffffc90004a0fae8 EFLAGS: 00010293
RAX: ffffffff879e10c5 RBX: 0000000000000000 RCX: ffff8880280f3e80
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: dffffc0000000000 R08: ffffffff90f606bf R09: 1ffffffff21ec0d7
R10: dffffc0000000000 R11: fffffbfff21ec0d8 R12: 1ffff11005c5eea2
R13: ffff88802ac45e00 R14: ffff88802e2f7510 R15: ffff88802e2f74f8
FS:  00007fc905f766c0(0000) GS:ffff8881244ef000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00005630c224d950 CR3: 000000002632a000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 v4l2_ctrl_handler_free_request+0x91/0xd0 drivers/media/v4l2-core/v4l2-ctrls-request.c:48
 v4l2_ctrl_handler_free+0x70/0x670 drivers/media/v4l2-core/v4l2-ctrls-core.c:1832
 vim2m_release+0xe3/0x140 drivers/media/test-drivers/vim2m.c:1464
 v4l2_release+0x198/0x350 drivers/media/v4l2-core/v4l2-dev.c:468
 __fput+0x41a/0xa70 fs/file_table.c:512
 fput_close_sync+0x11f/0x240 fs/file_table.c:618
 filp_close_sync+0x6e/0xa0 fs/open.c:1574
 __range_close fs/file.c:919 [inline]
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range+0xa7d/0xef0 fs/file.c:954
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fc905fb1699
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fc905f76188 EFLAGS: 00000246 ORIG_RAX: 00000000000001b4
RAX: ffffffffffffffda RBX: 0000000000000513 RCX: 00007fc905fb1699
RDX: 0000000000000000 RSI: 0000000000000005 RDI: 0000000000000005
RBP: 0000000000000021 R08: 0000000000000028 R09: 0000000000000028
R10: 0000000000000028 R11: 0000000000000246 R12: ffffffffffffffd0
R13: 0000000000000016 R14: 00007ffd07620ae0 R15: 00007ffd07620bc8
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
