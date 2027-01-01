Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762642;
	b=jJ30Jmc5WRPH1iss1ZUHlD0G/9dNuOSHkEo1OWoIiZduRtHWZFVf5syvdq840einFnch
	 8SeelLX+4kguZ40/iS386pXgbQK1D4mMr2/IIUJqv3yvVy6C4Vep2Xv0cW1ceA2v57gPM
	 QRcfaKRTs2JkrM1R4MgSyKegY/DoemuIbG9eUTCPrJPTya9jTv+bDZC3AM5E5w2Snk92N
	 UXH2gPKW3sHIY08oauWPThJalA9LLOxTgka7lyosSooiL6U4Nmnm+tDMTtbI+AeV//K3e
	 c/hB5aztYTnnrSegDjpUvZ+XE1yE5N097vyhdASfe9e7is4XIvL2/abWAAVhLypMU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
	b=wUIUN/B8BmQ+lReQVgc/ZPcyGF+lbq+Rr5uH2fPAZ4tAwtXwFoItRSE4jtlu/EgS0zNQ
	 4FepcjabZcqP3dDJl3idpO+cjtibKdiOYOdkgDks4hRWXVKly3U1v5tz/2BkUekNlQP6j
	 Lo3CPcLeQhYJ/Zbd/dhynG0Z1Du5n4u2FHp085kJewEufjbITw5rTf85itS3LKKuzkq2T
	 tvOotHcuVDyhQ/W4DfBIDKA7VP51PS0FW0ugA6rK3AFQDzZuzc6HZm7pMM5TN/0f2ObAP
	 NOH+MFzibQRIMlEFesHgXU3Vj5hvHcQ9bnsNWyvFLbDpHilJDvMYcWi+mJJG7nUAAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdsqRRsH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438BA606A693
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438BA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdsqRRsH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so71828145e9.2
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=WdsqRRsHvUK6bQ44OLtix9Ove36P40uZgHbXWPua8ouSoFpU7LmuICLe+AaF4Qzqwd
         wzKo2UubL0PCw5WYFNXGaKrpndKSGYcFejNDgY1OWWlGzs84f6PZLMdZAenESsaooj+L
         srresqZgopChLmWxLlpOqWScBaDAx0+Ls7djAqk8rwdcAYEX0ONszshQ2HFlmXZc3I2W
         rs88OVZh+4eP4P5Kb+CfsehvYzAdaNbsYmwZ/DOHRy70NbpdySEdHQGgY1iYdbOgbx46
         mV+dUhow/rkrjYE+p1SLCls3sLyAd7DcSvNnHLd29YYdRCsZ0nzSoK1MpyxkQcxhnCPQ
         Mkmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=jquMU9oMtcTeyagYtgNmZ5tsFtaeUa3FX+NtIh3OoUg4uE/u9h14h4zoyJ/CnPpb4b
         Ge0KlvG8Z8RcbjaOFJNqr2/5Y7wT4Nk8rIZX5mws4udoS0l7o+SD3Bzyu7/ZiTZqwVMc
         I3pIMUm0rn04myhYE7llRYxP5pYYEUv+5VQbKGg52G38cfyOhf5RQTtY6J5YCtTZutHx
         SES6scgBxYilCrorhvohhHxGh0PREqexKfQhqMHnx3YarmLxJxpHDbK8gCVgeGaCM/tM
         LZMbpoBA79dxnC3KF3HfZlqXjczekJVdhlJUhL8VnYaSMzmsKOdikjVunsnuxlMVzOrh
         v3UQ==
X-Forwarded-Encrypted: i=1; AL+hErH5lVCQWlmvDbT88/+HEbmnFIJgtwjWRfOnWYF3xezoaPJ9qmrn6ftTN5CbIEpRs0xkRSY7ucXJ0MBtOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFanT3aH0me9K4y8uMj/P0zvi+hD5qjnMX7CfI2PH7unjsqnxDb
	yMgNGyEkHuygkIzW23HgRIgVUy1e6GHeRYb5buuAqX4zYzwgcEnbgbC4
X-Gm-Gg: AZFdTZfK57DdNQmz2k2oJKBY5rBMnOmvO7VLr5AEYjDxRtwcBp4XoI8tjs8CrvGT4Ft
	Ex4nwvMXWRoFj270n4cwmc3In2rjsQDX8MwwCkwMhQLLyn2EByVuUrLI8rOVoeLsvFCMmMlg7UO
	Mt72noN+7GUsHu40UTOOZ+cr3MZEfQN2VRcHgHc0a/al5dmfHB+G2CbmBChI8ue+ZjU+Iq3JJTM
	7T6VrYLlxGfu7Er8dC7Wg3uOhA6mjy6uJMOpKI8+o8XRzj3xXPptgrHAyf9fJp/k1M8Vv07PEP2
	Dr+yxyQ1z97MK4tBi/rXlg0Hav8xLbbmxDevutJRO8v4IvrJy+ZoHCKWwZ//e4dYEWa4fTPiOZL
	MgXqvHlOffgbI1tJ940ugQga+pze+MuZiIDy+CXxVary3zBbx4e1riES50wAKek4Bd2BVDcjwj+
	zuUxGxOLgUYcrDTAjIpBiRrYdH28Ij+dYPKYTGAlHZNE3toyu0PjwBo59/jySb+d6YK6ztMCPD1
	wchRD/p2aCYf3Bc5F2xgtLtoha2alZvsGZEGe/5fbYXRvDBFJlqc+gJrYmj6d1s1/XF+vtfdaPA
	TD2S19cNMnYwZSZELPzitNSQyZ0WmIfFbc8DeklG/C7In1vYjx5e6gMO+Q==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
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
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The HEVC slice parameters carry ref_idx_l0[] and ref_idx_l1[] as u8
values, and the core only checks the number of active references, on
purpose: userspace may put an out-of-range value such as 0xff in an
entry to mark a missing reference. cedrus_h265_ref_pic_list_write() and
cedrus_h265_is_low_delay() use these values to index the 16-entry dpb[]
array of the decode parameters without a check, so such an entry makes
them read up to about 4 KiB past the array, beyond the control's
allocation.

Skip the DPB lookup for indexes past the DPB. The index itself is still
written to the reference list as before.

Fixes: 86caab29da78 ("media: cedrus: Add HEVC/H.265 decoding support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106b..0cf459277e 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -185,7 +185,9 @@ static void cedrus_h265_ref_pic_list_write(struct cedrus_dev *dev,
 		unsigned int index = list[i];
 		u8 value = list[i];
 
-		if (dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
+		/* Indexes past the DPB mark missing references. */
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			value |= VE_DEC_H265_SRAM_REF_PIC_LIST_LT_REF;
 
 		/* Each SRAM word gathers up to 4 references. */
@@ -341,16 +343,24 @@ static int cedrus_h265_is_low_delay(struct cedrus_run *run)
 	poc = run->h265.decode_params->pic_order_cnt_val;
 	dpb = run->h265.decode_params->dpb;
 
-	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l0[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l0[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	if (slice_params->slice_type != V4L2_HEVC_SLICE_TYPE_B)
 		return 0;
 
-	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l1[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l1[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	return 0;
 }

-- 
2.98.0

