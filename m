Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942858;
	b=mpQnvxhaxOyCTNdkf5WVpZSIHVAoPygM8dEAsV1/DykIz+s8kQ6cttHco9KQNdTxOCI7
	 GNYrRrEGEVqgfyU/i1+jlGGWJPyZti5Bq0p2mOSNqw6pAtgrFcfIcI7JYt4J8Yf5z0HqV
	 iXD9+q7qYUyOIeBh7WvlIbGN1/EQBKu798rtzGOkY72l2wMZeaQ3MUNEzGVlzqjebsgBw
	 wL51Kl/M16vXYnPYCMbbs1SXGb39CDgGOf+oGCZ++Kzm+AKpBZCQ1iEGkLdxTOYiU+syR
	 +V3OrZe3V6oweiJBmY55BWEEi9HGQ9xqS7xT5Lso16S+lGfyJYRWrmc29JpkkUdUogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pbIpfSuCzJ2fpJukIr6G/MPEYvSfMRhuSG/5+OL8QNU=;
	b=I57RCsrRXBgOEoIn4Ig2p0I5bRhJYoyCtI0pCr7jQT1rPBXUG/yJolTvse9TZa4p6g2z
	 SuNUvrxAkmKtYCMfs19yyMOD/FJAwES1WnWbHT0TdIA+JQHBSZqjnWJG2Rx6vMJvNOkoC
	 4W8Tof8AxQRb6xxd52fxCuD5YcWuVUlbCmWz/UiwhJtEWvUJ7ZQVh3rhnC42LXpxDYAYc
	 D33NmQLmM5YzC5+FgIhduRU3Hvf4mYdCo67t2Oo/9ksKNAmkrsc8lRAU1o+wLAc6JXYNd
	 vRRsusv67ow9NrlAdbdv8UUO51HFRN752cv8vQ/I/msFCqLdajHO58VmoKz9aEuEvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXkd56fA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2FC606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 09:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXkd56fA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so6227203eec.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 01:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942857; x=1796547657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbIpfSuCzJ2fpJukIr6G/MPEYvSfMRhuSG/5+OL8QNU=;
        b=GXkd56fAHeiX1Z+aD1xIGOYuHFXasih18iIEqzexTsUuGDjGf2L6p0OG0R6KGph8WO
         99I88YHYaOywXZT7d+rbFU34o7Ck04SuSiNHvrfKWWT/PbvaFDHiVa9cnHYKALHv7Mbv
         g3q4ViDlXQaQtVA5vonEji9Lk4pQgBYzRybhgugK6Mi/4OTAtXPtNfExB6/DOFuG3EU0
         jCUYPJjBhngWLKvg/RuQ5HzRyjd/lBjl/M1vipV69ggGmgLhOpE+MbrRELnhahbrFw/H
         ppHpHF1E2dJ3+Bng+YqEC8MB+phKnECO57PQ01eZy2XFPkRW43F0uGwhODswcclU5vAh
         4VZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942857; x=1796547657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbIpfSuCzJ2fpJukIr6G/MPEYvSfMRhuSG/5+OL8QNU=;
        b=Sl8PWhgQy43MBRu4Qyx3Fx49a7Tv7Z1JMn60t44y/Pks39H91k6WYINrvXpPVc8NjV
         eGkhfm2SF4m67/NcQlYKZfzxpUgN8I+rgUpXNEguRjP0SPDt3ItrZ9+RZilS/DUo1Vpw
         +yRolL/+oc6EhzFMuLhpAduzcKAqbRI1Q3Rsum5ZCdG55cFXasNZfh3jzTgj/vhf4zD2
         apeMI3hkSVbvv0MlQihO95or0XmwwlXNXXdFx7d6yJVkItGX7K9zwbBIsT6cFnpaaHpS
         VnyzNp6+BwjCdXzSMxnlFaIvV224VdJqLeJwfOQ7xVjxNt/ITkUwnMEWPG1+MnHAMYS8
         bOVA==
X-Gm-Message-State: APuU4Z9UK17j1czeRz3mAY0jnk9y0HxtWl5sXaph9JIW1/al/hslHAIg
	05qHZ8jR26nWcQRYABCoM+oBtW0w8FacTC+mCJhVjuEmSFlEjv14CtEQ19myhQ==
X-Gm-Gg: AZFdTZdSXH+f+EFcQkerB6Jmal8SZyyaXAzvbMClvbqTQ8oceTMxcK1cr2De69VNikh
	NUs7XkYwHzqVO1p7oKrhLoEo/YE/cvg8n+fN3zCbaLFxSyORy+vAGaRub1uHz1/yFuyuKdcakwP
	HFVjf5TLbr8wWdCSkXpO9E26dGkkiRqGwjo+90X3Bo6JEQ0Gh/DQHuXAZ2uq8PCcie311K1/y8D
	O1GOiUxpWrqrtUhDuqriO9knTi1VKwSgkfdIufnWzzgaBA0X+NqfXkOl7iyKwPnGJ0OIYF0brR5
	gU/4M+pHZ17GGPl9SnonjfEtdF9ohf8+sBpAqd4wcJh2NgHjmH3Z/kl0PWuV3ZE36CLMGrEkk2k
	S14UL4NDw82QPe2wmKf5gtRuS8Eo5ZwWusJDN3G3qVvAr3qxpkB/Ve2AmG5s8fX8LjSk0F3EQOU
	UXvqIiZIOGLi6Q4etN2aEBohW3IhRFB7RXIdQFoPG5AJDffonR27ZKM9hlCrDhb56vMyWSy0wR4
	E/DoddFAzslvfMSJgqxlAI0u9HB6HdluAztbJhSMhlgb/hhUE+jIcz4iQ7rWZUurwZE6ixPtBSC
	MOY6xVaxCYUlh/fK4qMzvuZPdvCiLjZ0ytGVZykFq6cBQEg1rqQn/lKoQkfFS6AYEkRyFYkkiPx
	O
X-Received: by 2002:a05:7300:a9c:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-386c453e1demr15582374eec.14.1795942857154;
        Sun, 29 Nov 2026 01:00:57 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e01:1e52:9478:af42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm84260180eec.16.2026.11.29.01.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:00:56 -0800 (PST)
From: pg.radadia@gmail.com
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	Pragnesh Radadiya <pg.radadia@gmail.com>
Subject: [PATCH] media: cx25840: guard entity cleanup
Date: Sun, 29 Nov 2026 14:30:50 +0530
Message-ID: <20261129090050.209759-1-pg.radadia@gmail.com>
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

From: Pragnesh Radadiya <pg.radadia@gmail.com>

The media entity is initialized only when CONFIG_MEDIA_CONTROLLER is
enabled, but both the probe error path and remove path clean it up
unconditionally. Guard both calls so the driver also builds without
media-controller support.

Tested:
- Build cx25840-core.o with CONFIG_MEDIA_CONTROLLER enabled and disabled
  on v7.3.3 and upstream HEAD.
Signed-off-by: Pragnesh Radadiya <pg.radadia@gmail.com>
---
 drivers/media/i2c/cx25840/cx25840-core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 7066b2252..91794ec59 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -3961,7 +3961,9 @@ static int cx25840_probe(struct i2c_client *client)
 		int err = state->hdl.error;
 
 		v4l2_ctrl_handler_free(&state->hdl);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 		media_entity_cleanup(&sd->entity);
+#endif
 		return err;
 	}
 	if (!is_cx2583x(state))
@@ -3986,7 +3988,9 @@ static void cx25840_remove(struct i2c_client *client)
 	cx25840_ir_remove(sd);
 	v4l2_device_unregister_subdev(sd);
 	v4l2_ctrl_handler_free(&state->hdl);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 	media_entity_cleanup(&sd->entity);
+#endif
 }
 
 static const struct i2c_device_id cx25840_id[] = {
-- 
2.43.0

