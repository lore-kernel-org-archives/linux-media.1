Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659167;
	b=jnMesczw/rYj9unIesA6Hp78uNiPoLLD8hs7GtLuFNDzNKDPANTJvdOAUrcuVPmrnRTu
	 yRbKV3AOzo7typZ3GGmouuAmngKf/fpRrTmZgXwjuGUAdzZJ83jsvsZR65fBiWA/gn6I1
	 JqP/TrxKFBBPR32VOB8wRXfzAtSFr0x42X7gz0ePs+E6zqSSM2grOrJZhfb/aM2mFcO71
	 18UHRWnXXQkda6gS6DLR7TaaddMukHzy6nOFTfKP9aff32GJMGKI1fj2np8+wH6Nc/VyM
	 SussnntDTRK73apLbKlTC5wgXhA93MAP06plDurC08wdqLk4Txzd6iMW5j8W4bVynTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
	b=MbJur4hrXNURMJGR2E5JXMmT9sHblEuZlmnC8rfjgzz8ShyDqxAK3FMbBRGicXoLoh8l
	 SWoyBemikXQH+9NlJX8M4c31QwMAw4d3s9xZoDPsL94ckYrAJpOCvZUutqW2kx/xQGMj6
	 z/Bl+PuWnHkBvXfUeHe28P4J7XDXbBb0ndtebMyF3kCqOBcwvxaI9nG2eqcrVckolqPzP
	 lRpZs9G5BVpvI0P7ZDgIsSqUFv1iDVcGBjdd51TW1LZmDY7BjybHPNDd/pnIGBU2SFkff
	 oRtwQJnGsxxy5hqauVVRsjBIwE+BrEc2J/nS/3UWDCmSeEpI3f13Cn5SXxbkMc4O6Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tjbIh6l/";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265B7606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 19:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265B7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbIh6l/
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71330bc20so64084495ad.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659165; x=1799263965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
        b=tjbIh6l/iTKR9MNlPEELaaYj14tgkiMMUEU3KP62+My4nBVfmJh6gGa8HnnlI8B1y9
         BWSdXPKR2U3CTLXTyRx/5IaIRZyfAq4l4MMrf3R7B3Vq11dDejPQtRyD1TKzHjwp4Ic2
         0MJCQxPYiGrdMySY3knVY8Z2IRia6d5YYR8lT7yu2i+bugg583kzAhC+TfVj8V47dJzK
         B6DFdPTHNMRb2m9pfRUEC+EGVejTAyZZLN/6NiN/YSLstbHBkpYJcMl3vWr8myS4xIsL
         IBgSV9F+c6HNxcPmaiVNERMTJCK4CoziN8NN9OCbhj7JJJTmKCYjQAh+2P1fpAEC6mzA
         8UsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659165; x=1799263965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
        b=pY+vLW2wAFE8JlhZ/3IlktmpTiDu90e1zfFWOm61ctWyO5WwCmFzPZLFMgJ7rvJlGH
         Y3kV9kBmB6jDJ0WGqkqxKuV3V8gkFOK1ACCWUwMTuw8IXi4kqOAJWUN9YnTML96EMw1g
         F7CSDjufLw9l68HStfmQK8MvkhfRck7Y9cKZ1tXsLwPM4SQRXQec0HxHlVUOzHOW+nAb
         2wHZK55EG2Wvh6xokAOujv6ovjM5pyZF1OxlUoiS+rh08h2wZGIxuqGN2xLxFhzPoQdm
         4B2HMgLToSHT40QER8b0bYVvJwoIGO6vy92PjRbN4Z8CvWQndK+dbUl56T8MR6xj3dNR
         4KvA==
X-Gm-Message-State: AB4q+uEZ6iEiRjHATBvbN5yn4knvl0bND5HrMQfWrx2p1h9D6y/iZlrC
	u2v3JotN6Rc1GIzizIit9Kv2FBeLsvPtQcfiRVgqh2CKTs5ysCbuLLc1MIBNVnLH
X-Gm-Gg: AZFdTZcCWYOcYY6FYHl7J3Xt0fc2w+n9OkFDGWiqvcHzsyNT4LqtNHEAARBTYHfD1ns
	cvWaKjEamGAbV/DHzXrh/nD3swBlkJ1Nh0VyOHpEtfJC0SmCXprnmbGUmMXETsJw6FL+f5ORV9n
	pq6fFldEoMCbNw3+dQLHKAM+UiJ0YSng7z/A87aLOkXTxAeeVOL8+lJ50Jopt3OI0xzhFwJ115k
	tyeR9noIX3Z4nzWEW+nRe/ISnwf84Xj6g0/7Hbm0yL8h+pqccFDVEdteb8e+dANvi6Tgj3cf8Bo
	/hdenHsGABoi+GL2ThFwh6thsSfJ242noreKYqchZWKndHUAFSkv/wT8ltZxERCtoHAQZeupuek
	JNbHQH3eJfx9l40fd/t8k4zWPFNR90+yclc7Eu4htPCjyVNDeOAk861ghOvrY4Pi+NBdcJ4MGFR
	m4xmgzdnrv860IYTc8DipjxvLyJ0Lq36d5DP/pfsSip87GV983cPBcxMo8gtBzbDrobtPOihEC6
	c6IDXcurzzCO/uy2Z1huKUtPeJkyW/PimRezQic10WFIYDCAfVmos8ELElwJaWfGPsw3KpRhCek
	BADH3tOiSnhWX5epMr56QFdSkOhzoVuMmbDEkuf2vvkGO/Kk7ew6VRbFKFY=
X-Received: by 2002:a17:902:cf42:b0:2f7:2723:667d with SMTP id d9443c01a7336-2f77237525cmr205698495ad.38.1798659165458;
        Wed, 30 Dec 2026 11:32:45 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:45 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/4] media: cx25840: Preserve CX23888 saturation at initialization
Date: Wed, 30 Dec 2026 13:32:18 -0600
Message-ID: <20261230193221.23758-2-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

On the CX23888, changing saturation from 64 to 63 and back reduces
color gain. Initialization overwrites both gain registers with 0x82,
but the control writes 0x80 for the same setting of 64.

Use the current control value during initialization so that
non-default settings also survive a reset. Hold the control lock
across the write to avoid racing a saturation change. A fixed
0x80 would still overwrite a non-default value. Replaying the
whole control handler would also program unrelated video and
audio controls.

ChatGPT and Codex helped trace the gain writes and draft the code,
tests and changelog.

Fixes: ee61cd9f1238 ("[media] cx25840: more cx23888 register address changes")
Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
 drivers/media/i2c/cx25840/cx25840-core.c | 18 +++++++++++++-----
 drivers/media/i2c/cx25840/cx25840-core.h |  2 ++
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index ec942082b621..cd9245c2d2d8 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -881,10 +881,17 @@ static void cx23885_initialize(struct i2c_client *client)
 	cx25840_write4(client, 0x414, 0x00107d12);
 
 	/* Chroma */
-	if (is_cx23888(state))
-		cx25840_write4(client, 0x418, 0x1d008282);
-	else
+	if (is_cx23888(state)) {
+		u32 sat;
+
+		/* Serialize the chroma write with saturation updates. */
+		v4l2_ctrl_lock(state->saturation);
+		sat = state->saturation->cur.val << 1;
+		cx25840_write4(client, 0x418, 0x1d000000 | (sat << 8) | sat);
+		v4l2_ctrl_unlock(state->saturation);
+	} else {
 		cx25840_write4(client, 0x420, 0x3d008282);
+	}
 
 	/*
 	 * Aux PLL
@@ -3986,8 +3993,9 @@ static int cx25840_probe(struct i2c_client *client)
 			  V4L2_CID_BRIGHTNESS, 0, 255, 1, 128);
 	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
 			  V4L2_CID_CONTRAST, 0, 127, 1, 64);
-	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
-			  V4L2_CID_SATURATION, 0, 127, 1, 64);
+	state->saturation = v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
+					      V4L2_CID_SATURATION,
+					      0, 127, 1, 64);
 	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
 			  V4L2_CID_HUE, -128, 127, 1, 0);
 	if (!is_cx2583x(state)) {
diff --git a/drivers/media/i2c/cx25840/cx25840-core.h b/drivers/media/i2c/cx25840/cx25840-core.h
index 92c2da5b32f7..a0c496ee3541 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.h
+++ b/drivers/media/i2c/cx25840/cx25840-core.h
@@ -39,6 +39,7 @@ enum cx25840_media_pads {
  * @c:			i2c_client struct representing this device
  * @sd:		our V4L2 sub-device
  * @hdl:		our V4L2 control handler
+ * @saturation:		video saturation control
  * @volume:		audio volume V4L2 control (non-cx2583x devices only)
  * @mute:		audio mute V4L2 control (non-cx2583x devices only)
  * @pvr150_workaround:	whether we enable workaround for Hauppauge PVR150
@@ -78,6 +79,7 @@ struct cx25840_state {
 	struct i2c_client *c;
 	struct v4l2_subdev sd;
 	struct v4l2_ctrl_handler hdl;
+	struct v4l2_ctrl *saturation;
 	struct {
 		/* volume cluster */
 		struct v4l2_ctrl *volume;
