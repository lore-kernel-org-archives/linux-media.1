Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816094;
	b=RQLi62PthS2VNcWD7//qENaslhLx+MgmAOpsvlMEpuuhk5tUlILeBCmetD+y9F0xDIvO
	 RfT/y9tZqvpK37ucVl/4yP6iE1BBoM0JqX9/siFNJxbT2HrsI7roL2RwwoTdMa+XGMzPo
	 d7Dq5BvgPcDpassPZu5cmPoKU8cqJAye6YfExWoes8RG4WGXE4Sx2d+2K8j6RfLvb0tR0
	 4v3b8Sy9opdnjFxp7DQ9ywYqlMrQ9hYjK7E3vf/p8Efdaimwtg/qwhesecFkuvUCeWYMw
	 WC1L8jhCjDjo6oA8yd5H16xzi22VbcaiwDxF2I7UFV7YCe/pVJ2HebJkk2jmvUIFF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iM/C+47WMLpp2PHKrJa8jNeaHOFI7s8AdKwoNQHdpUM=;
	b=ryXcw5GZITx0z8wOJ/cb6bHKYKMI546LkqpKDOGw5uY8IYYYFTcU+IFyjnNVijBR0KM2
	 WVNpH3iXqUP2hwscKHeK52f6SAXT+Oij0BQo2aN05/EWxhCHsRkP3b0Co7ov3rmTMtgVT
	 wnV7bMSWNgAT3AYmFXNfZtkuZk/UTBl9DZ7F/7BGPbTOReb3jXAej9H85OYtG6Boqa/aV
	 EhdS1SPwVmJqrcKWxn7gX9DiZZO+qHsW2Xp2czafWZ0eIb245XJ+XStIHqQRQkyqJeULX
	 YHLFIJrE6K8zyYPNClhRXHGizqYtJCcpLxQD82UsGhtJTmO0yRotFpY0gF0F34B62DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydteWZ6k;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2CD606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2CD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydteWZ6k
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213922de73so55131746d6.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816093; x=1798420893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iM/C+47WMLpp2PHKrJa8jNeaHOFI7s8AdKwoNQHdpUM=;
        b=ydteWZ6kWl+B0QinpV/HLVP0BuRYOqZnPtZTzmGcVkzriXty9mM7an0LGaUNKN7PCv
         3HkHFl8cKhdK9bPQmWTqT03o7+FbMvlY+kLU4Pg8tVKC8Bivut5lni//0RO5SgsZWoXg
         KAZgI1h3ROpG/t5s7HV2gFrKdH2tUY5P2JulNDezTMwLlX7GR635cID64RuuBJMrBQ6l
         pFlnw3OFHBcg7guEbi93VAJPzptHcKbsxqOtTo4rogZKljsmd2X2px6pjNtV0Lr+1rsi
         UDj7ibbf8/qiMT55BO+MHe6gAjGqJ0zfPVZCz45W4RmmgOHpHqVrJ4MbnaVj+8yU7ycK
         J8tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816093; x=1798420893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iM/C+47WMLpp2PHKrJa8jNeaHOFI7s8AdKwoNQHdpUM=;
        b=kxS9zfZZMk4uL0KF9VSlAilIciJaIrQlbFB16oWHJ9DKJf68OHhDH+LaK6/F0h3TT2
         353s8ZH6eMPwSDrVJDmx7I0eWduOJxnocd4uEQD50r1xHQ8cDy4iogCbFXptGS8vkk1l
         Y3JZfLphsJVN/Tyl+galuVva6uyaPaZNM7Dty/TsXp0r7hcb7l3iO2OTJ/NhxCVEdfLQ
         DHQGGS6B2NW4ebEUfC8hD9QPYWUzkBYDrQoivfIuwbHFdVHFQo1ir9EqTR6jFeDAKFAj
         A7HFggnBjTgdAvp0EpJ+34keIqwRem2dHH+DBjdgomwkhZV7ZdtCTzkoG0mnacaUreiD
         f8uA==
X-Gm-Message-State: AB4q+uF39EdytFkKcgtjk1LAZpqK2r1zR7yjseAg3kK9s0sSKFQcIdGu
	4//X9Trz7AqpWFJJqvw4SL/EBTtTEmeeLonfHJiXeUYtNr3SVNwnWvzOTGzpbQ==
X-Gm-Gg: AZFdTZfnrGtSe1HqpBHTviQifoZNS20ZOV3Cy4P73WC3J8vnDz0YDNWzm4GO2ULGamS
	5TyqgNgELJAKfRN5xe1NJsOJLhCJ+1bcMynBsq3wr/d38DvH0tiMyLkIIcGIUEHMhLFW/Pb3Dj8
	wS9M+0JBrSGUr9htZzW7qjf+692AMt9fH0ahZtw8BMScoa2+TRzl1uXOPvXIE3KeptGSNiI7odD
	zX3sj4S/8bRb0T9zL7+sYgHsnUvIFS0Jw7MM+RoLnXyq0uAMsTsn32rUXnE5Lk3s1RDNcFoqHwI
	1FQg7x1wF+GUfnYoCy/o3Hr0mnGbZwjZEyCbc+oH/xjD3YKmqsPbXTWKtOtRk1degdvRkuBmiSg
	bHJLtMB159hfOtQO5nirz/pULGcH4TOWdgdL59mrBfq4Z0NzRRcp7NPLMMC1h+JZa8PBy9SKSWW
	fRJeEY0YHLFUgmRCVMleiK4RfYHYjNN4jyueeZdvoL4mORVWEwMZWClk71UN/hb2Yr39O2H+16p
	CuqgTVa9GDMPFtUdVOLxN3HOhnixXgAGieJ4EK2lOsR6+T2w4u92eeTxtmb4Fjf7HWzvISDoYoJ
	dUiiCpWODsmsxw/+hEflZWO1GyIrd89zHQK8wQ7w6nufEal5v1fbAiwxCqB4IMpQ1BxRve5OMRi
	qcGv3PQ1M/OGda43UitAOlCoxi9b8wA==
X-Received: by 2002:a05:6214:62c3:20b0:924:7ee1:271b with SMTP id 6a1803df08f44-9247ee12bbamr51770916d6.17.1797816092697;
        Sun, 20 Dec 2026 17:21:32 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm8898676d6.37.2026.12.20.17.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:21:32 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 1/2] media: microchip-isc: serialize one-time WB completion with s_ctrl
Date: Mon, 21 Dec 2026 01:21:20 +0000
Message-ID: <20261221012126.22010-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012126.22010-1-gyf161023@gmail.com>
References: <20261221012126.22010-1-gyf161023@gmail.com>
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

isc_awb_work() checks for ISC_WB_ONETIME, updates the gain and offset
controls and then sets ctrls->awb to ISC_WB_NONE, without the control
handler lock that isc_s_awb_ctrl() holds when it changes ctrls->awb.
An S_CTRL in between is lost: auto white balance stops adjusting while
the control still reads as enabled, or a new DO_WHITE_BALANCE request
never completes.

Hold the handler lock across the check, the control updates and the
state change, and use __v4l2_ctrl_s_ctrl() for the updates.

Found by static analysis.

Fixes: 90a493a34917 ("media: atmel: atmel-isc: add support for DO_WHITE_BALANCE")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 .../platform/microchip/microchip-isc-base.c   | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/drivers/media/platform/microchip/microchip-isc-base.c
index 963d5fd53..032b5ff61 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -56,6 +56,22 @@ static inline void isc_update_v4l2_ctrls(struct isc_device *isc)
 	v4l2_ctrl_s_ctrl(isc->gb_off_ctrl, ctrls->offset[ISC_HIS_CFG_MODE_GB]);
 }
 
+/* Same as isc_update_v4l2_ctrls(), but with the control handler lock held. */
+static inline void __isc_update_v4l2_ctrls(struct isc_device *isc)
+{
+	struct isc_ctrls *ctrls = &isc->ctrls;
+
+	__v4l2_ctrl_s_ctrl(isc->r_gain_ctrl, ctrls->gain[ISC_HIS_CFG_MODE_R]);
+	__v4l2_ctrl_s_ctrl(isc->b_gain_ctrl, ctrls->gain[ISC_HIS_CFG_MODE_B]);
+	__v4l2_ctrl_s_ctrl(isc->gr_gain_ctrl, ctrls->gain[ISC_HIS_CFG_MODE_GR]);
+	__v4l2_ctrl_s_ctrl(isc->gb_gain_ctrl, ctrls->gain[ISC_HIS_CFG_MODE_GB]);
+
+	__v4l2_ctrl_s_ctrl(isc->r_off_ctrl, ctrls->offset[ISC_HIS_CFG_MODE_R]);
+	__v4l2_ctrl_s_ctrl(isc->b_off_ctrl, ctrls->offset[ISC_HIS_CFG_MODE_B]);
+	__v4l2_ctrl_s_ctrl(isc->gr_off_ctrl, ctrls->offset[ISC_HIS_CFG_MODE_GR]);
+	__v4l2_ctrl_s_ctrl(isc->gb_off_ctrl, ctrls->offset[ISC_HIS_CFG_MODE_GB]);
+}
+
 static inline void isc_update_awb_ctrls(struct isc_device *isc)
 {
 	struct isc_ctrls *ctrls = &isc->ctrls;
@@ -1394,6 +1410,14 @@ static void isc_awb_work(struct work_struct *w)
 	if (ret < 0)
 		return;
 
+	/*
+	 * ctrls->awb, gains and offsets are also changed by isc_s_awb_ctrl(),
+	 * which runs with the control handler lock held. Take the same lock so
+	 * that the one time white balance completion below cannot overwrite a
+	 * mode that userspace has just selected.
+	 */
+	v4l2_ctrl_lock(isc->awb_ctrl);
+
 	/*
 	 * only update if we have all the required histograms and controls
 	 * if awb has been disabled, we need to reset registers as well.
@@ -1417,10 +1441,12 @@ static void isc_awb_work(struct work_struct *w)
 			dev_info(isc->dev,
 				 "Completed one time white-balance adjustment.\n");
 			/* update the v4l2 controls values */
-			isc_update_v4l2_ctrls(isc);
+			__isc_update_v4l2_ctrls(isc);
 			ctrls->awb = ISC_WB_NONE;
 		}
 	}
+	v4l2_ctrl_unlock(isc->awb_ctrl);
+
 	regmap_write(regmap, ISC_HIS_CFG + isc->offsets.his,
 		     hist_id | baysel | ISC_HIS_CFG_RAR);
 
-- 
2.34.1

