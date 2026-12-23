Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040570;
	b=HmH25cLDdcsUYKsVOiJ2G590lHyIzdbmdrgM+eGSkLoGt7L73DeaEeOw7K1NAtZ8HNFO
	 +uml62zrMFCCbtboNHlm9Dc9WNcCOipGZn0SQUA6JM/0E0fLUnjdDgT56fAOeQIEHN84u
	 TOfgn/ZM8SeLY4DSz/vQeEsY9tZ/z55lPf9zZZSgzc1dHdmhiYgSoTs/C4zP6QXwn+CG8
	 apAT9GeWd0Mnuc74GG9LB52iwLc+89cg4xsxaVlmJKvYjPvbTapeLSNU2GW2VwIzJOdT7
	 I8Yp7U5VQktvvFnWYNyTHyceEMXi0GmAABiP6ii77btFMwGCNw3QQ+NPvbs59ywpo0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
	b=S+x1neG+lNxKPPQcgL2a1AtKb3HuKFO/ibMatPEv+3G2UFXHDTG7hVRsUbOV5ns4JScu
	 F+tIzUUYu86skLn1lXzVzTP1ZD1c30UMqW6SK96TXvoRDDsRRHERLHoibBIKfv2RCRcIT
	 VRWSuIIm2BgKEruEvjAYUKYZN+86/QSM3xdHxfCBFy5Fdr1Xh1GPDizFgLwt4vPsbXXSI
	 hgHnLOpIgyKBQ8PilxaHN4qeyiTf59s2hLzO3vgSzc+a2wfU9aoH0vXpq7popjkUe/2nz
	 XY67bHdZAuHvLj9L9VXLUqylInDpUu9S5thfqqrtyOZjGGth4rkBHQNEDRBm8+PCHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgqPFgX7;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78D3606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 15:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgqPFgX7
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-7215fde316dso1095287eaf.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 07:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040568; x=1798645368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
        b=AgqPFgX74APxfPVA+xeoth55z67D/pJSqonJ0WBLXH/fly44uzq3LrSt58kYkTmgjE
         IhuxTDM9JE5ZkudsWMCMcgCIoqTdeAE6gvnBwIA7uBhk6ZxJW8aQ6LaMh/9cKBLGTfzU
         kmKOe12cWtLDc31KZiEp9MFqrOkc7j7bCmWJzX4RDBdwIvHKkyrJoVWOa3rZlCLV2oAS
         PwG3nAsxGfw4P/RjAS2WvB4J1U8RvRDnlIwMXKXSCRZA8WaOnoKzxlgsaV4zH2dt/qPI
         NskEN1WV0qNhfjOQB4dkrT0l9QUAyTKfOOZhtm6vGl0V5YHm3rvPzkmh11pgRVaU+lNE
         u/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040568; x=1798645368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soInvM1chIJIxQoCeJ0Nt3th1nyIqcTAw+ueG/ivkso=;
        b=VHSZyJqUp6lL0qEY/vh8EmX9q043sqLweePwKZPxtGSb7TD+FJLCwPHJwBmKzffCPz
         TMEuK8+ihnWpIls2PQ6yk0mIHrSJhSR5iWUrRFN/LNCbQYGIw9pId/WmfF0u34MONAal
         jLB4UTGTRNqtgOSKZsyJBk56M3HtAI2zv5n2tp5BBpt3mga9rZ+CgPziTvHjDi+eEbIN
         nfuLswGdYyKbUpfT7dtC7UceG+sEUz3SOEKXtZvVVOxGugOMTTQhZmCDU544ATn1f6Nz
         rqhw9QwRhsQ3Aq2HVjakujg/kSadiJ1f1DKuHVFoi+dGo8LHlsdcjgtM9X/V4Ve50LYY
         hgIA==
X-Forwarded-Encrypted: i=1; AL+hErEWSxqGj0JZQ85ndQye4OiLlcOY+a2BxGrw0+hQZwuwRrnjJ5ynJ5myz/4wlz/dA7KzfXoCMBIFH8CmZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWgD5jsAcZ41o2UIh8KKc6dKtTs3T1PjYw6RcpBEPz7Wo/K6iO
	KpusqE1T1JdR5H6IDtk0JS5hEAFKOfXNHeVk+RruWN2dqSSEHsawP3M=
X-Gm-Gg: AZFdTZd/i9vlYP6I+aPC9N/R3fIqPKoPMW3Qd8ePMmVdpysVijypeNjAVPHIvUAbbFa
	XCBe03if8OV17TVLyRXU8go3hNBxo8I5IERpc5amEbaAOxp+guuINDI1SYcAMc5ZERji9FEk/6A
	nFlCwVQ1pMA22UR+Y1g/KeZqpM8iSFTUZLQH0gpwoPC8cJeszxXFpAOr03K64UtJhqp4kdFDgye
	rmLZAHQV/UGkzd6JeqGZh3M6cXLLOcy/sjtEEkY5WjOV4LA9ljf8Vfiwo76Xa8tJufq8a6Uo036
	+0qGJtEeRnwDq2JPIwH3LyEp6mJAcmSRBxMB/dlmq+3jr48hATlyK29kstosJowsj40UrdxoGvW
	iIHjBGtpRc+yZ0l2ya4fDpsjwZYJY+xCS0yJEi2SQvjrUFEDIFLqE1Uqay6vH0bSkPmWbrCZfdm
	won19P/vpVnlU6CDKPycnctKgtgfrRYcPMl75n703k9NiBE4KSzin/avMR2zUxZOvVclx4g0T4v
	ZlPjxuSjHm2zCpS9EsB/AgoTb3U2OTPuCM/TadmhXCQkXh8ym2DJYWffC9PtN6bLBGzFpsnn741
	JffA0L9aMq8NCLNb4oaSsANUeBYh9fCzR3uVoqGjKpG5xvKAEM1ipYg3K/Ay81xeVDBKLrMRJQm
	nOsBLRMlslappfQWSCjtcHjQ=
X-Received: by 2002:a05:6820:8183:b0:71a:dd93:296e with SMTP id 006d021491bc7-73ac49a2b56mr5024602eaf.17.1798040568489;
        Wed, 23 Dec 2026 07:42:48 -0800 (PST)
Received: from miso.lan ([136.62.61.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm12045480a34.10.2026.12.23.07.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:42:47 -0800 (PST)
From: Matthew Laux <matthew.laux@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Matthew Laux <matthew.laux@gmail.com>
Subject: [PATCH] MAINTAINERS: Add myself as a maintainer of the Techwell TW9900 driver
Date: Wed, 23 Dec 2026 09:42:32 -0600
Message-ID: <20261223154232.6980-1-matthew.laux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

I've been improving the TW9900 driver as part of my work on adding
support for the USB3HDCAP and have 2 devices with this IC to test
changes. Add myself as a co-maintainer for this driver.

Signed-off-by: Matthew Laux <matthew.laux@gmail.com>
---
original request:
https://lore.kernel.org/all/axgdS0p-KFKxq3xT@mdjait-mobl/
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..d7662c1658ad 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27515,6 +27515,7 @@ F:	drivers/media/rc/ttusbir.c
 
 TECHWELL TW9900 VIDEO DECODER
 M:	Mehdi Djait <mehdi.djait@bootlin.com>
+M:	Matthew Laux <matthew.laux@gmail.com>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 F:	drivers/media/i2c/tw9900.c

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

