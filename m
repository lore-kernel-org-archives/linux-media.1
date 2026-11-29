Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974162;
	b=QoAtOOAPewWr3FEYvXIYGj3sSlz94FIksDzFtKg5EeICFceGMsiZoCP/T872cgz2Df//
	 1kpW6C3TlFpxOVR7rvo8Lc0qa4wzdD2HXd3Z0Iq9vFnGt2t4VgRqunf0g+IeLI5PwJOba
	 hLfZ3z9ye3ZsJSQgpLIJFvbSsTwdONKBjWU89Xm0pYXch2XkvQ/AluvQN2C8DFKdHO+3w
	 4FQ6x0dA/Fz/PFQKFXQoRrezfnkpAvrwQ6oXI1dSJITjNyrAoHahn+tdez+R5AdsySh/6
	 IOgeVfv/8XrjsIMXua6kJRsJNfAe9wgxNpafZHt2LRoAxK+OZaXLT1a0uE19EK87Gxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974162;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MYJNEwxy8+gxjQP9cGEoozSoOd9e2JGxiISGMgKNQto=;
	b=dONAJQz2qy+AD2+M/YPRNks0X6NO67fzBgg5V1DFtO7SfymYSkPbEDJxrisgyhWH9Yy0
	 GdN1ZC6bVy6+ZIQpkf5kCr/yexrM4eD5dLWyrrTc8O+PI61JRaEPlN1SNY7fOBZqScLVO
	 dmd9wPHd9Y6Z8mg5CVXQ7FPyuL0Ijxcc1+KOdNFqMZ6BovWuk0raqDw+zyXHBneP39O3/
	 b2OtCgA1qw2MbASg0DnnuG58nnqRJhQcBfwMehoVDSs4S0o7+sUmaOtD5DxajzC1Iv9ND
	 uFWDgFA9E68YNjKjoEbFtBu4KSVYMAR9MJDyik+XAmrXz9HF0hmPjT1EkRKcHibTzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oGQ6tNdR;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E09D606A325
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 17:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E09D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oGQ6tNdR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795974156; bh=MYJNEwxy8+gxjQP9cGEoozSoOd9e2JGxiISGMgKNQto=;
	h=From:To:Cc:Subject:Date;
	b=oGQ6tNdRgauOOgtu/Fc6fbw20QaZOXEsunwMincLSw+i3jL4D+N/Qanavd3i63NbL
	 Y2LahOeTz9KiGHn9cRdW9gm/6cEPH0KSwtiZ5wFTs41r12O1esJefsdbb/B6TW5pwi
	 5diH6PgjLNxXjG7wSNPCeiRBbKtBKREP1DmXTqm8=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id AA0A8E93; Mon, 30 Nov 2026 01:42:32 +0800
X-QQ-mid: xmsmtpt1795974152tpk7do9ki
Message-ID: <tencent_DD0D5C43E6880672BA8E753F24E7EB37CD06@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJZKoFYD/RhIwQCeSypCk4DtDT6JDo5ChCq8MzGGEgeN5Zh84A+A
	 k3qVtedNyL+u/dK/NesxcG8jIZ9lIVIjoOKtX3rvoGRQwl/6EOytH3OnbgyM0OC06fVpU70GbVP6
	 6EfA8szevzKWnXwAMX0FFJ5yFQdzKdsfX3f09MP1gAGcCrcfPKgps/qkFDJS8fq5/4BNqtf6sX0A
	 eKWc9ZQbkdAC4T/F85amNOqzhwMC+3KIGAz793Z7JRJ63JPq18heD3nAI6BMPlMF6A9XBEUWZj2R
	 TdcO/oAO+2Rl6BtKxXkbi7RhYcpyEK/kHZO/cU/Yp7p65kFgiEqTiOFvF7crACB2Ceh4tXEs8zEp
	 aqGBA1kiQF/T5cOwuchF2Mxwfa8Va22UsYh0VscFDcbuNzkQCFOrEABhE3Yq4hAkH80PCnrH+gib
	 TXLZaV+IfaOtvQOAoSfYa5j1yK/nOZRkeMentjoR7z/rO936Ctvo9Jk29Ur4XDtIKf0M72Eyra3p
	 Aqd9q42ANROFYh16ibNbS+o+HExVcECeA14Qku7Ugn0vXB5AZH0xXzu/ZPekEhhaXirSodaIvDU+
	 6nfdH0w74W+S2WO24nMv6sFw5W8zGw8mF7Bp47WiYPZMV8Tat7bEkzvOFcEaLjpBPc/31SOIGbfG
	 WJP0t4cvRIyjHXOmmieGtFLRMbfz2gVoxhQfU3aiTJ5B2foj12IYYmK2GqCZyUBDmziz0wRRESSB
	 fpsOOaeIE4ovg0y29CPpBwK7xRWfpPqCcz5kjvYwnTrecMZlaeIj7pAmy3lQXYT4lUQ26cwoD89l
	 dzvNnFiOfD22PsvkRqBig04oLhGK5yiRBbL3Jmk4WflV0hnUhIhYIh8T9Zw3/uB8cIjQPZXE3xdz
	 MY5KpWQ4T+gWyRgZ6RPtQsfU6LV9F19se1B8gZk21nw9HNFOLYOQapGrDGXj4IRed3GatvYATZmZ
	 3D/M0NEKiW+2QiOHKYWD4JDlcdKk3k+jArJrnZUcbp04IlKmZbNHq9NiGt+yxgI84W58IkAV2/vV
	 t8Ca3cKz48dQ0ncVJ069KKfGl3whkafw8nsk9oQn8fB/Bz/5DbLpMs7SgRRpGr+/10SFc8mEnFJf
	 mC6HjB
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-USESPAMBG: true
From: Lin Huiyi <xinghui79@qq.com>
To: hugues.fruchet@foss.st.com,
	alain.volmat@foss.st.com
Cc: mchehab@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: stm32: dcmipp: pixelproc: Fix width limit for downsize block
Date: Mon, 30 Nov 2026 01:42:27 +0800
X-OQ-MSGID: <20261129174227.829052-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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

The pixelproc subdev advertises a maximum width of
DCMIPP_FRAME_MAX_WIDTH (4096), but the downsize block target size
register DCMIPP_PxDSSZR stores the width in a 12-bit field
(GENMASK(11,0)) which can hold at most 4095. Composing a full
4096-pixel wide stream therefore writes 4096 into the register,
setting bit 12 outside of the HSIZE field and leaving the field
itself at 0.

Clamp the pixelproc width to the largest value the field can
represent (4095).

Fixes: 239cf9e5fda1 ("media: stm32: dcmipp: pixelproc: addition of dcmipp-pixelproc subdev")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
index 7d8e5f0863..779c898793 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
@@ -455,8 +455,14 @@ dcmipp_pixelproc_adjust_fmt(struct dcmipp_pixelproc_device *pixelproc,
 	if (!vpix)
 		fmt->code = PIXELPROC_MEDIA_BUS_FMT_DEFAULT;
 
+	/*
+	 * The downsize target size register DCMIPP_PxDSSZR stores the
+	 * output width in a 12-bit field which can not hold
+	 * DCMIPP_FRAME_MAX_WIDTH, clamp the width to the largest value
+	 * the field can represent.
+	 */
 	fmt->width = clamp_t(u32, fmt->width, DCMIPP_FRAME_MIN_WIDTH,
-			     DCMIPP_FRAME_MAX_WIDTH);
+			     DCMIPP_PxDSSZR_HSIZE_MASK);
 	fmt->height = clamp_t(u32, fmt->height, DCMIPP_FRAME_MIN_HEIGHT,
 			      DCMIPP_FRAME_MAX_HEIGHT);
 
-- 
2.56.1

