Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608182;
	b=Bxe1yv39c2zbywk07ApBv5CyvMfFMFaqtkn24U6KDjBjTx+UWrmBQKfyRsPfbPZxDhJs
	 e3j2tOggEVv6xujiP+cq+9R0uaeX8AFs60RtXWyItc9lHE7QPnO/cthJmVpcnKa8fnopY
	 WsmvpsUn1aq5p6Iitgm718r8x6t38s4h+OAO0f5ox+QEBFzVNVLoSFU2LFaO+nCPnHl8T
	 K4OABumWYm7hC3jG8Mnd/anBHFiA4IRbu1CtQMfvixCKx4FiJsx03k1ZkWoQssBRlOfID
	 4M73JxR88dBn46y0i8N/QNSIPALfxYV/K9xfzwJh53+OaZmf4aj1OIq17rytN1v7VOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
	b=crEbzPledFowqSyQ15jZpbhva9ssG1f2pcWiHSPa4VVsaxLZ1kWTwWoAjT1ecNq6uVKU
	 EE93JOL+vUO0ZH1MOTXGDKuNI+w8AbKIDpYc10ge4hzEFULn3Izp6lwJ9gcyNS16JcXTl
	 yw1IQYQgg1VEgrQtv8rioCZM8IWek2neUwRYCNPiYdWFW8d78DQNCb+cEQr/Tr/2brY/q
	 Z01hnmo5FLfuddGR8ts47Eoedh8ff4d6ymeRQANRZ3+xmGi0GR3YWmqcZTITBrRmvb/5o
	 KQgP7CKgpsdeUx5jSkWchygtakeadISto4kLi+MjSe2bALZfxNbExclINttpAxeowMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMu5qS42;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7940E606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 05:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7940E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMu5qS42
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71d96a19c28so2400094eaf.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 21:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608181; x=1799212981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=WMu5qS42PNLK2KNWuptr11e9m5M1EzL9R0+z1AERG87a8+tKMKyxWIgO+5vOrrDAHH
         IReIVmCDCGVFx+bah3ExTbi7mZowsVX3g53kPD5moDPCtE3RZpv3IUGUoscNkn9GIsLk
         /x6GzuK/Y9qejck5SSGCmMGsZoF3OoVBh8xWqJtMMMwXTYWUrPZPbMVXvLedfA6T4bRR
         V30LKFjoCkU7TQ++THqJhpDixQyhEozNo1/DLYPqfyQ9kQtMzGn86mUe38pUSdH2fyet
         KBc636N0e4L2d/Ve5UCoN+tHLnQl/f2fnMtONlZfcE/CgbFkH7fK0uAMu9A0d52WhBvU
         zSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608181; x=1799212981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=X60e/BdyT+i7mmQzc7Hu3/DNZHr0vkdqH0XHBIOYy15O0D9vSLqLggwVH0uL8QYdLF
         PtToal8e5G8KvzyhIuPGKudwDpxqS9+uClwD3HpBWkIF5OXB+aMsBwUzJarLxGZg9w6W
         4UsiJKmde5zfPziD/T14WtYmHeaTy1VfQVt97R8PNMI64yvvm0u/TOS+CTCYys3kpVCy
         ca/LUZ+oQUJl+hLY+Sp20Lnx8/ObNs2c1HI8yBZnFCYUyfY1wXNEW9O0hUXBCUDTpKGt
         ZAxjtZ6UA4B58JuQ22QAo6fNtCHeTMncSqlaIBxKbIHJ/9wBg0GuG/CJCJCxe7yB1/3f
         ijYg==
X-Forwarded-Encrypted: i=1; AL+hErGABzByhPbKt08WpscvbG963jecpxka1cITJl9dcTkpopXs0O5QK9hEqm0Ki5be4KRSEprLMbC7xOhMCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/XhfEzvCZtdCtlnz3YYs/UjRBDQru5OIEd1KSDy7HDH/rmLj7
	kUcXwEfitVnT8NPUjGtmVFABgk9aKqcUHqwz4MHnJV/s/1ClARbXeODZ
X-Gm-Gg: AZFdTZeBJWiH13S0BUbDRzbC0FrCnHFB86lV9JqF1u9NipX4MdrE5pYSRVV2MS0jEfp
	IPMGQikbSdQmkcw9RLDHy+Fpf7nqVErVwuiXd1STzhdmR96WdWtgbAXinjTWFc6MKxFJeIOOhrp
	pOTmAvzFkCdi6jRqFdNjLlBnOtPv+DV4sNoId11xUy0KrA+vPgIAkR/fFyAX0fHVJ3cgOSUheL2
	h1BD7YmxZXGPKW4MWjcf1KiQdmI4cao0/coDfkl32WzUwBRi4y6sFguRmFLxvnjM2zi8MBLydVD
	61MRP7Apcj5g6nL6DLCLZGoPq1T++DmmHo4RpiVg24uwanuA4QVZDcN4XP0aqoxN2AiJbM+RFQa
	IZ/9PbtdccLG0ma5IaSci3KuXSPRPVN9rqcRmKIA2yRSF0SYHKWT2nPqFzLdJSmbK+2Ch5yuANe
	rTVtOE0X07kLY+97RD2ks5x5Ywmjh2b9qglGIXLvcp64+jrYIVITR6qiN8DlZZcO20oPwESZzIT
	e+I7kEmXB7HCEapjSvNXj9v1hNrGOyuNBolPruA+gvqe8VxiUfCKk4w+lwUIAG5Yq1pgAZPuFth
	rXd+QlQzSkHNWy4euAq8WYbGsMLxZeMirsSBV5X7ISyasI6oyH3J3X72+Egv+1wQA4evg0qmjlV
	ozuZyIeP1T6HV8QMXydObdAGPlGlIFM+bofUjFYcnwQvOpI1B+wayTuPTLsvLhhKH0CpcmrrPgp
	9foYHybcMeahHb
X-Received: by 2002:a05:6820:c746:b0:6dc:8f59:6ba7 with SMTP id 006d021491bc7-73ac7ca3711mr13014764eaf.73.1798608181438;
        Tue, 29 Dec 2026 21:23:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] media: stm32: csi: disable runtime PM when registration fails
Date: Wed, 30 Dec 2026 05:22:45 +0000
Message-ID: <20261230052254.667640-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

When v4l2_async_register_subdev() fails, stm32_csi_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: c631dc74b069 ("media: stm32: csi: register subdev only at end of probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Two other posted patches also
change this driver: patchwork 14738665 and 14628544.

 drivers/media/platform/st/stm32/stm32-csi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index c2b506e46f16..591da51337a0 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1052,13 +1052,15 @@ static int stm32_csi_probe(struct platform_device *pdev)
 
 	ret = v4l2_async_register_subdev(&csidev->sd);
 	if (ret < 0)
-		goto err_cleanup;
+		goto err_pm_disable;
 
 	dev_info(&pdev->dev,
 		 "Probed CSI with %u lanes\n", csidev->num_lanes);
 
 	return 0;
 
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 err_cleanup:
 	v4l2_async_nf_unregister(&csidev->notifier);
 	v4l2_async_nf_cleanup(&csidev->notifier);
-- 
2.56.1

