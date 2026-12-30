Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627603;
	b=43ASq009Q1WKyIoqHYp9/bJbYpijJLFeLUVykptdZg+QOZNqPb4PcDmTOFB9+f0G59tW
	 mGyN+xFLyQ0NPDxd1s9gJNq9kcZ2usjBel+lGaooxLBqGWWJqQynCywiJu2N98FA/e8mT
	 qAqt/4xyPiVRILjwTgFDXqBSsnC93Nln68IB6RaTrC3ARFoO4SdA/T4kBKhArFjv8e2y3
	 fNb0vzghA6bPvExVZ7Osubp9gLUVYTS7UGD55y81OtUTyl4dCzIOKLL5nKqIfDmwNZEIr
	 PEjCFPKo9qgtDj16zeTFsrZaLY/bBkIcCimnfoR7TMR/T76e5CrmuIAqrdR3av+pZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
	b=DK/OZZOCw9ljwuaT3dRrOIWekuVUNOs+8Psqj3e9XUHhmlZBikB5Ck+HNZcdap7W+l8r
	 t8LhkzX1EsMy3/fyyeB2HbDEaznS/Fyg9doauuUBS+vElsJvZDX+cGGtRGPny0I1e/imk
	 fwZWybgKEbGL6kLXXSdqOIG76+Jpad/VwRemvN719qiAdsqDfVQQ1wbJ7vrXO2g8d2Sg0
	 nbBM8nzFWpyNurFl8aOj5RnWgKb6dRW6Zjqsm5VQTLyHAi8v+WYW/QqA01zJub7lL6mi9
	 JUSms59+sfgYok+7wNerCLjQn6oidaMbRE6TMvixpHqtC6a4e99BlH8bOMruC3XFGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFT9JgT5;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0DF606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 10:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFT9JgT5
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so8399573c88.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 02:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627602; x=1799232402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=YFT9JgT5a63t4vr48lM0sOkFvfUlnRniLr/r5XUOHvCi0wjMIjbsPhqHiDrRTGKKFw
         a3Z5ZB68JdiQTbax9Mcl8q5jcUJfOOY9e3iuDdw6YsjKBif2KORDG46LBT88is93T4MG
         4q4r3MimQ+TbrTrWjLCxC5B9auLPNcOqLKHSJ4cV2FG/MCk+Q4DIJW6R+65RidfZaSbQ
         u2UBhfAhVKcvd7tXoCvWF3BFHdPkX23wr38PLUlMN/xI0UApEfknhhQ+oOOJRq5OYp6q
         jhJG8s+YpVq5VFTCI4GsIIpQ2QbwrpzlSPqLhQpoD/QXpbIlmjgzGPBwo3eOu2ZJkrEX
         okig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627602; x=1799232402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=BuNpF9wLuFJCpKdmujh+w+KllwywPSllDSHh/SxfnLm1VK0sRB5OUSF/D3ncQhbL9C
         osbwsjWTmfjtrr4S8Ns2r+XxTCm7Eazy4Iy4Wc9qEvnOAF1fsxc4uYRolBrKFM0chUA/
         IKaYgb1squeU8HgU8XT0etXKMYz3A+zLiQVtW9rTXkE/+lPi/o9e0DHJ34pToOAvHOSx
         2IUQtkbddhaI7peTw9wWg3J1ldGRe9hb1qMC52eghxMAwvp176Tix937/maNupmJGAwp
         p43bAQpwsDnfz6ts0GbkFj/OZqO9L3W8HF/wikMV5BuBQ33sY5PsImm7WvBAgCEu9L8E
         WSHg==
X-Forwarded-Encrypted: i=1; AL+hErFNVJsiqjJUCIQFVGVjJTwulU/1HqPp+dc7fSLrtl1TQWEUvnqq8/tt2m8dEmTFimFjOFIkJTfCO3NxKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkQrKKZIGR2uwKeVbrr8gnH5o8bFtZJj5m+OQd5wl1GwudVwaJ
	ICzUZ7uNsxIUR1o7EcpHpuvQQ+1hpxTsoCeDLqaIEnOF4tLHVfwBLJjR
X-Gm-Gg: AZFdTZfkzNR1doYzs8ia7D9UygLHe/yY2DVRC3IYjLv/yhNXuo2KkNrW5j8TnVzq1gj
	akxSxJCITVVWygB3dSLNoKQXWD+jo7ka1XbRKlMSaIFNup086dLTgCDhDkgWd17Z08VLKCevAp4
	+7x2VMM6YXXrrPcr8yvI9WeznKWsJWVu+23azizjTrSSQZASI2jxSF+qLMYtCqWHdH3Lg6W/cwa
	w72HDDjFiSOa8qW2PAdPs/nX9Y2VHlLxh39mZimeQqhkJ2fWPofE2+Jx+3rilKkzoPj3zPfZkZe
	eRkweyk7t9BAa7Es4r8AllXv/7blhla1ueAIgHIUI9wnk0xqW5qF8Lb5chtJq/Orix9FVxvprNi
	RgmnoSmBPOSmm5qsG4JDPRsotA7bpTL5RzCN2cBo22sVdXB1CUVhQsUbZnkIP4E4OQW+s/cp40O
	5I0JIL04QzmW19Kw5XaELXX6KuYBTNwrrjY4JFL600hYh8H/K0BBleWlDlPoE+AsV9wAh7gF4BI
	+CJMUpZGVYwKqKiw5KR0+i78posIHF1FGW0lAez60Qup+WewdL1AeRioiVBvi0K3Ze/SPHkOW0D
	BVZkGfPekdWYd83+TedBF9dfBEtkUIdvnytTZGMdcAnLLe7hU2LwAWPvlKqvYCEiM/LgnzIAbOC
	/3Yj2jGVrISw8JQkp
X-Received: by 2002:a05:693c:65c4:b0:38d:3eaf:b7e5 with SMTP id 5a478bee46e88-38d3eafbd80mr14863937eec.18.1798627601734;
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rkvdec: vdpu383: Write the H.264 parameters where they are read
Date: Wed, 30 Dec 2026 16:16:30 +0530
Message-ID: <20261230104625.4f4c7c1c3bea-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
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

The driver writes the SPS and PPS values into an array, at the index of the
PPS id, but gives the hardware the address of the first entry and the size
of one. So a picture that uses a PPS with an id above 0 is decoded with
what the first entry holds: nothing, or the parameters of another picture.

On an RK3576, a clip with PPS id 0 is decoded right. With the id changed to
1, in the PPS and in all slices of the same clip, every picture is marked
as faulty. If another clip was decoded before, the decoder also reads
outside its buffers: that gave up to 11 million IOMMU page faults in 15 of
20 tries, until the watchdog of the driver ended the jobs. With this change
the clip is decoded right, and there was no page fault in 30 tries.

MPS_MW_A of the JVT-AVC_V1 suite uses several ids. It gives wrong pictures
that are not marked, and is decoded right with this change.

Rockchip's driver has one record. Do the same.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c    | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index 5ec755733916..b2aa9a9bbaa9 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -79,7 +79,7 @@ struct rkvdec_sps_pps {
 struct rkvdec_h264_priv_tbl {
 	s8 cabac_table[4][464][2];
 	struct rkvdec_h264_scaling_list scaling_list;
-	struct rkvdec_sps_pps param_set[256];
+	struct rkvdec_sps_pps param_set;
 	struct rkvdec_rps rps;
 } __packed;
 
@@ -102,13 +102,8 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	u32 pic_width, pic_height;
 	int i;
 
-	/*
-	 * HW read the SPS/PPS information from PPS packet index by PPS id.
-	 * offset from the base can be calculated by PPS_id * 32 (size per PPS
-	 * packet unit). so the driver copy SPS/PPS information to the exact PPS
-	 * packet unit for HW accessing.
-	 */
-	hw_ps = &priv_tbl->param_set[pps->pic_parameter_set_id];
+	/* The hardware reads the one record at the base address, for any PPS id. */
+	hw_ps = &priv_tbl->param_set;
 	memset(hw_ps, 0, sizeof(*hw_ps));
 
 	/* write sps */
-- 
2.98.0

