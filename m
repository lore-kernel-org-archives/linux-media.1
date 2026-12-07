Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618028;
	b=PIuIMhJ6pfCa2VFcxjbQl9V82wK82yhx5vg/pRTMtypgBE5BrCZGwR7wktZNdGBwMpLv
	 xorBl2Q6seXh6j1XOEw+Lli2hKcxsYedAQdaXmy9xKnR5IkgaNZYw0N59K322MzR+EfgB
	 b3BOIi3yK51cZ3G0R3q0ASg0NdiatWmQCsI4f0XPah+uUl2M9of7NekmnxGpKINKhZPg1
	 Jw2rRfkKHJGTj1GFDZPvEzDi3oosLoJZrGq8Rho1lVx9/VzcnqawMo0jEgVL0HOXw6Dpi
	 bpLGFX5iGN2nXPy+8v3nkZnJ7z8F4k+/JD2N/S9ed1H6pLXUpVNe6t0Fa71cbZm2/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
	b=bOTKjroVTSkafLzIhNxffeHvQbEI7e/44UbvFinmBAaQjClDppWb/I1Zt8/616sT6VCW
	 znVYgwxf5XsjT4WCBI8XeDrrSJUe+uQrT4bvurXITLo7NDRRyHh9FBCEnPnvKzch/alsp
	 Qd1OyOwSb5aS8Qyb6IMG2qqAS0V0PPYuWGfmb/7JJgjNu0kOPpE56ZRz9g/wqj8UT2SbT
	 FTOGZf/FpahyW2JixB6KVvtroA3G4tb9OB3I0lFs8ciT7jZUSriJqMqrbqq2486WbGGI5
	 /gc5/xAq9uIKciLFKgFfdyFOa/aQwTcaEd6YQRYCpW6hsOpGT40pDAvyK5faMZr0Cbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B3B606A68F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 04:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B3B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so3684975b6e.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 20:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618027; x=1797222827;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
        b=cOrTYhti5gxBm1hp6iZo7vwST7U2vcyS6W1k89dOCQf/m/e2zVKBU3przv42jxleTQ
         YKyXsEDVAVUxAPKBH5uFRrK93+/hXr5lEpo1wC7WwvEBx9GWzCiACCb5Nhq8LkKtoW9m
         RDOcMpJeZKGweFIr0AL+WkN93fXt8ui0+nLagntVlpbVMoZLUo1Rcrwib984v+3ODv2J
         MI3WUiFuoJDoYBuf0E9lTVTE7I39tf2scrvs4OKUzOZXNxCrO9g58g1AvYp4t+BaqLbo
         b7bkU5WKWUJLLr/79k4kNuyaw7PW5mm7wiFGVOsYwGiVQeVc/eg7EKsUlUAiL82eUtlE
         q5YA==
X-Forwarded-Encrypted: i=1; AL+hErHILuEGbPlnVv4QUnfTLesBK6RiDTWadTz4XxUH/lzozUCr8c89d0l+qrm8OFM3eCxCInKJKDZHd0FHYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PtwX0EDXdw8SscQwYl7EyDkeR3g5H6mA20h3HMy8+W3JE7g+o
	Vu3Ewu2aQENWsCs3RqlpMqcDu0SxOA90udKmtybThw2KO2+ySp1+LP2Ja4j54r6DXlJ4HzzPef4
	uYILLj+N6ESvhbAdNGcOL9AVyaS5lvZ1lC3Ws8/FznHVdcpJqLaqcQgdzrIQ=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508f:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-57f208d7d64mr8829471b6e.59.1796618027009; Sun, 06 Dec 2026
 20:33:47 -0800 (PST)
Date: Sun, 06 Dec 2026 20:33:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16372a.7375a9b9.1d867b.1107.GAE@google.com>
Subject: [syzbot] Monthly greybus report (Dec 2026)
From: syzbot <syzbot+list049162e410caaf3e0f97@syzkaller.appspotmail.com>
To: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello greybus maintainers/developers,

This is a 31-day syzbot report for the greybus subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/greybus

During the period, 1 new issues were detected and 0 were fixed.
In total, 5 issues are still open.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 403     Yes   KASAN: slab-out-of-bounds Write in gb_operation_message_alloc
                  https://syzkaller.appspot.com/bug?extid=2fd6aefc361af86911d5
<2> 7       Yes   KASAN: slab-out-of-bounds Read in gb_operation_work
                  https://syzkaller.appspot.com/bug?extid=0b456664585fa81a47f6
<3> 5       Yes   KASAN: slab-out-of-bounds Read in gb_svc_request_handler
                  https://syzkaller.appspot.com/bug?extid=693652ded53d3eb9cb91

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
