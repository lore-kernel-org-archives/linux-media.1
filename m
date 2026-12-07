Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663967;
	b=o5EJmwoemhIUHZbVQg0FvIRKlrOJyVW9AbKRsWWVWSM1LLq7c4xuWhs9UMgRZXRaGdQa
	 aDcMW1rM0bltLJnxDMmWB+KcZHNAcamzE/PsViHKqUOq7uieKlnNNUCIWKhZaMgK667xS
	 Ypf7H4fUsD6+kIXtg68O01TNIBQtqcwuSR4n17aGCwgDncKg1A/jWsJhQG/lfs74Kebqd
	 HVp9HOqEJC/HVUj0n0ohStqtON8fI2spcKFtfB77iR26wd7r8gtnXBZsRX0HaQ+df/5zv
	 MMKgnKAPkx8F5ulosdkN9ZPpgf9LgNtBS0bwK0z6DQbfQl/kpJv1XJ3Gp2LmoNYnabg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
	b=3lWFD5zsH/hPOBLfR24h+WHnFDGMeEHDPzvX0Cms6u7zHcY93+fiPj0KF7RMG1iVt6pS
	 FsRLJBa1Vl0FjeABjJ6+NYht3zFV9Xak9Vr+ca2K6msTVHzrq1/ezAYULLwa5z9bgTaIE
	 vNSboqAxhDHnQT8J89Kt31+PJ+askoTYpEREXa8EBy36R1Z4Ijl/iXFU/w8gfg//Dyoxy
	 xrIf0foxEQfSqZnSJzBlpRJY9Dqe0Ybef4ODkMe0teS8JRO4sdekPf5TNevMCkFrvdso6
	 e3gkWAwuZaGZj48U2ZAUdt1MMbWUe93ADG3jxXYMvXrVJSVQDsgITYeXxTBtRY0dDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkJFidzd;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E04606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 17:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkJFidzd
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso24019915ad.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 09:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663967; x=1797268767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
        b=QkJFidzdxhyUkuLthgdFqNZmSqSqlrPRHEgAZzv+2AyFl/j0ZWLbH1/3qD21r3bNC6
         u83Pp4tDzx04Ax7MPjngvlyqrYAoST7veAwzZzYtFo3U80kIbELPx1LvrQNDSR6QBByj
         9S4bOAF9V055aT59V9irdOoOEda1g4ttr9LZ0Vb7QozQMMkD90J7qn/zBF1NqzokJmJN
         xDg5DRTAwb4chqGX1PJsyYqayGgWBCo2+r364Fq2kkuxGrVgTL7r1UPNEmb0j9Y/nxQs
         mMJfGQ8OvXz+gMG2for1RZIpzS62ZSOYNCU4XPL83hmqQoz4yCZg4VUfrDI4mKEEfY7u
         CWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663967; x=1797268767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
        b=0COJco3RqzqDrMlkT+37qgMi8Y2eAfF7J3tF9FVAnvWFcEaxxpF7Q1QfIPG9fPCEtm
         k7k/dP2fCBA2C/UVJPs/ehgXT52XXAo5mDqoZEAARLOb2JVYXMmaOWWyWfeoDDz3UEU9
         eq9U6p2hoQGP5XAP89ThchHjNS4XOEnDWcncuNNueEYMo2E6RwWgcGNfgYC/zCoSgzqz
         kRvtdW17EU6ZM+KGhVNLg5Kmf2OFzM13tR48iN3D3K7wp1sUqnhU5LwnXdPmjm/tZvZq
         3n8NOejZxlWDlJe4WIeKDCjocbzdxUSsUsxAmMvhpM5K1Ev9va0c3DvY2tWSVfIYyeHI
         8UYg==
X-Forwarded-Encrypted: i=1; AL+hErHLZ6JlDe9ZZmZ1EQvPgwcXMVzfswd/AKFYL/CgRHH5vpyz6irJeY0ATd5h7QDZivI9LcGWRYdlxMXfPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLgP5V2rxQU3A2yY7qv/LDZUelf2R4iRifDzZJ7A0QaidxGamA
	iPgsRDDZ1z5YsxeygF5iM7jntiDSdJrrtOq+VE1qciUqbj2zQfLVfGCf
X-Gm-Gg: AZFdTZfltBiqfxNZ8XpLCYa2hPSXyeRhlbbnNOpJXMHnTHRW+FctAB4/JyumPrQUp5P
	SWi+2gIycThCJLIkbgxNYzv+75LszGN8+jNMjyrSpozoM196pE1+munKTbladPk0D6DghUGzkjI
	FdAn30gK8jDFlXI7iqlKHfr7uJefBVAAXOXHhFlIVjZW6dXPLrXgJCBDLEaFLNpqv6c9U1i75AG
	1+c3bXk64XjvFxm6kLtSFg0z19cCG6aN9jjxxX80eF4jYpZPuXvMNKP8tD7t6v+qi3aXMpN6zGz
	jZIebYvZMPpzg9Yix4RFkkykTIuYFhML5EB3RRtsdPRsswK/C0JzFcTBXL3p+KBcCFI01Bu4oNm
	YKSBJ1ObcF43qhhIzOr+fwRR78PzGFaDQNsJ5/b8QuR6Pm21Qvv36VcR30tvx19bn3g9PgMoxsQ
	zgVHsgCYiLawdwsMWj7hq//ck6wl28gHUVreTNQF9tmKFY2BOIrr3zFhiFDAEvcZiO45+MJJyeh
	4BofmeVXD+fNDgh7aggwHKerfzyv1Ovvysgnb5vQJ2ZzaFfRigjzVy83wOgKWDjevwuJTCowYJN
	O46ofWbExm2OGwiHzuzlCMDcjykoOAMn43TN92RkmbrgvHIjST16gmdKyXPIV0f4pLDVFk7NTCr
	nZoeMmPx25j7g7r8gA3x47g/1G0BedG7sqvFro13rL1A=
X-Received: by 2002:a17:903:22ce:b0:2f1:6fcf:fafe with SMTP id d9443c01a7336-2f1ba2588e0mr99727765ad.61.1796663966631;
        Mon, 07 Dec 2026 09:19:26 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f007sm54023145ad.42.2026.12.07.09.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:26 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ti: vip: Fix runtime PM usage counter leak in probe
Date: Tue,  8 Dec 2026 01:19:11 +0800
Message-Id: <20261207171911.59277-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a1..a5fa27ed8cb25 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(&pdev->dev);
 
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
 		goto err_runtime_disable;
 
-- 
2.34.1

