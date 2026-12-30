Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627607;
	b=ER0YDf1JNxmKIOANaGDhHfw58QdZjVsZV0sqx98OQoZi8YQcUcbXTL+KVDQouL4gMYzT
	 0/GGrU0o4RUV5nyxZNPdntHm3IqWDsuelZtvnfZNJkNvaNkaK9gi8I0E61ME0TlXSoJHi
	 75qMnXkM7Z1qowuCpptg9Zwle0D78nu0smvFiM6vCv3w89+Pwpye02lwWATfVhkGzLYcM
	 vAz1fCPcBKwqC94Tmy/7ZX3jufCBgnnvcu5twSE9BtpjZ/Pe5oXjI6PetzM7jxtsTllMM
	 KuLgp7yqo6eFRjNRhysIPZeoONs+krlSW9CzSZifL0VveT3FtglGDwAJOpUkSOpoDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
	b=cQg4CkaCbM+C8+dlmZxZEqJb0LBjduESxYkopGp6jU0+QF/PqNh9S/7Pps7H4rDrQCQr
	 7evtR9BvSDrvwFwWbN+ThqW4mDwN5zvvi5pcHiolCNpaAUnBpaVWPSv2lB68huFwYVbiL
	 H7ufW0W5cqaztxJlgZyKeS7E5E9alMeewPjAs/ZScAB5BG4RW72CyfQWdoHNUro8QW7om
	 esDFG7ut0gJDF/ASBTxsR85dvVEJPgfmLY7Acw/HqIB1mApTVV/0omJf97CYFNcAx6z4x
	 CUEhi/JKFm+8XzKocQwrp1LoNdrLkQQcSD2WEMV8n144FR/qGcQ86B/iTMvSqPumGvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09MTFfK;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E69606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 10:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E69606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09MTFfK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16713525eec.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 02:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627606; x=1799232406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=R09MTFfK6zThVTlmmqye9Tjrc/oXqKH1LPekv3LA3kXd3Ud54ovEHaxTuRAFSiJa29
         GdMpuftPwHywNbVOOpxUGe/icTr611bdzKh8hkhhQEwbzvPzRHINMSfelZExxpEf+aPs
         UM4TXw0YnOi4wxHpmVYu9U1/4Ij8OuLJdHh7Lv/gXQb3L1S4kJxA4sMDn4ujxhB2Znj4
         BNugRYIKvKfdQKpv4P8EQ12Ji2BqedNA8m3FCcPbY7nXPdg5M29bDyk/dp09cNC9hQ4b
         gPDhIIKKjN8ZDkrdN285DU7HcTbOw5C9O3I9sNmlkE5NbWRBWBwU0MGdCvE9FOJaaZ+m
         VlIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627606; x=1799232406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=FLah45O2ifxDGG0hVZNGnchq1dApHr/07yoWxBUXdcOzMGgrtnc24FcredszppgASU
         6etpxWMGSrgnuDc3a2DT3KVSJSnqy2cLVlOB7MfzVykPS0HIwg0XdOgj84M/WUaDD+fK
         cEXTGJVEXQfelgWLmDbi93i/+CCdBrACFBLPdSj4i26czKTetly/Fq4PRbWeVkyglOcB
         MUcvgGk2YdkG6Fkj0uvlzzRdzOgKkYs+EV6o55niGqSe8venFY47eirUZS9t2PoXiqq+
         EJS4Z8xfgbw76TIFyh5NdOENIU1Reqoq99qEYEkPvVJBNPnmr73v/oHxlFER948ujXKr
         cUrQ==
X-Forwarded-Encrypted: i=1; AL+hErGpHopsJYQjPo1O3mI4u/1a0OVF7R3rP1SK0Fpqe3AogIJb/BkFJe+ZWcKK0aRjb2NR8L2Lmd+yBZRKLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/1tjmQl43DT/jOURNhRmkW01wh4yEJKRiIl2inckf97CDPUV4
	6jkUP5HUGoC+iTq473uVpenVJqrrbQp7cyCG23E6gLlUiQkFwPAPZZB2
X-Gm-Gg: AZFdTZcuNAGGiHk8rX9RKOheoWkjJabWE7Rjk6dlP5NDEej97ds3IRFhFIoZGQWSQEf
	2qVg23U6UobBNzDYE0okhRjb+u/pIZio6wEm77eDXpYRNMbOrQDTZMbQN2HyB7n+1alIolqYwT/
	v7DLtvykpR+uGXU4+qWhqjWJavKWi8Ayxk5WWPcBDLJ0DihLDj1sGYvJqMQep2UFjP2jTIVZLq1
	Sg/4P5xxNfzhse59SUWDlGekaE+V6WwGvzqI+nBeSLLcPGBEGFbHM2+k/YuQvIaE5J2ec/ln2A3
	ldJ5+G/X/BMTWmi1K8gg6Gwt8yVs4Etq8Xq5KVPlcCXWdKZLu6AYEEWVLH47ZhAxh39zHeIavzt
	p6+pZV6G5GsKkBIikOaD/UPgErRQ5oHXxqm6SFQzHCdG1mVc74wnAvtKtwzH4++epQ7x/Xkrc8n
	aZWClBf7JduPnS5QNxCq+zA6lt2ozPGs8fSxU5t8osnOSfY2iH84OdW85PG3cinx+LYA/jugdHB
	HKvY4l+cJld/9hm5YaZwv5ujjmNyPjITORxT0fb71IedBYiNsZJvoMtcrYdfGgwYTSPlMSaFAez
	Li9kaD1IPxNC8uoBoitgfhFbDBlsgTnL1VxYgn5ef/Qkn9qw/EPevdUuOqO1di+96FAq3X/cbuG
	cx7yj5tdCu0w6DGux
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr30277645eec.19.1798627605719;
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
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
Subject: [PATCH 2/2] media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264
Date: Wed, 30 Dec 2026 16:16:31 +0530
Message-ID: <20261230104625.d25734c2a2a5-utsavbalar1231@gmail.com>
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

The VDPU383 takes an 8x8 scaling list as four blocks of 4x4 values, as
Rockchip's driver writes it. This driver writes the lists line by line,
which is right for the older decoders. Streams with 8x8 scaling lists get
wrong coefficients.

On an RK3576, a clip with an 8x8 list of its own in the PPS gave wrong
pictures that were not marked as faulty. With this change it is decoded
right, and the same source without the list stays right.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index b2aa9a9bbaa9..e5e763cd647d 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -89,6 +89,27 @@ struct rkvdec_h264_ctx {
 	struct vdpu383_regs_h26x regs;
 };
 
+/* Unlike the older decoders, this one takes an 8x8 list as four 4x4 blocks. */
+static void assemble_hw_scaling_list_8x8(struct rkvdec_h264_run *run,
+					 struct rkvdec_h264_scaling_list *hw)
+{
+	const struct v4l2_ctrl_h264_scaling_matrix *scaling = run->scaling_matrix;
+	unsigned int i, j;
+
+	if (!(run->pps->flags & V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(scaling->scaling_list_8x8); i++) {
+		for (j = 0; j < ARRAY_SIZE(scaling->scaling_list_8x8[i]); j++) {
+			unsigned int x = (j & 0x10) >> 2 | (j & 0x3);
+			unsigned int y = (j & 0x20) >> 3 | (j & 0xc) >> 2;
+
+			hw->scaling_list_8x8[i][j] =
+				scaling->scaling_list_8x8[i][y * 8 + x];
+		}
+	}
+}
+
 static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 			    struct rkvdec_h264_run *run)
 {
@@ -425,6 +446,7 @@ static int rkvdec_h264_run(struct rkvdec_ctx *ctx)
 				    h264_ctx->reflists.b1);
 
 	assemble_hw_scaling_list(&run, &tbl->scaling_list);
+	assemble_hw_scaling_list_8x8(&run, &tbl->scaling_list);
 	assemble_hw_pps(ctx, &run);
 	lookup_ref_buf_idx(ctx, &run);
 	assemble_hw_rps(&reflist_builder, &run, &h264_ctx->reflists, &tbl->rps);
-- 
2.98.0

