Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706666;
	b=HmpPwd1AtFvH3K4ctl8ek14dEmMO5nWYFpQFwGfHIHsHWX8yK0LdPqDY/ldStiTdmtw9
	 kUG3DnfRXmohIGJndamncJ6sXeQ8P80WfWheVTMCFfAjrUn/432jYPc7tnMkORMxpRFVW
	 WBOCpiyJ2muzOgNTzPE5kMt4MrIG+ZDT2C+8g5Ruzstkt1duugzT5j9INFkkSUjAvEc4O
	 Uy8FRF7lVcCcirbMmIXA7+nyJwzYBtQl4FItDM/XEBwvBzQEHpIG6dOsdnmrH36c5VtR5
	 ifoiKtf4Kg6/1r41qQ39MnZA40p3OlMV+83TzZ0tn/RBB9w1InP8Xgih/YtHE//Sn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
	b=oilCuU73iMolDau795c+xZ5IaSgcYa2hALlk8fBTIl9JpFFjBIxMoGiH2ji9i4auFT/s
	 AQ68EZc3CoJjC6ftZC6eK/Q59ZUTMcbFLNLc+jkYaOsxMYZgqAAvYC4qarFt1XA08cDhY
	 o1YLyZ58+i+kAD6IzLiPHJVyeQBngL9NtiOf6M/5WelnA/DSpqhBoOZjSrB84Pf8NxSsk
	 SJ3mU3qebaWwxBK8qe/wx6QbZ10MNZsOUSd9Y5uphg1Zhiyoj7BDrscn7RRKkLmS/5pzl
	 GJBmOGjvnFkrhp5N0N4nmPE0Gwlb3uC54r+WmN/or+eueFvqUUxpbpPu/CcXk5fFf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn8wSQbA;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B39B606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 05:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B39B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn8wSQbA
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b271e573adso1876359b3a.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 21:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706665; x=1797311465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
        b=Zn8wSQbAXt87w816A6fU+aqpvYpadW63Hhu7WrKqk6kfH5Xw9K9pHT943zv3gmhLMN
         8FfJF2cbev9k/Iv/7kNXTvD8rrXAh387JEO6H0HwoHfVMZpM7MWvN9mZm2hELNFVbBrM
         0UoddXaVtUHUl/fpG6PaRrqNxSuwb2HDz1TtrQT+86d7l5ZrKvCQrQITM8ksenibHspd
         6l5JoO3clGGnNCFM+9SSTMPSaAlqSDEbq4G9v7FiFUab4GOx35k0eWXKNgcmzxL9BKQg
         Slis/F3CXvrhYIlgBoUeog3xRy0tGg9kInVzELZak0dwI/khD2CPOYd8+iQcJD3VpYaR
         V+RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706665; x=1797311465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
        b=johXcZfqLUyEcvhm0HrD5rpJ7YaBW92gpApDpSWawUWBZSjEWVZzWWjrpiagGI7iMz
         SsrHOuE8pKHDCHSsyT+i3zd6153keoAq1HxgJ/Bni3fED70Ojp8V6yoxLsvVxfK33Oqu
         fxS69sQ/YoyaXDHu4QKfiGYsnxGQbqAiMa4bA4Gw4foTM3Z51Q5nBdv7gWlunoOt4HsC
         04KD76GQkKM8MT9332p7R3LevkT26dHPAWKDhWnJJtYT5qcLXnEXTv3htK/21y2mYYCB
         +pH+VDJgcb/bOoS80Zz02zPC/VEvcQtO9KSbxLtRkPfOqnG7j8zrnGuHDVQFhapJ68OT
         oE5w==
X-Forwarded-Encrypted: i=1; AL+hErHllWkNaVN1GoAgygRhWrcVAZqsz2V4+1gIxiL1dFacq7uSepPJK00NEDOWGDOwRGQtIjiGL1Lm/5NlUw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TwBmERKyZR1dQKfVRus6JZ0nSG5wCsffww1lQ0YfepW9xKiEw
	uCF/nfoypwFmkNdDDvHNFqRX6bzbarJpsQ0+6q8zoKYNHmSuMxgVz/E=
X-Gm-Gg: AZFdTZe0kU1q6mlwIDr9CckCbv2Mr+7zBYLDd0rq2ADexGn1pExB9m9FOPQ1a6rzIuS
	+Y3PHNw90H4T95WSUAy46T3eNDumrglSnXDlw8XQ7E4SuVYgQp82aCjSxYZYRyQgjguT0EWWwmQ
	dYspHYGC3zFF/IUHcOwaJgxPB+RFZXVBxSA5Qp5GP45YZcfYMcEuvMMMbAvPd0tjzIOypoHdMzK
	Z/XXyIBlZQB2EVL71sBZsaFyyGDeLDJfddHqDhjJZtZLePUefddRQqgZspfWWnZlzq3ALwi0STA
	WMPB1QHeneaYhrLblhaz/NytgNvRl+qyJPCrk01CDTQD+WlBRljsB/9Gbl20r3y8+h+t/4IllVn
	xtjXfLs+7QLRqyKHy0lY+ipF19i1yGDNWzc5/sUxKNikj3gtSecB72dWbiCE1Ke1mCiBGAQGQug
	h9UOFRV5pIgi1R8Givq6U1PVCb4z5QdP/HdU2Ti99BC3ycCSmR5S0jYDzE3BQ3GQ9cKAQk+ZiZ7
	vp+seHf8dxlbCE9HiGzNr/4aKtAn4YTUYPCjIud8Xpy2uZHzp5q6JGkHjIUot+ud+e0rsjc0uEK
	nNHNXxBdz731wLx/21WIo5k92KTWi7FXv1cwLfuCYP5zgDtHALNuR3MBZPkn/GXJYCXWAg==
X-Received: by 2002:a05:6a00:4648:b0:8a0:1dab:fd50 with SMTP id d2e1a72fcca58-8de2d0329acmr10597496b3a.20.1796706665448;
        Mon, 07 Dec 2026 21:11:05 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f450923dsm3391508b3a.51.2026.12.07.21.11.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:11:05 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: ti: vpe: fix runtime PM usage count leak in vip_probe()
Date: Tue,  8 Dec 2026 13:10:59 +0800
Message-ID: <20261208051059.18446-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pm_runtime_get_sync() raises the device's usage count even when the
resume fails. On that failure vip_probe() jumps to err_runtime_disable,
which skips the pm_runtime_put_sync() under err_runtime_put, so the
usage count stays raised after the failed probe and the device can no
longer be runtime suspended if the driver is bound again later.

Use pm_runtime_resume_and_get(), which drops the usage count itself when
the resume fails.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no DRA7 hardware was available;
the change was only compile-tested.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a..a5fa27ed8cb2 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(&pdev->dev);
 
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
 		goto err_runtime_disable;
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

