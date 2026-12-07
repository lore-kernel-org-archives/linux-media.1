Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644398;
	b=JmwWQhEEXL3Q800IXa+IkXc6wKZfR0v5k+XBdkgmjmDQXZQcyQQyrHpVdMSq2nyZYWSv
	 yOyysSCOXWSwdO+SO1QGDYJtnS6wO7THHBC2AtzOlMaspWbg75K0HCTN5e+G++Gr9y/H4
	 rTy9xMNU3SBDugRYIAg1N/LmeQ+ZEmeZ0TyPRsOFANbQZE93+u5VBtqIyGbaI12BBmOB5
	 6LMW8pYV57VnJPB5XYT3g5W2EFkHmqeLu2Cy7wy/l/EEovr0VaHKNWhn7LwXFxVXt0v8Z
	 6FPAsViapLKECOjynB6e+T3XvElfeeSqLkbW1uzE1aQhevXhE6g83DHW0QFDtTsFGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
	b=pIBTyjJpwMxYW0D6x/p+hdxsYeDlFLhMhI+JpgkCZM3hcIrO0kca5jsqnlOJYOCJQ6o5
	 yLhlPGj3XRfywsZ2EIJ10jhVf26/RgJnyXdw7QY3iLiRCxWtzM/F1Giyq9lcMBFRJDuN1
	 Zrm/z0ooFfUUueNt6663ZleTl9TNp7A70+GN3SIqcnGwGxeg5M36+UzYpBCWE5zfArSEy
	 rfwQr7I7adCboby1HNP+ms3BLUzpeFK4Nfuf0k6UZGTonIdQTEz3V8LKZjYaUbWtO3Trs
	 GZ0LabxRLmDs+LU0rkCSt6BH0DtYi2ov01ku1KxYy9VRBRtJqjNAwP3n8LDP3sOHZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taRBbuQV;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537BF606A322
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taRBbuQV
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso1547148a12.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 03:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644397; x=1797249197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
        b=taRBbuQVF2LiLpaltjP5eeaOtyHQ2Fc7V/28lyBYsuE/HWfUU+YiZOg4MXvuXDQ0EU
         mSO4ZBAXLY885TwnHwhGDBA5e+EH1+90YFqVCM6dS0Vtav94mbfZvZyXUmYmSREUivfA
         SfL+lTjVcQ0qhIC3q5I05BT3C/8sI0FrtoWF9NFi4go8a0vqDC0n+kdQlUveGviUV6XR
         9u91gaD5f40pdKVktM75LaneSSiAY5Dyv8JmNnGQTtt9YxE1Kk++YRdpLeDkUweCYb5q
         vedDUTjSceYuRxhh1ijtY4QGtnkzyzt1GrTKUsFyKURH2lFXz1RNdqGDmsWh/Cg0UUbw
         zdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644397; x=1797249197;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
        b=DLvHvFcLXbPgNcNAnbnE+jDP2KMgHnR9T5bapHYXoZLcQnwKjLwJ8URh3OivTZKY7h
         rICt4YjmwFNfD49Q23mdHVFS1hYq1Fl6Vfi+5FKlTUNisPq28MiYRKJLLhee3g5GcB7g
         WUvi3qt5RhG3GobdDRHx0QD74z9Sr0dnM+zjO0MlaubdgBM0bAygespuciGXqSqWmIVL
         YYVUzkiUBUdAm3TyJ706U/H8+iftc5E4mK+a5FssOpyrLI7mpJDr25le8yHmMOvqUQB7
         YPeJ44hAxUl0tDLK5ThqqRJj7wR4zcEM5xnlogjAaHZ+CGe5uKiyON8+xCiBFNnhquDH
         C9aQ==
X-Forwarded-Encrypted: i=1; AL+hErFyjcOq892gVQma5j/sKhN8Le3shFFeuZFAtfpKx07tfOnk7pCm4OhC5+CltdPxqtQDladn9lwaDLzv2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NTkkzRVcwZ/mRRjLSlMqfQLGbpQ5H9GwvILydcNRP6BgEJPt1
	t31zWhNakQ8P7fNjjmq0Ky/5Pyon9qDzBqThfcEyHAXwBpmoS+okVFNk
X-Gm-Gg: AZFdTZddzXw8ztk0i+Zpa+OrRiFLFkFztvFcWAmSOPtcuPbA9psa1Jyd2yWSyg5EJha
	GtnsZsQmn5nCqXjaBLj2SIIL5m/Km9LCmD00GxRpE+Cj3nEzlpX35yJS2DFnRMhn0uux91Lrrpo
	JssF60QSlpgfFQYxV0DIRDK4QZMm2BoOvTLnLzrKlt+8i/pxXA0JHeCqLOpAUMTaR7/9DEqu7u0
	5x4N8CITWGDX8t018xsnZaG4JxbOodZdXHHdIzmxD01CXANXSz6WkT1rVytNs9lMsC3fs92KpUP
	PZm7rCrqIv9qbAXTdKoXhgv0eN+xi3qhKkVtmv8w75uEv2jN5eWtnqUTTF4ASAaV88xjhAK76mT
	PFXnVNLive2yaIrUZvfuhdcjfNCU+hvzsJgZGuBPjKJ4TzWMABHw/oM0ayZWfJEr/NPxansUiBd
	v4NOfMYHy7DpXONNmcqyCFagyRLPgbhtl/xaT2iDjckPUrFd3smYzXWwdo98p3L9e5SHaICrj49
	1JwW+1EUs3EliP/Zs1qUngxWozrMDRlLLWj4mwSk4v0n/NvxawbK8GkbyeVc7suEbtBh7Aumv4f
	IrOZdI09SkznGN8suSD9Zv/ONxqqsAjszlSS94bT9ws1fBVKH5Aj
X-Received: by 2002:a05:6a21:38f:b0:3e2:8b7b:ba77 with SMTP id adf61e73a8af0-41561939f88mr10330263637.21.1796644397427;
        Mon, 07 Dec 2026 03:53:17 -0800 (PST)
Received: from mediatek_vcodec_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237f8df2sm4764451a12.28.2026.12.07.03.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:53:17 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] media: mediatek: vcodec: guard list_first_entry on empty fb node pool
Date: Mon, 07 Dec 2026 19:53:10 +0800
Message-ID: <179664439031.26828.7276152799574239356@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Fix a possible NULL pointer dereference when the available frame buffer
node pool is exhausted.

vp8_dec_finish() and add_fb_to_free_list() call list_first_entry() on
inst->available_fb_node_list, which returns a wild pointer instead of
NULL when the list is empty. Switch them to list_first_entry_or_null()
and bail out when the pool is empty, matching get_disp_fb() and
get_free_fb() in the same file.

Found by static analysis. No reproducer on real hardware.

Fixes: d1fad85f5af3 ("[media] vcodec: mediatek: Add Mediatek VP8 Video Decoder Driver")
Link: https://lore.kernel.org/r/20261023075633.3662574-1-lixicaicai@gmail.com
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v2: add Link: tag referencing the v1 submission, as requested by the
    media CI. No code change.

v3: use the "media: mediatek: vcodec:" subject prefix and shorten the
    commit message, as requested by the maintainer.

 .../mediatek/vcodec/decoder/vdec/vdec_vp8_if.c     | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
index fd15d462b168..ba34c71f7423 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
@@ -308,15 +308,23 @@ static void vp8_dec_finish(struct vdec_vp8_inst *inst)
 	}
 
 	/* available_fb_node_list -> fb_use_list */
-	node = list_first_entry(&inst->available_fb_node_list,
-				struct vdec_fb_node, list);
+	node = list_first_entry_or_null(&inst->available_fb_node_list,
+					struct vdec_fb_node, list);
+	if (!node) {
+		mtk_vdec_err(inst->ctx, "no available fb node");
+		return;
+	}
 	node->fb = inst->cur_fb;
 	list_move_tail(&node->list, &inst->fb_use_list);
 
 	/* available_fb_node_list -> fb_disp_list */
 	if (inst->vsi->dec.show_frame) {
-		node = list_first_entry(&inst->available_fb_node_list,
-					struct vdec_fb_node, list);
+		node = list_first_entry_or_null(&inst->available_fb_node_list,
+						struct vdec_fb_node, list);
+		if (!node) {
+			mtk_vdec_err(inst->ctx, "no available fb node");
+			return;
+		}
 		node->fb = inst->cur_fb;
 		list_move_tail(&node->list, &inst->fb_disp_list);
 	}
@@ -352,8 +360,10 @@ static void add_fb_to_free_list(struct vdec_vp8_inst *inst, void *fb)
 	struct vdec_fb_node *node;
 
 	if (fb) {
-		node = list_first_entry(&inst->available_fb_node_list,
-					struct vdec_fb_node, list);
+		node = list_first_entry_or_null(&inst->available_fb_node_list,
+						struct vdec_fb_node, list);
+		if (!node)
+			return;
 		node->fb = fb;
 		list_move_tail(&node->list, &inst->fb_free_list);
 	}
