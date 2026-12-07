Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675636;
	b=kQYS8UTlyWOl20nuXnCum53tfLaOYDOYLHifUPelQ86X9dPL/elF8NFwdvL2jI+cN2Oo
	 YNuLd7tFqdGY+20epCCmxsLYUsRPBt6/irNUUh780xVnTI3FTwwAP20bqBOjASgi4ai/q
	 GjN1EQI7z2dXliK9kphFaoBqpjgvIjtalZlUm11Ej84IVzl0sg5kX/PX7UXXSJfHaTcOw
	 T6yLpo7E9hS7/cwAhvmCc4MhKxSdRwvsu4AALFTlSnW51NNrmCtE5v7RNrfOlLbyil9mb
	 WYTLGCwZdoQBcwkj1NV1YCOT229v0hz2nUAl2X/ax7M5E5ZbUyZNQ8Bhll1lY4qaCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=OwJ12Z+pWybF9HcdwAG7+0wH5jcoRH2Dbp1BAl2K5es=;
	b=xht9tFGz9nzhLAmf30YcjvPvXNmEJulmwGGFvBoEBzyy3V33ramWqq6oBK0nzgdKem3H
	 vB8gZSy6kFkQB248lu5U7YYNKMwACa94NLT6wotBigrynG+3RJyKwlzOwcv9JP5e7njge
	 h9sewZEnZNT4Xdb/YQWAiASjMjuNzU9NnmeXHmhDQjU1iU+Ij8ziTvBgtmGlIFQojnHis
	 OHU7n86axpmaljMYUxWGvQp0n4pgvbdrf46RuDnG5EASuek0xt9TArqdXjuBdmv0851Tf
	 bY6kdEV8A0kUHSywRSCNBQsfwuNfswFxJo5DmqF9xr3DzXVazW+Ga+yGJsKTUqmJIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AEF606A32F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 20:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574f8578e48so3603798b6e.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 12:33:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675635; x=1797280435;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwJ12Z+pWybF9HcdwAG7+0wH5jcoRH2Dbp1BAl2K5es=;
        b=lrkSkhJjxUKoKdkrKnsbVWXLXZBKu/vxb6h61hHerldRXD66pp7j/6itNCl4mlZIv2
         poxz01i/zgWabNze1CShcZS6fES24yoCBzMLuiISQmKVW7jV6uHGcaJPNWkMeyhGSWVJ
         R6M1xqjXh9SYxnWksdIcmTzI6EqAr4iBgEp5Wl99PudkSLbHfw4Pq2NBAMDFfFu5tn+h
         iISMk9+dH0qkRwlmwsODNPvNXeoJm+7GFVdeIoj/H1CfHKC6bvep7CKVWWLWFXiN97KY
         Mv6zMjMJalFWWDpFwdYbTp/wHO5ixgfN7TpeUmQGKLiiDmuMzRiVh9CuKeL5FrgdAhkn
         JTDA==
X-Forwarded-Encrypted: i=1; AL+hErFMAHvvqcqZ6SwDTHGyDtlkLlXglE4vARBR0PH23H0KMDKh8j3z5xOP5xfR8DcUlfhbHuhHVs4ou7gW/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9irxGumK+oU47IrZKv3M1tlLSvEgzYSLcgFKUl42+6QG5gWgDQ
	VVdjTeQHoAHsLoHcFtJIWbfafcdXAW/CJ2kwG3muXuiaZcl0nPBkklJaIj+iQOAgTjitRuOZYYU
	yyXFT5bONC0Qs5KjAVCA0O8STGSCHs56MGrQxDhBe61KK7kbezx9y83pTegQ=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1982:b0:55c:7ce:cb77 with SMTP id
 5614622812f47-57f207f63dcmr10386050b6e.36.1796675635208; Mon, 07 Dec 2026
 12:33:55 -0800 (PST)
Date: Mon, 07 Dec 2026 12:33:55 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b171833.7375a9b9.1d867b.1504.GAE@google.com>
Subject: [syzbot] Monthly media report (Dec 2026)
From: syzbot <syzbot+list8ebf16ab06fee2752dd0@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello media maintainers/developers,

This is a 31-day syzbot report for the media subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/media

During the period, 4 new issues were detected and 0 were fixed.
In total, 45 issues are still open and 129 have already been fixed.
There are also 12 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  475     Yes   KASAN: slab-use-after-free Read in em28xx_release_resources
                   https://syzkaller.appspot.com/bug?extid=16062f26c6480975e5ed
<2>  364     Yes   KASAN: slab-use-after-free Read in dvb_frontend_release (3)
                   https://syzkaller.appspot.com/bug?extid=ae466a728017ec940b41
<3>  37      Yes   WARNING in ttusb_start_feed/usb_submit_urb
                   https://syzkaller.appspot.com/bug?extid=3caf6a60e5f9be12de08
<4>  34      Yes   memory leak in v4l2_ctrl_handler_init_class (3)
                   https://syzkaller.appspot.com/bug?extid=b1de0d5fd8a15fac11aa
<5>  12      Yes   BUG: corrupted list in az6007_i2c_xfer
                   https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
<6>  11      Yes   KASAN: slab-out-of-bounds Read in dw210x_op_rw
                   https://syzkaller.appspot.com/bug?extid=f408eac9faa61d5a1927
<7>  9       No    KASAN: slab-use-after-free Read in __video_do_ioctl (2)
                   https://syzkaller.appspot.com/bug?extid=4a6e6173b1fc7916e950
<8>  5       Yes   memory leak in dvb_register_device
                   https://syzkaller.appspot.com/bug?extid=d37184d9d8cc34602616
<9>  4       No    WARNING in dvb_frontend_release
                   https://syzkaller.appspot.com/bug?extid=2528bcebd696f88fdb4c
<10> 37      Yes   KASAN: slab-out-of-bounds Read in ec168_i2c_xfer
                   https://syzkaller.appspot.com/bug?extid=64485d3659c4c07111b4

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
