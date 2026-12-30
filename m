Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673985;
	b=bNpIqKOw4impItcf8oL1GiVOXjBdl2loHrb6MC8OMhEvR4p2UPjCX+YctIaia2lEJi2O
	 y30UXPP96Y8dt8ITFNEkqtO0HIYD6yblgC2BRkveiDpiIMuiXBS7LDul5IxIS4sESgoKR
	 P1iyOQutjqWzyPEIex7/2yI3wq2gkVWBfiJ0n5SFuIrkHnfbG/v9AIb28Xp0CEWmyi/m9
	 uXaGCDQ8OSYhFxXtj2g8C0pcsV7vIljgW/NDMQ4YcvMIdZUbUA9TDWq7e0QeCbU0uH+YA
	 NNR6yocl5Fvz0R6S817olsFufcYjFK8Q4jE88CLuakjk0GkxS+KQtaOduW0YcXXfNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673985;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8fFMpvBOrquHIj33d8rJsO3atLZmJ9jP10NxGCrDJrk=;
	b=SijPQbu3o1T6ujKmaASTSS50aR82e/GMeYP713X2nqXPK1HS92ZkFzUowKuTxdFh/zqt
	 YSp6hz2w9luvUu4pA6P+nZKSqrFKqBzTpE+5XC72miJ4D8GWT33xv9AfNtLrC3s4CC1pG
	 fh18+rLkAAtWWNr82fl5sd5fnY4q8e0/K2Xswg8H4YulvroGmdkSA/PttHS0cNQLjOVHU
	 uF/kbIcQSprii2+mbV7AxkxAbQ0/d0NjaCLS8yOZgHDwo/69BYBSxNymgxv5kXBLgoMqt
	 yb6iavUhtS/aSAOGpGtHExefy2pCJzopJHx7wwvHZ6p9+VE/ZYdN5K3Jlx6lydfpjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C36606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 23:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so2737863b6e.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 15:39:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673984; x=1799278784;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fFMpvBOrquHIj33d8rJsO3atLZmJ9jP10NxGCrDJrk=;
        b=u3jFcOzfj7T9RVji7N9o17WzaL5ZSoazA61jyiZQ5W8q1hyAoVmf5BBHlMa+rjqsBj
         9Woez1lDg1s0/w/Sev/av7TuF5KEdCUhM2/oXbNDNvKwPJnC9/0ixys+CzI9X62bpVzg
         DJJlvx5tOuRRRquqWndopQG/F1cI0EMeLN/o7TAKs2COHRZb2iqKyuy/vERgOTaXXC1G
         HtfjI98Z7BWoJgVV13icp7qEJSnWI2RsXtw8PTJ54aUcMBnXIWaKXtOImDiURUIdIUVn
         y+5l8G4xmyiOh/Gc228GTCtoKJxJnCsaoTH1gF9h5TdHccNniAIxS85ODDE/NH37Z9Q8
         pJwQ==
X-Forwarded-Encrypted: i=1; AL+hErF7yBV9Jo2yjjUuzDzFJx4fUrYwEyl/FFm+DGj+zI7v2ryMZVEtumEg777B7AjM31Y0Vczg9Ge9xVw9Dg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2za1OdUr0cry0yjdv87gQnoqUETz4d6UFG/1pE58R9cqapJ9t
	NwfObXIWIU9fX9Ae+ysbXn18Irp/rpbyhxFgH5GPOzN6WE6uqJmJg8eDDNULCglpl3vbT7UOuiT
	15zafrZ+SYvgMT6MO6Qp51kZWr/VDCf79guFG59mBB2Tgl3dkYX3LkgIYJcI=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6617:b0:580:3f5c:450c with SMTP id
 5614622812f47-598f83cb780mr1030777b6e.18.1798673984176; Wed, 30 Dec 2026
 15:39:44 -0800 (PST)
Date: Wed, 30 Dec 2026 15:39:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b359640.6a70fc7c.20349.000d.GAE@google.com>
Subject: [syzbot] [media?] BUG: corrupted list in media_request_object_unbind
From: syzbot <syzbot+3c0566c79f8808a9b313@syzkaller.appspotmail.com>
To: hans.verkuil@cisco.com, laurent.pinchart@ideasonboard.com, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab+samsung@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15193fb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=3c0566c79f8808a9b313
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=13afa187580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=161fea1d580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/5199d1fb37d8/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/886944182230/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/685539b2bb40/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 6fa6f831f0950bf46934e6c3a9766b258a9ea85f
Author: Hans Verkuil <hans.verkuil@cisco.com>
Date:   Mon May 21 08:54:40 2018 +0000

    media: v4l2-ctrls: add core request support

reasoning:      https://syzkaller.appspot.com/ai_job?id=76b5f52d-7d44-4d5d-be42-5abf162c86d2

AI-generated root cause summary:
A race condition exists between closing a media request fd
(media_request_close() -> media_request_release() -> media_request_clean()) and
freeing a V4L2 control handler that has cloned request objects bound to that
request (v4l2_ctrl_handler_free() -> v4l2_ctrl_handler_free_request()). Because
v4l2_ctrl_request_bind() does not take a reference on the target struct
media_request, the request's kref can drop to zero while
v4l2_ctrl_handler_free_request() still holds pointers to its bound control
handlers via main_hdl->requests and concurrently calls
media_request_object_unbind() without holding req->lock or main_hdl->lock.
Furthermore, media_request_clean() iterates req->objects without req->lock, and
media_request_object_unbind() reads obj->req before acquiring req->lock and
never re-checks whether the object was already unbound, causing a second
list_del() on a LIST_POISON1 entry and a kernel BUG.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3c0566c79f8808a9b313

AI patch candidate, your feedback is welcome:
media: mc, v4l2: fix request object unbind and teardown race
https://lore.kernel.org/all/c3f310d7-23ca-45f4-b27d-eb48fb331ecb@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3c0566c79f8808a9b313@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")

 non-paged memory
list_del corruption, ffff888026af0d18->next is LIST_POISON1 (dead000000000100)
------------[ cut here ]------------
kernel BUG at lib/list_debug.c:58!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 0 UID: 0 PID: 6010 Comm: syz.0.50 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:__list_del_entry_valid_or_report+0x10e/0x190 lib/list_debug.c:56
Code: 60 f6 2e 8c 48 89 de e8 00 d9 1d fc 90 0f 0b 4c 89 e7 e8 e5 c5 23 fd 48 c7 c7 c0 f6 2e 8c 48 89 de 4c 89 e2 e8 e3 d8 1d fc 90 <0f> 0b 4c 89 e7 e8 c8 c5 23 fd 48 c7 c7 20 f7 2e 8c 48 89 de 4c 89
RSP: 0018:ffffc9000433fb30 EFLAGS: 00010246
RAX: 000000000000004e RBX: ffff888026af0d18 RCX: cb728ca71b2ea600
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: dffffc0000000000 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff1ef65ca R12: dead000000000100
R13: dffffc0000000000 R14: dead000000000100 R15: dead000000000122
FS:  00007fd75d6ed6c0(0000) GS:ffff888124238000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fd75d6ecff8 CR3: 0000000036308000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 __list_del_entry_valid include/linux/list.h:140 [inline]
 __list_del_entry include/linux/list.h:261 [inline]
 list_del include/linux/list.h:275 [inline]
 media_request_object_unbind+0x66/0x4d0 drivers/media/mc/mc-request.c:445
 media_request_clean+0x11e/0x480 drivers/media/mc/mc-request.c:49
 media_request_release drivers/media/mc/mc-request.c:72 [inline]
 kref_put include/linux/kref.h:65 [inline]
 media_request_put+0x98/0x1e0 drivers/media/mc/mc-request.c:83
 media_request_close+0x3b/0x50 drivers/media/mc/mc-request.c:91
 __fput+0x41a/0xa70 fs/file_table.c:512
 fput_close_sync+0x11f/0x240 fs/file_table.c:618
 filp_close_sync+0x6e/0xa0 fs/open.c:1632
 __range_close fs/file.c:919 [inline]
 __do_sys_close_range fs/file.c:1003 [inline]
 __se_sys_close_range+0xa7d/0xef0 fs/file.c:954
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd75e0b9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fd75d6ed028 EFLAGS: 00000246 ORIG_RAX: 00000000000001b4
RAX: ffffffffffffffda RBX: 00007fd75e346098 RCX: 00007fd75e0b9c99
RDX: 0000000000000000 RSI: ffffffffffffffff RDI: 0000000000000003
RBP: 00007fd75e14e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fd75e346130 R14: 00007fd75e346098 R15: 00007ffe6f2310d8
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__list_del_entry_valid_or_report+0x10e/0x190 lib/list_debug.c:56
Code: 60 f6 2e 8c 48 89 de e8 00 d9 1d fc 90 0f 0b 4c 89 e7 e8 e5 c5 23 fd 48 c7 c7 c0 f6 2e 8c 48 89 de 4c 89 e2 e8 e3 d8 1d fc 90 <0f> 0b 4c 89 e7 e8 c8 c5 23 fd 48 c7 c7 20 f7 2e 8c 48 89 de 4c 89
RSP: 0018:ffffc9000433fb30 EFLAGS: 00010246
RAX: 000000000000004e RBX: ffff888026af0d18 RCX: cb728ca71b2ea600
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: dffffc0000000000 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff1ef65ca R12: dead000000000100
R13: dffffc0000000000 R14: dead000000000100 R15: dead000000000122
FS:  00007fd75d6ed6c0(0000) GS:ffff888124238000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fd75d6ecff8 CR3: 0000000036308000 CR4: 00000000003526f0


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
