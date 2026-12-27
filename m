Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379585;
	b=2B2cMZ8Ha1qNX0gL0HJ4gTejGFiSbDnQaF2uWvz8BCUIBG23EXYoQfMyDquWD8igCvbC
	 hBr3V3R1xM0xwidPtsKjjCEuBjgHYGRqH2zm7jz+1ONI53YGTHWhQfeKY3U21JpXa0MA9
	 03JLfUb1XWxzVcjxIzc/kOTz/iCJ79AvkihuLPBz4KNnDrrId48WpnuoMr6jN0M808471
	 xQ829AI85DqYQxeFXrMcApinUp3SUPP4UMQgcTeJKr+aVg+iqjN7kofnDx/hxH16AhFM2
	 p4yGzQdguALR4VZPBdSYNeDf2nsEwnU095fQn3l/aQLbYCvTNZOkRiue3+M1oOW2iuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
	b=ubxqFYnOMRF6ub6PqkB/nL0nVeJs4ffRXSWgwsuxbzdf0yAp+LkNLii8y+yxGg4PGw4Z
	 7x5b9GUmcD5ApHxWe3Oa0jb0MW/YFiNZg5Knw+AEn0Xb3p79jQ55vY/WnxzSS/DZL/gWD
	 oMx8w9EMta3ZlT7w5kw6XVCVss1cUTvTSs37qaeTQ7Q2mjFsuzZTjbWZaOXRBB8esLupQ
	 yCwXXF7phrjdXzvMJTlPIkpdu3Bfc+E1ulhMY5/abf88VmjoSef1W4efOudblnVWvDQNw
	 WteuR2WyrPPvkJN5NEpHswN3ClIpQ6JZSXldQaBBHFwC6rm2zJHtAlwzMVYXiCDeGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC14606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 13:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso605567a91.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 05:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379584; x=1798984384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=yVJCXVHgdNUG0SoSx0e1SmBsdaOoJTcX4onQMOzdM+oCRInSnttNEiYbedrFPJet4X
         i+gmeNs5N5V4esXE4U2OU6a2PrE9/faU89uIktzzKxDhnlA9L+qsFxdEFC50TevahS/p
         LDLS7iq8iEpiouQrHHJSojGjmFUezYJ9MPlqwIjRFHAflsHIj9UJWabwSgxJfo2kPDiK
         eKobOo63OoO42bScd2zbWLFEGpDTMTmTnZG0BlbpSVHq7ypmb3lm8DfmS73pCiivW+3T
         /qREU89WCsjMmhrajYmORUdswuG0gDbN4UdO2iCui49Xxz+oXoLLZGXhHK2e9lWbuSSw
         NKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379584; x=1798984384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=rtxfC57vvCydmmChP8qjdraIzOVS/7MNrJ03+Xh+IPdDkaKbS7ejmLckX46ntGLH7F
         5fJgi5E1YA4MXCy3lnZSxpXPwgP6qA3kjRW58vJl1BW92XLLI5XL2wqXJpnFGMjLJh7B
         GJ4zB0lG4E6X/EmcOSSuTQcZemny8rGlU/7ABT83H1r6VAggqRkOFm/uEVpNv5PZvyfP
         0jT3vB4Dq5yX+SIYTTJO4Eh9lxT5cmj2awd0JSH3lDAfen/Jn+mFCjq+mx1lulrnT8Yb
         fW+5bmO3UDV2GWQ/lAC8SdEPv7My5zZs/XU/sk2TkZgfQxhk/gLGxpwXsF5fZMTTwXUP
         E+ZQ==
X-Gm-Message-State: AB4q+uHMEZ1xOMU88Z1MepAnEkrZmCN5kzhp0QPFVjyprTuLrPzE5QKX
	Iq4unzfIID8jXGsbcmBUNgYcfsicQ60LP3gXqgbbwjgpqXeNqT1/3z4e
X-Gm-Gg: AZFdTZfQjBS8a8e9X7B+MbfLecd6rex82cUNhQNN+8vgDT0iWHtxPfoJtTTsE+eqTxq
	v4IZjq5Qx2XFmWhgG1xdrN1Rq3Sqtm2Sr72A4ItYRO72BTGe0zt9cFWp9nUgqBP5/XuO8kMsjqt
	4oQshQANn3b8jgk7EZgxZ56jXUXTEbOjbkhirm9ew9TV35Ya5ow7gD/ay5NjXk6SizDko3Dtfmc
	/lwSmq7LlKI28Oms2AYfRXXPZvB2VxeTLukWTFvYX23fA74SY37BWpa7QNMWx31LVV/zG2zUZPO
	ReWUhmHEU1o8ge6pSAaSsfha3bbQVewBHCI8+krJbcC7f+gFugK8pihgb8AkqAcQ43NBGUIr0Sn
	kCOsgO5DlnPE7D8M7tfSYT7Rw/f1lLWT0aSZw95V2HNgnVr8qRSfyPmG9FLWc2tpJFxZG3vj8nR
	UcTBQ640Auw7IVxcOfjtMAdpk234hPmk0deDH8hWYteFilgp6wQ+amtgEA7dmLvTnD0nCBSDooE
	PmZOvONtYUSbtwq0YKB7JWRaYVmCXHBnrVQ47OZzDuLVMu95LPdU9ex4Vj1Nv4VLrOMO5gl7RXa
	2POSwuuT341ZKC62I4dpdhJQnUejuVQAjiYiHrzSvpnG/+v8FH+xIF8+f1iUCxhxrlX38mgAfs+
	m2w==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr23016861a91.0.1798379584127;
        Sun, 27 Dec 2026 05:53:04 -0800 (PST)
Received: from [10.142.229.87] ([101.82.142.16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm36047043a91.15.2026.12.27.05.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:53:03 -0800 (PST)
From: Anfernee Cao <anferneemelokc5@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-frontend: fix double put of dvb_device on failed open
Date: Sun, 27 Dec 2026 21:52:52 +0800
Message-ID: <179837957219.61024.16630601865365822876@gmail.com>
In-Reply-To: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
References: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

When __dvb_frontend_open() fails after dvb_generic_open() succeeded, it
calls dvb_generic_release() to restore the readers, writers and users
counters. That helper also calls dvb_device_put(), but dvb_device_open()
already drops the reference it took when ->open() returns an error.

Each failed O_RDWR open therefore drops two references instead of one.
Repeated failed opens, for example when dvb_frontend_start() returns
-EINTR, can drive the refcount to zero and free the dvb_device while it
is still reachable through dvb_minors[] and fepriv->dvbdev, leading to a
use-after-free.

Restore the counters in the error path without calling
dvb_device_put(); leave dropping the reference to dvb_device_open().

Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")
Reported-by: syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f18b93e4d877e6a4cae8
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..427c52b825c7 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -2834,7 +2834,15 @@ static int __dvb_frontend_open(struct inode *inode, struct file *file)
 	mutex_unlock(&fe->dvb->mdev_lock);
 err2:
 #endif
-	dvb_generic_release(inode, file);
+	/*
+	 * Undo dvb_generic_open() without dropping the dvb_device reference;
+	 * dvb_device_open() drops it when open fails.
+	 */
+	if ((file->f_flags & O_ACCMODE) == O_RDONLY)
+		dvbdev->readers++;
+	else
+		dvbdev->writers++;
+	dvbdev->users++;
 err1:
 	if (dvbdev->users == -1 && fe->ops.ts_bus_ctrl)
 		fe->ops.ts_bus_ctrl(fe, 0);
-- 
2.34.1

