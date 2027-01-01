Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762643;
	b=DekU46T1GXVUmM4Zssl0ZzEBjyclZ0cJ5kuQKcxVxTH/UCe3KAhDdbbrtIlpEk/Mm5UF
	 HXK/9blL7Wb5xooNen7TU4kPZLw/3+bHb7v7nCrilwHJLDGOVKr2ezHeC0Qm40slcswY3
	 3qMR1Z+iqaf49TFsWfXu9aKLmvuYEcOGEa6m4vj61OwLgR6S7DjmwvQiu4yM9+lmFYHN2
	 VXu+lIjfK0NGr2w0F0TcMBjzQCZ81P+R7fLxjqBHnM9yTv0tadFk6bcHnN8pGz/XBfhPj
	 GfF23/PBxsIr6gcDdVqtfMOlZNsYKS9qZFt54DQCSkJZ7loSaxgKVdfwbl3EhiF2Gkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
	b=W3Oj9TZvkldJZ4TjnDXfzY4H7tkw62JJFJbh/+yPgCBfPAfeqB3tgBvaCioS8Q544dWk
	 GwPkni8AeAos7sdkkRJebY2NJ6xM0GNJAdNVKmGBjGXchYyUMC0d9l68o+ya5ZX+IRZbf
	 7JQ7XNNFpy+CQgfPmdmgUTvDLr9oZOo03m2tHwCcZxNLNw8iyJRbGVTGCdxx7G86JBOrU
	 bNDHBVqQMi105RWITnjgQJqxeConlbBy3hEf+CGTJTU9a3ul1yXNIkMU/5WZqTuCt0sIp
	 ERhveMIySKxSDtI+aGGE2lTwdCgZkp3ABr0RywSyVlAxhqYpS/ncw3aokwuREnOPvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6085D606A696
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6085D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7438321f8f.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=fEPPcVbd35tTl5gN2jmv0DC/mpcRUmh/Uhe967oD8GaL3PCkOSKDg+5ha1/foHHYwT
         4We031hn/qD9OlzD56Q7vMFvQsfSBSBOxUFDD3A7ge/e4Ah/8HRUhuawBYHS5DDy3six
         qBAVldA1po6SAd87skbGpkwUpZyiEjR0KJ+hkVIgnX5SeaTvgX8jExo6s5zkYk069C3U
         XniQ/ip7UGwyfBQZ52EjANUrQ4F6gitHdvV3M3XMrL0VqdD4dagMwVxtoTx2T8pdoyRs
         FjIEyxNrOO4i9U4oQHa6oobiHZ4kMPu5nKzw6I5KYGsSEyZ+Kqp6Pk4HEmu561wcZDSh
         rsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=u2P1BpQ3Kk2dcX28K+MFc3yoPuzAvgHaA+1lOwqxCc2mBLmFdXaod1hIm9rQoge9A1
         aanD3TfqfJx326cjNdsVSQErXV4/aM57sJDO9MTqlDWQ+Cjtx1GtnxR7H7itQCj1AR9k
         duxczanJGzHAAz7ytyDal+TEyHN9v1QrN+GC57ThCLfNeDP9pcvQmxeZ+XjA9B1XXj0p
         QQ10eNIJHeZi3w0HUoQvUIPkaIpg0iYU58m0ADBmof11FatJg2VVZYHm4dU0rlOBBW/Z
         bOhq1p1dWkPpaLUn6V7DioyvEngkWhrXL0MULfj7zlwHHW7Ght8ZgmLbU7EyouR89y5l
         ZiQg==
X-Forwarded-Encrypted: i=1; AL+hErEQleL+LnW6tOFFjOTlKyETQbxkxT52CPX6YejAgmxxFzFrz7bBlvp+sOReDQeviBR53ROOpwEJpL6/Cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnxq8HSN7DJihesc2Yx9CBlSSCHvqGDaSF+ur5XQJKEHt3xTxo
	3MDciHQq3P74BW1jT/n13bNk/G1kHmByxsWXxixjsQqlexmiRplq9g+b
X-Gm-Gg: AZFdTZeKddt6VSgx2KeQfQRGvBQ4wzgXZYDAfleAJE06QiRAhOfTp7Z+Fbk35YmGpva
	zt+Q9PPXwO0h2CvReAPKMgXf5zGFroN2VTgt5dQonnLX+OBTbd82RG2+PPc4RcusdftHCv8FRh6
	/UNkNojegeajBqWqczt8yLFMbXv61Xu/PX1tXNkGpXoZa62yzg9xuLhKv3mfBqLRCHPiaQmZDeQ
	THwzDPIkeuywmllb1S9XVEjXKaCZI86Xk8cjxPy17H9imjITw0MqWvmabT+WLIuxX1/qGxP2dkO
	FQh/2VfM0iBhB91S5/9uT5PFYGuF0mhsmxoE5cyJ9POM6ywABhseXxip1D9PJcapui8q+Xmi2Du
	9bpgEwyjFLrYzCMelpgdLzh7tK5ttxQJioPs3wK/CP/DfPTcCEphwafzgoiL5TPCwVWnJBzn87I
	xxDKhkhCrffHoLoyNMB4q9AD9JSeshKy3iDt5s7fogXWjTy/sV0QCT4/wQ7GkmwWO4rcefN/z37
	Q+YeCAb2ISACJkJ4jyvKQLpPx4YiAnIHX+OFSoohb+WUOnWuEl05f4xBkFq9+YkrFeOWL3c0w7X
	SJhJADEQw/J0WJDK67zCFEoUk7oybnnwSJ9lRYboVPwuZeUqHw+Oc9dAri4n56pJm+Dqhrzci/7
	c6ys=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0

