Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805482;
	b=c5qudMr5VQiyvgNweHeZQ21vxFu2cGAohgZUCmFHTCsWfi0tF3r0C7PjTMA12lu38tKT
	 dXhaAmOZc1ePrmRlxjlneZ/2X0a/lcBrvZxnBjNV2e3KYqnPmtp3GBl/XkeDT/BKEXYWJ
	 xhMWt+W7OT3SE7LkrkhPIgHsgbiV9xvyWSa8mLO56HyyOY7O6RSnc7bSZvxCeeGHxuAMa
	 v7WNdD4enuRke+RG+j8Mxn1O8SOGZWL2vD6TdZOzQXetybapUkXnPLrf/WOX8toBM137u
	 ycgaTr8HbDhu5746rCNUgs2D9QxCmQOAx1jzZFBBLrSz3tmO+KAGCx2TTkCK70kaagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8nmxZrUd2E74MqYEzW5RKr5tTLrsHi3w1FdDmg0+3VU=;
	b=dt2KIIxJ96vdfb12fBg1smxATTB4meeruaWpKowASmJF1EaS+DoGx7HwOzkpd1yDzTs8
	 Wkb592OAs19BReiQgY4dzPhTDB6VkbDClUX+9ygtrcNFoAaiYUlTO/qiGKEDNCxFeeS9j
	 7jfhTu3+Vvyn1Pt4RpLC+kL+q8JOQ3rEKX033z8KRlzbH8junsrCeqHNiM6/M+qL1TmsT
	 iYnsFcIYTGcsYMtK2Hrq2Gu+57XobxbZoTo7Qm1ydsVzNTOHK4BAZR8x2fd5Nry1V0tqJ
	 zDXmsT8+C5fiw/vqYQ0e3s+TWNTHtiAqRAsKvZVouJqXX1s/BSTnYtTigu4d3wMTcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPOMsTN1;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ED4606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39ED4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPOMsTN1
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so201049eec.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 00:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805481; x=1797410281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nmxZrUd2E74MqYEzW5RKr5tTLrsHi3w1FdDmg0+3VU=;
        b=DPOMsTN18fQp2C9S5hH+FfpKyVxa2UibzO8nqERNuFg2rtiUhXBXEBnVCzgVfPnXVA
         awtWal25E1ksU7AHW2L188F2EADscKp+k7+qLnv+puO+34LrpO4pK7s1wX3olXr7DrRw
         Yl2FvmhcK/OAJCuDvBz+rqVMgIZeAGhPU/GV4zbrlBPRnrSiEzfyQcvSW8kKBx4fZC2N
         R5j9lVkv3aqkP2SMM705hWclx0kzlIjmoHWLiCD1GBAWAUAKqySw6byVOC7b+ohZuDeS
         HQtbOeI1/LYyPFSbIM0jdBDE/sdN7vQbdS3eaRgmIAYoBy8DqzcbHaNH7fuM0bJGJW9s
         6zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805481; x=1797410281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nmxZrUd2E74MqYEzW5RKr5tTLrsHi3w1FdDmg0+3VU=;
        b=kXLd8cEtlthCuuoZfkXIiaOdpuko3vJfwi9ANmJPNDtOmeG7BQLu5BFmDLc6Way1rk
         QorPTaa3Sdr72YO10Nk9fZUIHutSI5OtGFF2XgsldYdhhauw+Naj2N45kwjNcX0dRvZv
         TTOzfHHpfScXv9yv3O0M/tu9We1tFbm6U69EUJBcyMluNhe8CrcTUX5aPZjky+nAp6Z0
         nw980lFpQSmWWmuq2zdy5NW2Cu06AwqmrWmt8w1JXv17IdxuvakA2p7fv0rfYFPzJgQx
         3FFpNrMM/fq26AiUG2QtGbnXK9aSUJFyfbtPOi8DXSnlJArUw+urDDN7JKhW5UWxK9UV
         ryhQ==
X-Forwarded-Encrypted: i=1; AL+hErHTw9H/oX2GVcTprnp+rYN8FWvCLFgmQxNf62ixu3WKuqKnOJv1CijzhCiYHWkkqHyeiN64XQDr15P+7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB1tx0hxTUxg0VhmZcYRsiy65WCMae6fM+3Y/V3oymNHBdz3kT
	5TIMtBBD7ajVasWng45O/uLkM6r0gNEiilSeg6z7ExKQwH5nuXbhXawdO1cZG69AeafF7IUUpSM
	=
X-Gm-Gg: AZFdTZcEsXCel67pzzoscCLjGZUoU6NCF9PyM3sztJydf//8vihCT3ijCOaaZ/NdR0e
	+rVuJZbXM13Eq2tdtq0iOU08dNAXCXRhzYTHzS8cGwAZ73Z8b3/kL8Kg6+czCnFz7jc8b04WbeT
	8TXu4rQS+Yt5AVfpckdxgSuHGKeqJ16IgLS5Oecg55ZealgCaGIn6cLkegZ5uxX47QhkQCDGYKn
	XmpAflUAlHu3ns+f7HFKNNaIml/s+gVMOh130X/BQcsEGxlboO0t5BB0Sh7MaJxlFIXo88/elQW
	uhXxU/C5ErZ677xgwF6jGfaouHszWLd5Fb5t/oYX6jdpbYcCvMG0DPSbShYuD55/HRzIQBrCbPH
	IAX25bt23z5h4kIxsOBgcdxsX0Uk1tg0urWVCtKxLIYMm4E6pEvZv4tWspcMNy9cDpOD1Jsb8BT
	QZMe00IU/tj368AgoJqR7UWGFKt2Mq+SwRvSrmKOB/J0n2zPc3VxkYKFf/P/s1uwwmbNNYlSUnE
	O+rPKCPYoziGi/hyWW0YLzcHF8kv8jShcCdXAmBoBynVxtqlLB/E4EQyciHbjpNy8jsLVIw4iIs
	jI3WRCIsF5VUxcqYLHKpoesmXQ==
X-Received: by 2002:a05:7300:220a:b0:386:b351:d5eb with SMTP id 5a478bee46e88-389bc55fad8mr2810499eec.7.1796805481232;
        Wed, 09 Dec 2026 00:38:01 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm5585824eec.16.2026.12.09.00.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:00 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: miguel.vadillo@intel.com,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	mchehab@kernel.org
Cc: liruijian <li.richking@gmail.com>,
	laurent.pinchart@ideasonboard.com,
	mehdi.djait@linux.intel.com,
	linux-media@vger.kernel.org
Subject: [PATCH] media: i2c: cvs: release the subdev state when registration fails
Date: Wed,  9 Dec 2026 16:37:55 +0800
Message-ID: <20261209083755.73702-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

v4l2_subdev_init_finalize() allocates the active state for the CVS
subdev. If v4l2_async_register_subdev() fails, cvs_csi_init() cleans
up the media entity but leaks the state and its two pad configurations.

Release the subdev state before cleaning up the entity. A failure in
v4l2_subdev_init_finalize() still goes directly to entity cleanup.

Claude and Codex helped identify the leak, draft the change and its
description, and review the error paths.

Fixes: 8e2b43d2c10b ("media: i2c: cvs: Add driver of Intel Computer Vision Sensing Controller(CVS)")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
(next-20261207). No hardware test was run.

 drivers/media/i2c/cvs/v4l2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/cvs/v4l2.c b/drivers/media/i2c/cvs/v4l2.c
index 71da2d60c4f8..d00df0aa5bc8 100644
--- a/drivers/media/i2c/cvs/v4l2.c
+++ b/drivers/media/i2c/cvs/v4l2.c
@@ -505,10 +505,13 @@ int cvs_csi_init(struct icvs *ctx, struct device *dev, struct i2c_client *i2c)
 
 	ret = v4l2_async_register_subdev(&ctx->subdev);
 	if (ret)
-		goto err_entity_cleanup;
+		goto err_subdev_cleanup;
 
 	return 0;
 
+err_subdev_cleanup:
+	v4l2_subdev_cleanup(&ctx->subdev);
+
 err_entity_cleanup:
 	media_entity_cleanup(&ctx->subdev.entity);
 
-- 
2.43.0

