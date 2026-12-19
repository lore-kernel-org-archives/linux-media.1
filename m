Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706212;
	b=M8g/wUA3x6nyuqLHrZctPGCxgRx1agcuv931U2XuBa8BsT9H7eTajxGwKsgSmEJSDs+1
	 N9QNw+v3hfT0yt1r7ImYKIGCz4z4Xl6v8T4yEQnXAWpetVyAV7NmfXA20Tz1crJ+3AFTH
	 ybdN0GXN/lY/frK/34Xbf3s5zPiJpxvXzlwzqUU+9xUmkyIr3hbLt2KBO5N0vVY2W3kT3
	 iyBLgPf85vN23lNswBu5vRidKNn/6QI35VFSE+yXTemxm4g9GXrqbDF1GTbeUXOboaIBs
	 zeTmjKtfVOQn8QQUU1FHzfHlaE4NNpvMdU6zn9U7ZGOVXPf/V54F3jG79Rv0K8SoFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
	b=IH9ftCsuslT2zJZBKSwf9HD5Io6H/Tgq0Ml5oWqVMBaPEV+H0EW+6YtjwvtXPqh2TeIS
	 sr1ZuALVDPXDNzQFXj1kyRmg6lYAO2TsDMPIgv/D8OvLEmc96+X39p+nLpS+HXKHvZbJr
	 MhXJrWQ/01dyb5zMuuPo5D0Ew7rZL6CGbzszIof1Dz08H/NmNROIeRgu4X+oUtUQqie/J
	 ONqr6lQ+LWzVMBmf+qTdTOVru7PX+D6ELPzdLXzdFHoeG020VHEQLZ5bCP6EwiLZGnXQ5
	 VZPyhLCI8bhWk+T7sLAFv1ZaTgJhfRce5ouX9aHB144zPPrbHyiysMaeUVV89stTt3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DF8606A332
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 18:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DF8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f52b18e6d0so14411685ad.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 10:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706211; x=1798311011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=oJKD47ICGWWFmRRHZd+idjlnPTO76tzTewVMsAhklK2kOTRdRTPOXbf5P3iJlJxwCx
         suY8FfBfHddaZdYr7+Y17brFkUFECIgpiRy+Y8PTT/1QAjzyBXG4zDqciqUszTk9U/Vr
         xo4jKeUztUSNhWatphPrlT1ajGET0KOR7ISUDtNq9LaK6aVKBuP07n/PSOJi/F29vluN
         5rWS0lXDtQnG0VaOpBwA96slmIra1kAYYR93yQjqAAKW6DnNEsjHfg3lRxkot68UyIkl
         /tBglsgRBtNS9s03BZJ1W8Xb3JMe32E3lftF57VbPETJkFHm0UjUN/7LHNnlzJe1siqI
         R7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706211; x=1798311011;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=0ipC9rHdAuzfg1cC96eGCFzN7ccKlShzgtI8wzASFxHIUyr0gT8Bq05tHQlPxwZRuZ
         Uh0kFBAR982bTs9UW/5Vu69Etm9kndOVks/7pGrouXxn4m0N3CvNPiqohaalb3VeBk80
         QuA7Lfmi4z8Z2KWqyKnn2mGSDoS1LOo3Adi1u/Fm0+Yyma1BrSJvQ1D3YNUeT08GWMMk
         f2gPcuI4Y3UYctoADjC2I5j8i5WffoA9OgpIyreBGLBB61kbgw8ijYsUkA1K3WKmwcEW
         igzstLeMBlLSig37uo8jCSImP/A386MYj39rSXcuUnZa6ixZgAaUprVZGWeKc0oz2iHq
         MpDQ==
X-Forwarded-Encrypted: i=1; AL+hErGgZ6Yr3rCvU3tw73WvHORDN1v5vQW5XBzd4D6pS4nbgNoSrbQO56V+3ATVxbFzz/nPHlNU1Tv3vehsYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzsUTzr7nOhmIxRgvn0JQQkYLV5Be66LbDgdIQs5TTw5523jG3
	p+lPa/9Ixcslwltzv8sF8CEUkPyA3z5F8rOnFQl6lZ1CpglLJow4vJ6n0EwDTg==
X-Gm-Gg: AZFdTZfKAm715RunqRik1dBP9lz/OYBowr0cM92/DkL+rAzD8ytkcUt890Vi2rO1IE1
	NhNoCKhWR/qaWHCi+ZSveOiZQnaGLE59xnd5JwL3UH9BAIok5dT7SnLAagVXWh+X1grluwEkJUb
	zLu+7nLd3MA92paWNt1Ho4PjNR/JqacmiUd5fIBLhLEFlKWadSxpPuaiSWI5pvALuVw9T6o9KoB
	LILzmn1zLBEfekebNYioGCJaQxWpRRM+rV24NMV0RGTJyGvjjK2r6HjI3m/fvDbj0/JxshkzAhq
	PrEKU19pd4jCBL28kTVpIA8ydc6jbmGF8DfAphmaog9R/vQtUR5x3ykhGsxqxAJJl5PVmqs6W/9
	sLA0pddS5JgikOquyrSidRWTdD37Fo5lV2qpdgiKX3A9CaNBItyKemdTzh4r6YbEJnqOA2P/0RS
	b8I83FN13ETWgN9uAux7fVpDrjyXbHhmcIveUk/sz8ZZds15v+IIGNmlVs/RwuVBAd/quT2pdML
	vUQoOlX2F7XiA/KvDqpyUGe3eeduWknzwv2Fh/aycXLY+RgT2boEKG63F4btWRz+LD1Q4wgKrQo
	XkLB5ySv15BJCjQrHzVuVijj/JS9yDsrs5M6nOccEET36bwm+N2PtJtWWdDvxo0Q1LCGFLJ9JjR
	zRV0JCstWRQwWzWYOH/y7obnY5aPG
X-Received: by 2002:a17:90b:3c8b:b0:3bb:6668:32cc with SMTP id 98e67ed59e1d1-3bb66683d35mr452856a91.47.1797706211284;
        Sat, 19 Dec 2026 10:50:11 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:10 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Sun, 20 Dec 2026 03:49:49 +0900
Message-Id: <20261219184950.913310-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

