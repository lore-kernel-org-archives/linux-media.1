Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027327;
	b=GEFWX3vf16ARPVJJI0kweWB4RpaLhZk6/9TxocH/nOIEQUGGyjONSBxVivhUym8NIrGo
	 3svkxgm/WeHJIsl2+EE0AcX9FP8oJw7G5JASANgPSYLZt9pXeFRInn4V+fcm84elst9HD
	 DjLzdSoe24AwIoS7ZlIlYwaXqiBt3CgeqicRFEdj4naO94yCp4RJU5SEVKLl1JJHwHDcD
	 +IQoGckS2JQQTFmnV6yd8SeRM30wkgHwZaanmLLYje8PEAlZ2ncNLSyx5c5hrv31HlXe9
	 FtVXlOekAcPrKGZPsQPcvmNb8n8k6hGp6uPjUTUBCVhuq3oEzbwfNNg/anmJIcLUS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027327;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TQPI+yKymHn9FyIaVv3FUlhyas8mILHi38T69KgUA7s=;
	b=5T7/ztfEX2DIAbBTQ9xz4KrUVXTqpnTjLhFJAKG5HikNougsYrUwexsJxnDZECNeVbue
	 wd7D7pW1YI93YT1fS0oCsGvg6+2+LarH/XwnZFK7KK2yvDMy4ct5wKwzPIih02EMtAalP
	 CZofEqRHT+p4ytd7NjScYIn7knb4V8IqmQz6BioOWoQXbFCQXX0Df0kdxDMNAyjlhuguk
	 sWVLdMC9HJyQbft0WSQSiDf0KgrIlTzRm8XQD/WGZfD3+u137pBcdjXhruskSrrdG0svC
	 z29JLztcdNITROdga6gWmHxux98iKpupCIsMWxbf9Led7ZAQVh53KnLodUoe6ldFcEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Z+/geffx";
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E459606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 08:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E459606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Z+/geffx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796027317; bh=TQPI+yKymHn9FyIaVv3FUlhyas8mILHi38T69KgUA7s=;
	h=From:To:Cc:Subject:Date;
	b=Z+/geffxcV7fWQN73SDOeRr6Wa0EPQKAIffDHtjaphINNtIrOg033AsLZFyJYkmkH
	 jAnrzRCDiZ0SLcYcEFe7iInFTAlxHjgWKMX6a+LW5C8a1q74crOiY20Gej3IIXkLo5
	 9+oa5U/ntChYzdSj+iq6vJh8cZfxixoOBSDr9x4w=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 722B6CB5; Mon, 30 Nov 2026 16:28:34 +0800
X-QQ-mid: xmsmtpt1796027314t4133bj7i
Message-ID: <tencent_686D20895E59693EE0103399340AD321AC09@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X630ofaYHS5+D9/jRpeazYUlnlXpuaPkoSybiqLyr0rZPaHRmwL
	 5EdjztG44UKcrJMdGzOaZpeD7z+mkI2nAeq9LXcmrHuY9anR1qxBNh0mjETMjnq5ElwkYxXeL0f5
	 UitEZ21QKOU/nUtsPVH1DOsgYD1xD6/Z/YK4BGeiUx4czt51LjyilBoZb8/7u5xBnJub8uwI1/3N
	 PeQ+kwziBhvWNPh1TCZM2xONYiceIyn5NokCBwR4dyzTfra49pIMZwFAq2mbu1bCgxwnxicNIvgh
	 k+NSsKcxcL9Qv0LU1AszN1N+EWc2lEonOX4hxQ7gqsrdk4aV+TmwPPQs4k8JwSk4tJwDPO29JnCd
	 rpWWEgpLNN2gld/ytBiyrK54dmuzs+G1AFeXrHlBGgb+YVmfnMvAG/avVO1shIqiBz1BFV5+S84r
	 tMSx/5qJ7reJgpNUE55nG8WO+s3ix8A6QGoH4wa8HwJxF9Iu5MUoGY6GjlX5SQmnEBSr/hPRKfHB
	 fSCoaFs5ElYPmlYnCH8594lr0ccijs5XCBxJnCijKYGTyx6/z5PRk04WVlvbmJHV/PIPyOX9Aqf9
	 XXsWQtlSCG6ENN3+9tAc/35uOrmV9yTOPVfLJhCVyngLnpOWn2rRdgXuTaZPciRaBAEBrxuv0MV2
	 /f4z4l/xVIS+kL4b8U9bcWNC7Fhohf1AG9/rO0gfmOkmgbg2iJon/QforUs0fOf/4cOkZ8I2jyIb
	 n2NT5l3yjMQ8cIhWtHC7tzD/0Cnp/gaJO0dBqsw/xlJJHP1ro1LPdkNTLio8dWp1KPWtgglLPO5H
	 XyGf5O8kg9z4t2dKOZTZC5LRYKQlZy0RlJ+I0zsBIC0bl6v8V58TStM0yCsQmSmFNhqJvEJWvFpt
	 Aj5RHxzsDdKDrkhJEwb32VSOo/NMdiHLMNj8AtlSn2w3fVtGlAUwsYYiD2j60/RlvgDymHGXGvju
	 h3Gl/drVSD6xNR5L1z1CaGPx3kuKuK+OHm78Hpw+qXAGf0rV23VEL0PEyk2wpIWtx5VVmBSVz4lj
	 mk1RxwLA9r72HwbKopNnSE1jbq0C/QB42u4QiO7rKqzFuWKhjwtIXAXII+zLg3vnVZY0Wjsw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lin Huiyi <xinghui79@qq.com>
To: detlev.casanova@collabora.com,
	ezequiel@vanguardiasur.com.ar
Cc: mchehab@kernel.org,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: rkvdec: vdpu383: Fix off-by-one in DPB POC setup
Date: Mon, 30 Nov 2026 16:28:31 +0800
X-OQ-MSGID: <20261130082831.122935-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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

The REF_PIC_POC() and REF_IS_VALID() bitwriter fields only describe 15
entries (i: 0-14), with RESERVED3/RESERVED4 occupying the position a
16th entry would take. The reference address loop in the same function
already uses ARRAY_SIZE(dpb) - 1 for exactly this reason.

Commit 4ae45bf4663e ("media: rkvdec: vdpu383: Drop bitfields for the
bitwriter") replaced the hand-written 15 assignments with a loop over
the full 16-element dpb array. With 16 active DPB entries, the extra
iteration writes the 16th POC and valid flag into the reserved fields,
which the old code left zeroed.

Limit the loop to 15 entries to match the field definitions and the
hardware's reference address programming.

Fixes: 4ae45bf4663e ("media: rkvdec: vdpu383: Drop bitfields for the bitwriter")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index 3462d995d4..6a8ea5b193 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -313,7 +313,7 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	// Setup POC information
 	rkvdec_set_bw_field(hw_ps->info, CURRENT_POC, dec_params->pic_order_cnt_val);
 
-	for (i = 0; i < ARRAY_SIZE(dec_params->dpb); i++) {
+	for (i = 0; i < ARRAY_SIZE(dec_params->dpb) - 1; i++) {
 		rkvdec_set_bw_field(hw_ps->info, REF_IS_VALID(i),
 				    !!(dec_params->num_active_dpb_entries > i));
 		rkvdec_set_bw_field(hw_ps->info, REF_PIC_POC(i),
-- 
2.56.1

