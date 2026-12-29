Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516884;
	b=ipml9Di59ZJWmN8DilSm5CqlW0jHskVM9Hojq7oNaVp20fNV2giRA5AWqmIs2W3e2e2X
	 g32qT7Hv9dTMDZAPVjSC2R8lAh0SUnwa1hzIpip7DPc6AnASsO/MVRtnKgQZSITQapBx0
	 eimJPweSU2pPbjX5MHj8zM0afBSgyn7tvqoyzcx8y3+/Ii4iF6wqTtZwZ+9O4V2yGcoZF
	 wq1zJmeYksDW1xLCYTO1Lskhpk4RKNs3yIyXlQeAQaxeageFWnlkm4t5nOVsSAyY5pTKe
	 cLquJgvUwqUrHeKpGx+E+MKgXURlIdR8Fmkp0xtMYamm/LfrYwYHBIBt3UFDVURsEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516884;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BggUS6tBcsXSk+U9QCuazuv8K1nglrWrUqzZ0I8oCgw=;
	b=L3Br5VtFb2PGNvcMYID8pOiGowJpPaFdvVBZnOqE/6kR9tOqh3F8qr9zQ4D9fxIDWvU1
	 dTIxItst9Voi0oEKNSvQbMv2AMTxbg4Dy/eaY6oa/LjYqTv6RB8U9imZLUDFDZUacxojy
	 qMDTPLOyRGcArexl5QrTIg8o7CXccfiyQ3/cQwTLojbB/i9MN3SYatv34sc5RbZcfPhVC
	 Lm25N6DpkfC3PeTQCO3eXXz8WkbUZAwJkzpvpiXU/TYw9/RhKa1q2JUSzcwGKvVS7+xy8
	 h9KiARdV8k4sF6QFHQmuVWeNTb9ic2ji+ULmJzYtZejIpDMyuyoYkc4ItulzvcujNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aHX7I6lu;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B49606A31F;
	Tue, 29 Dec 2026 04:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aHX7I6lu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798516877; bh=BggUS6tBcsXSk+U9QCuazuv8K1nglrWrUqzZ0I8oCgw=;
	h=From:To:Cc:Subject:Date;
	b=aHX7I6lui95RQUig3ia6e0K90QP3CSYwqe/wEI1U8fO/2Y4aV+03AZbFe0ZYBKFY5
	 KA3/6Pr6LjyoJCDjfDUcELOi/OrCJ/ANje7YhaFJyY5IlPXb9lYhQVYcZDMYJypNrE
	 KOTv7wU+auxjJ2Mmy2ifq55CJIgzd2bXen4sczvw=
Received: from GuYanjiao-PC ([120.227.56.236])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id EF589CFF; Tue, 29 Dec 2026 11:59:53 +0800
X-QQ-mid: xmsmtpt1798516793to4kl2zob
Message-ID: <tencent_622924BFE7BA48AB3E47DEC6CDAE4A794607@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5vtli9vL+mZgGs271p/rc5JLYT3DO8BJfbVpa4Prm/RYZKKeLNW
	 0S8xVGGrSxgBC8Snwf6ZKgzcE0jygYzo9IbPEtAf4qVOTFY42v6LgtROwIAhFfs5QzsRKxiZVxTV
	 zn4QO9SvoZO3DpWbjZU2+ovWDYkp4VSFMU9PVv0i//32gMC08NkyITasmSMhJh9P5ulRaL4Q+5/1
	 unuY8hWfzDiX0QBtZ0a9StwrhCFV4Ox/mwA/Vvq4cjTz42AX3EeDObaJMcnF8gjlH+MYdDfjL9zR
	 h902XFWzqiO0qRz9tqDwtGpo5H3X5n6ay0ftQ2WxHOkRQgopeyR2EmyNTJ2u1HRVxx0+9g2NjmSZ
	 DZvVURSVtte4UMBkSFH0gJ9us/sM2+FjFnHP03CIytRKc2/9lpZeNDw36GMqhb7LWi+Pt89mAe8H
	 m77Cv7NocTXGKTkoSh9RdqgmKb4aA79CSfJ4x3rupDC5aKL/KK9YbkSf6+NYtOCTIw0zTfKsY/df
	 N42SjUt8LXN/wLEJBKiVucACiw45rODkMOoH/6qSql25i57u0dZq4GagCqon93zS9fAyNFKMGDmn
	 amtTCCrn014sOAswfDP45zgJ0800nXyNfKaZtvlve6eMvESDau1RxI/D9kGNHhsYa7j7C1umbJHq
	 8t1yS1AApe7lIUl22BHjxlorRR8PNSUIO3/jIM7ZOXVbamxvXHFKj1nU27yfxbiob2rgzcD8Ppac
	 6lWIEXx1qPFr7F+ufx8xhNTUgkYqMxZkv47ARr8Ta1ac2kFUlx9D2Ztu30lO45nHr4gKN9ij6N/4
	 eZKIn75xygsm88r3A6u9pq9N4AnYfpOlKqWJXeN3U7NRv0INSdTn5h8jHYmj/kWAA8cMsdTJY22z
	 EIWwTbpcbDtWwEyO3PWlealoNJp0jdp01Twfc6cl1J6/c9WBgifWhqRKYCBJK9Vk18LOgGd8GIKK
	 S1q4E7RBpJ65cOvdOXTpkL6InAIUfWkg92Re7p1Gw8G6B9zoOGTknIgVaJsAyrUgTFmJmDjR//6C
	 ob9GgXgG3lXEfdTIvitL/eFPsOOJDuESDiVEGRdEvJm5NYla55uuCTCrKKzwbt1efd9sxvag1LN/
	 VcDAP0
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: GuXin <2980440969@qq.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	GuXin <2980440969@qq.com>
Subject: [PATCH 1/2] media: i2c: ov8856: Preserve configured mbus code in get_fmt
Date: Tue, 29 Dec 2026 11:59:50 +0800
X-OQ-MSGID: <20261229035951.1587-1-2980440969@qq.com>
X-Mailer: git-send-email 2.56.0.windows.3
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

When userspace (such as libcamera) configures the OV8856 subdev with a
non-default media bus format (e.g. MEDIA_BUS_FMT_SBGGR10_1X10 in 2-lane
mode, where mode->default_mbus_index is SGRBG10_1X10), subsequent link
validation during media_pipeline_start() invokes ov8856_get_format()
with a zero-initialized v4l2_subdev_format (fmt->format.code == 0).

Because ov8856_get_format() passes that uninitialized fmt->format
directly to ov8856_update_pad_format(), the lookup for fmt->format.code
fails, causing ov8856_update_pad_format() to reset cur_mbus_index back
to mode->default_mbus_index and return a different mbus code than the
one configured via set_fmt(). Pipeline link validation then fails with
-EPIPE.

Populate fmt->format.code from ov8856_mbus_codes[ov8856->cur_mbus_index]
before calling ov8856_update_pad_format() in the ACTIVE branch of
ov8856_get_format(), preserving the active configured media bus format.

Tested on Xiaomi Pad 5 Pro (sm8250-xiaomi-elish) with qcom-camss and
libcamera SimplePipeline + SoftISP (ov8856 2-lane front camera).

Signed-off-by: GuXin <2980440969@qq.com>
---
 drivers/media/i2c/ov8856.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index e2998cfa0..7a4c2d91f 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -2167,11 +2167,14 @@ static int ov8856_get_format(struct v4l2_subdev *sd,
 	struct ov8856 *ov8856 = to_ov8856(sd);
 
 	mutex_lock(&ov8856->mutex);
-	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY)
+	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		fmt->format = *v4l2_subdev_state_get_format(sd_state,
 							    fmt->pad);
-	else
+	} else {
+		fmt->format.code = ov8856_mbus_codes[ov8856->cur_mbus_index];
 		ov8856_update_pad_format(ov8856, ov8856->cur_mode, &fmt->format);
+	}
 
 	mutex_unlock(&ov8856->mutex);
 
-- 
2.43.0

