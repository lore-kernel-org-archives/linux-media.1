Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902289;
	b=HY4IuQfdKkozCRQOKndPj+b+mvNLBFGXXOGXuE/AoAd1syzuc/JbZ7ZbOPfbVgtSA18r
	 rtp3u5z9FEU/eaMQWsNL183kZawXGS32ZTC1XNNwBaQfTsNoCH8oWMG5+AbdXWbRpi6tD
	 SBoRvv7uMHT5619h+92bx5QSMNQmOLFLS1nV+ghEyGnjYfXpOkvkqcQVrZCQbvcc+pIOJ
	 oyxpAh5no+RyMzkB03GuHKz4cq0z9gAMurpDsVhDl4N5y/Z84sVg/2FaGYHw6znD8rXjB
	 wz1uB1xcui+U5RW9SCFvvLDZE9fE5j6onm/QCN9cNX2wevb3z2ZbP3+vTviYuluBdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HeHuc5TpvGdeGzwGkjFQ96NXQjuMUzfvyKUWUTS8n14=;
	b=NybLee/+DjURXMo9xW3CenVZgSmJnmy55jdd/HOWz+49QWrhAQEV3WLsdjik3/m4g/Lv
	 B8G5WZb4/bsXVYuI5luOfsJvBg0fcoSeRzLnKYZVD3KdQirYHFjLDrG+XmciZv9SAm9v+
	 E/xUjd1bxfLrpWBZERhmxrtsyECxS3L9vtcKr+GshQtRzxCkyclaOw8ko2kYysiWEryBM
	 Hk9S6gmB4fFtZx+sSVlxo2rI5+gBbXfM1a+qlqMLseR4gofLFSjZqihunxOJFfF10rmvn
	 WkpSJFHTlMYx0bWpAFaofouao11UiHfuqV6yFRhis3afge4cDCTUwZ8ogBQnkDgwtwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjk7s1oP;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723DE606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjk7s1oP
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so333100c88.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 17:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902288; x=1798507088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeHuc5TpvGdeGzwGkjFQ96NXQjuMUzfvyKUWUTS8n14=;
        b=xjk7s1oPF+87zOvHdmPcIQfR1t47XZMJdHNr/c4uhHU8yi2jLtGdasQ59bN81BCFDO
         whBO/TVREJnQSUu07F1auTmDJex68W6VxZ5o7OKqtk9pyfyMjXi/y3HJA+tIlbxJcBv1
         kq0UK0pMj12g1a74Pk76/nLWDbI6hSnibzl3uUUvLK3IiMpFu3hotDWvlgVt3QYWEshD
         a9diRlDTMUSaJ5BCP6GgzanCNuAtrHv9uSi/Qvi9B7NR6uR6ElB6kIRD/VUn3twl7O+3
         qHohoykWoR7S8WqyeCECecTgY89ERiXgTdCVT/r08A+CS4Bl8Ac/m8ZeY0uBWvYhtsP4
         asRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902288; x=1798507088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeHuc5TpvGdeGzwGkjFQ96NXQjuMUzfvyKUWUTS8n14=;
        b=hPWRQgIaMNH/N/94pz46Yqnx/k8zlER8mU0CSU0lNMFP66rzZ7gxfE56z+1OFhHNkl
         pczOq8GnXOIIWnDEOtfOkBC6HOSoxt2wAS+YsP3Nh/VBoMdtfuD7akTpxKRODGrtoHy3
         u38yjC5v3ZJJe0Z9PcTf8wxTWzlw3/NtCq84PlrAJ3Whh6HYmETvbyGTi/6aw0IGnXxB
         q5e5zijRcU4iie+IZCHOgLf3oZCqqVkRg3otqxEwmEKgrLOliTMxLDnBWSFziW2ryB8I
         zOLX14j1UyUSBZeUxu2nEQcmFDe1w4IjmhYSIMTy1Mn6nCvteWOQGN/fHJ37UY//hMni
         fvPw==
X-Gm-Message-State: AB4q+uEs04pDUc82X7ykdfLJjZLs+b6WHVewWAzZb8keFYhKhxEOjELj
	ZPyJqEazl08+Bo5MhIKQxQyicSnr6Hmg40Ql0mt+sqbF4Lwndc5Ru1MaD3rSDA==
X-Gm-Gg: AZFdTZfeiG58M/31PINFjm8FpsNEyzCAXA0R7C3LIRk0fhYGmtXAwjJ/F4j56zdKH8l
	eYSGVhrMPelbYKQFHDZ3XMwDh+7v+CS+S9aGqeQ+YZYl6WSReKYfnHAJIx3bFXMtlhA/q7KZRMd
	Ymv5jFMnCoSO5ExBEgHFPBx/u9qRFvVJlx2RVbbSklRqSJOCNovPQnD0PIrA3OKdCodKrWd+tqI
	akheunS1MXpUtxq1Y1mjUxPuVpQV0BKxmOIEh7SYg22jwThpuwm+XZGh5QnldqHxgi1Td/asRMg
	9LT+BEvletNCX1ZLvDvODFL+RoHwi7PQ6eRUqLv1L10nBUl17A7JxttCCbsufrtmQ5B0A600gaV
	wygNpWuFu5tnQfMaFscGVy/DZ77eWR00rGaN/PZR6mXBcyl2JIBkXAw6gffY1M8+mZCndVyh61I
	e/eM+SmckUc6SahJ8IrCqf0XhfunIX899x9TkNkxqWB5Ev6zqg9V7YPVo4hTneG66a8oe7mBpVe
	8vkoJI7UkSFTPQ3DZyBv78ssX6bwwPdSmSWNA1/fPFIjEkmcaowQwlnFu5sTGSOj3lKbIdnDo91
	uOYgiKCO24tWbtybywtYSlS6HVSKmQnLbhT+jAXSmHEAajWIxoM+Q1IIgw8qF9Gl2cOrY34=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr584763eec.4.1797902288443;
        Mon, 21 Dec 2026 17:18:08 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm21270268eec.4.2026.12.21.17.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:18:08 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH 1/2] media: vidtv: don't truncate max_frequency_shift_hz to 8 bits
Date: Tue, 22 Dec 2026 01:17:53 +0000
Message-ID: <20261222011754.48503-2-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222011754.48503-1-prpatra1782@gmail.com>
References: <20261222011754.48503-1-prpatra1782@gmail.com>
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

The max_frequency_shift_hz module parameter is an unsigned int, but the
bridge copies it into a u8 field of struct vidtv_tuner_config. Any value
above 255 Hz is silently truncated, so for example 100000 becomes 160
and 256 becomes 0, which only allows an exact frequency match.

Store it as a u32. Now that the limit can be large, do the percentage
calculation in vidtv_tuner_check_frequency_shift() in 64 bits, so that
shift * 100 cannot overflow for shifts above ~42 MHz.

Tested in virtme-ng with dvb_vidtv_bridge.max_frequency_shift_hz=100000,
tuning DVB-T around the default 474 MHz. Before, it lost lock at a 1 kHz
offset, and a debug print showed the tuner using a limit of 160. After,
it locks at offsets up to 200 kHz and not at 1 MHz. Lock beyond 100 kHz
comes from the DVB core's zigzag retuning in 125 kHz steps.

Fixes: 24fb190e92e0 ("media: vidtv: implement a tuner driver")
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/media/test-drivers/vidtv/vidtv_tuner.c | 6 ++++--
 drivers/media/test-drivers/vidtv/vidtv_tuner.h | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/test-drivers/vidtv/vidtv_tuner.c b/drivers/media/test-drivers/vidtv/vidtv_tuner.c
index bd50b86e927c..8e760e14c934 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_tuner.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_tuner.c
@@ -12,6 +12,7 @@
 
 #include <linux/errno.h>
 #include <linux/i2c.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/printk.h>
 #include <linux/ratelimit.h>
@@ -129,7 +130,7 @@ static int vidtv_tuner_check_frequency_shift(struct dvb_frontend *fe)
 	u32 *valid_freqs = NULL;
 	u32 array_sz = 0;
 	u32 i;
-	u32 shift;
+	u64 shift;
 
 	switch (c->delivery_system) {
 	case SYS_DVBT:
@@ -170,7 +171,8 @@ static int vidtv_tuner_check_frequency_shift(struct dvb_frontend *fe)
 		 * right one.
 		 */
 		if (shift < config.max_frequency_shift_hz)
-			return shift * 100 / config.max_frequency_shift_hz;
+			return div_u64(shift * 100,
+				       config.max_frequency_shift_hz);
 	}
 
 	return -EINVAL;
diff --git a/drivers/media/test-drivers/vidtv/vidtv_tuner.h b/drivers/media/test-drivers/vidtv/vidtv_tuner.h
index fd55346a5c87..f2cab1489357 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_tuner.h
+++ b/drivers/media/test-drivers/vidtv/vidtv_tuner.h
@@ -38,7 +38,7 @@ struct vidtv_tuner_config {
 	u32 vidtv_valid_dvb_t_freqs[NUM_VALID_TUNER_FREQS];
 	u32 vidtv_valid_dvb_c_freqs[NUM_VALID_TUNER_FREQS];
 	u32 vidtv_valid_dvb_s_freqs[NUM_VALID_TUNER_FREQS];
-	u8  max_frequency_shift_hz;
+	u32 max_frequency_shift_hz;
 };
 
 #endif //VIDTV_TUNER_H
-- 
2.43.0

