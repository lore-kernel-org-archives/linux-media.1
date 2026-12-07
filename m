Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630839;
	b=izk0avYRRETwuiIh56qpGG7kpfv/MZS9VtwIPLHkaHntTSXOD/pDj+SVonYry4V2NRMv
	 gaZY8AyBpIK5IOn5n90X8YEOmOwATiYqMxOhiJZydssfvfqw+rabHCowUnKXjrQ/8hzqu
	 omsoX49vVnMd5VwmonqjATYV4Sds4bfEJ9Qp/A1tP5cZr3yGufgWBQxJHdup9aZX97Q8s
	 UgSTfYPw7L2kq/nB/pqfjs2+kGGeho/EVwZXhHPWlRwUlouB3+ZXTf3FoNWN6E4gOOyRH
	 Ra5eZ5JsBL3iGcdCqtQXs/hczvtQeXCcKeXexHKNMQvFp83O28/u+R7C0YcPQi+lkQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
	b=E7VL4fBuyMVQOm5VIOrWFgAMqgJN+jS4RhhLrQa2NQSyIbuejK15xaTR3PvzW34wtrTq
	 jeLy/rtNE+ZNhicXYP3+L4E9/Q1lEMSo/W2owkP5r+f1vPGpQUlMX1vCabn3WrSl/1nW3
	 7DSpImL/zKRBX4k+w3yZcKE0ZDPtUI+60gI6ubRIYmJT9vU1vAZ8684q9vvK88ytonEI0
	 wZ3y5MpvBn8/TDjEQHAVpaR53ov0hpwzxolaHLoIAX9Jtr1qrcPWl2dMsZO7kJi4REFOT
	 W6XQMsAsjvxwETfDXnCVI+wFCAjWmIC1cIIDxSQAOnuEHcSerTrMN/ohTHxxfKuaR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850F2606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so456372366b.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630838; x=1797235638; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=Eq7mBLNKYsjktXkDFj7bao0+4mfsB+7OtArtfyrQwzFGOhRKoS9QnKPf7NOO39CKhR
         KyKyNDsUWtEYpWpyV0hbp4GhcuszgLgAjhgbILFjeG3wiy00NdrpztX6suc5R6B5wM0K
         GtktufAloJPb7o/g728h77kcakKQCkCEVYsF9Rt2JP507LC/Adp6O2KJkrmISFexrRa1
         LtKYQ2nZFO2U2Lc3KAlxOoJNF7hZMue5+davdoBtsHv14O6mNrY6L/1vtzwIpwuaYtMm
         0xVBmL3KVBhV5GruELk8YPenqCh9SFZnbXhe5qScT1B51uAn+K9VL3ijPpFD10guxZ6s
         iRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630838; x=1797235638;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=brfuvpoCX8hJKqIjAAIQYobLs5AZH3GvvXtFMoH2eA/uNSRIsjVsjy2fvPNFpyk1lE
         nqiXyfS1uXjoxuMvS9EVjjzr+m+OUWZ9Lomt6fvlqI6LQkXW+BjBWiAESlWplWe4nYeX
         NrimuHrBrjJ8jfmgXLMm48+xAavBUQOj18BAKjuZseRP152rT65zbeAcDcLvYa7CKiRm
         oicqIL2ALf5R7PeLMvpxaUg+S/YCaHDUFzVxdtvta86JLgRrbjacEW2T+jTeSP22mueb
         k98R6MEdi7uIo3Qv8U6Dbg2j6zaw7Z1Cfqfnvi2UdmD3OtXMufF2rrgKkW0pVvMu7evA
         6jzg==
X-Gm-Message-State: APuU4Z+y7fVQL7XtOK1kyhpk5tpV1/KdFA/mfn3U8ghh0nQk2sN0Fhz1
	aXEjJDcQ4qYtJ0zkwrJJJjcCbx+KvrgafUL1F81zEgOVqcDPGRM8NOhQ1AAGOzpu
X-Gm-Gg: AZFdTZfgdWb89IIbxcqJUkuOgZbxE+bt2FxK0YDwCNoloh8RPaGUAjdEiAkvP8rSRqM
	HJFbOfR0TxI9XPQwuEQIN+mPiGE07vdCTAERTC9lKtTwFAflNwDbODJnYK6C5ULRpj3EBJt+Gc3
	1O+qALRPK5MQSLxICBIuQCAxNWDeudUo+9OgvDeCvG/tx9gLqQgS4+y8pP7ymF59vVNuQuqkYTy
	Vr4CdgU/gT3hQT2An9mVhsHbyMb68wmN16fJkUC8PC618XUBcFoaMiOSW/o0E7txMrk8pWZva4d
	N5cBDr8Zf3BM2bVNIqSv0bU54GjSjALFY2PXRppERuY0aUD6asP7jMqtKpm1WfpX+1+iQoREvf2
	zEWu7aTv9mlq1wdIl76gjyb6r4JqggwOfOKP9V3Khdvyiv5Oi0vJzaJPYzlhCfkkL21+gxmrqpY
	qK7RtkZXnZZnBf3MmCqbJYSqfRQ6QnAyLmjUCR2WAcF48qYUUooMmbylXaN57P779hM45lo98ha
	wq8pfGalFcGTxvexJAvlTOvJK9FVOgQBL6YUBS8IaVb6MpRJx9CTErQ/iueQzKjjZDwOmN5otLw
	eVZGRXLM2cDJZ3IjPCXRIyUHwUbBx4IB0qZ6Dnia11SwH1P94+cbTLE7Ow==
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr546683766b.9.1796630837715;
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b433f23sm399492466b.69.2026.12.07.00.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Date: Mon, 7 Dec 2026 09:07:11 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, stoth@kernellabs.com, 
	syzkaller-bugs@googlegroups.com, stable@vger.kernel.org, media-ci@linuxtv.org, 
	patchwork@media-ci.org
Subject: [PATCH v4] media: dvb-usb-v2: initialize mxl111sf device pointer
 earlier
Message-ID: <iirq3owt3lznduvrqfaq7fkogfssb7lpcchkxyjtwpvnsnc6y7@lkmv2rvbgqoi>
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
Content-Disposition: inline

Userspace that can access a newly registered MxL111SF I2C adapter can
trigger a NULL pointer dereference while the USB device is probing. The
resulting general protection fault can crash the kernel.

dvb_usbv2_i2c_init() publishes the I2C adapter before frontend
attachment. However, the frontend-attach callbacks are the first places
that initialize mxl111sf_state::d. An I2C transfer in this window reaches
mxl111sf_ctrl_msg() with state->d still NULL, and
dvb_usbv2_generic_write() dereferences it while taking usb_mutex.

Initialize state->d in mxl111sf_probe(), which runs before the adapter is
published. This closes the exposure window without changing the I2C
transfer path or generic DVB USB ordering.

The same probe-time assignment was present in the linked syzbot AI patch
job, which used Gemini:gemini-3.8-flash. Separate validation narrowed the
fix to this assignment.

Fixes: 4c66c9205c07 ("[media] dvb-usb: add ATSC support for the Hauppauge WinTV-Aero-M")
Reported-by: syzbot <syzbot+f9f5333782a854509322@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=f9f5333782a854509322
Link: https://syzkaller.appspot.com/ai_job?id=c5284b5c-3f14-4e95-a4b7-6ee38f0d2e1f
Cc: stable@vger.kernel.org
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes since v3:
- Keep v3's probe-time state->d assignment and narrow the patch to that
  one line.
- Leave fe_lock initialization and the later state->d assignments
  unchanged because neither change is needed for the reported crash.
- Validation used mainline commit 007722b8211f. The target crash occurred
  in 4/4 unpatched test VMs and did not occur in 4/4 patched test VMs
  during 300-second runs. A separate diagnostic run reached the same
  I2C/control path in 4/4 patched test VMs without the target GPF.
- Rebase onto v7.4-rc5; the relevant source files are identical between
  the tested commit and this submission base.

 drivers/media/usb/dvb-usb-v2/mxl111sf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/dvb-usb-v2/mxl111sf.c b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
index 6404eb74db32..7a060361b3f6 100644
--- a/drivers/media/usb/dvb-usb-v2/mxl111sf.c
+++ b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
@@ -1068,6 +1068,7 @@ static int mxl111sf_probe(struct dvb_usb_device *dev)
 {
 	struct mxl111sf_state *state = d_to_priv(dev);
 
+	state->d = dev;
 	mutex_init(&state->msg_lock);
 	return 0;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

