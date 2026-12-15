Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300785;
	b=OKQiKcX7aS2qLL7kLY7Hu7u4Xbh+G7tbzucb77Zrk6a6R0ju4bWfx8gvw7vraUThyOGa
	 hBbYZiC+jBG46lxwvHH34WFX/jv7+x5YIubOvAKXPuFWKoS3Qe9rHqMlro0zEYXmhOUr3
	 7Ew8sALAsC3bT6kKPRqnBH4/IVNwyhc1bj6tr4qRzxsvW06xyiddw6B0yO3DuD9F2q82z
	 mEG0Z0ToUXlfb1w8pYxpGnyzGmyEl45VWH1HGb9gg3IN4vU9Gb0D4gUxHbXXFj8ny3Jq9
	 MK/qy5t1mR34HOcZXKt0MQhjxcqBjhT5xPvP87rICzfHsP5YuanB3cVRc3ka8mU7d+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5JajxhFR2T/WAyFqIinNLQZ7quy2v652D08zqsD+8fo=;
	b=UeiqSIHyLa9HFU13twDUaXvxQGY4zl6x+p3IAjThNcjaQftxtOTj/2ph9DKdjknYpnPD
	 LSJ80WZ+j9MN87UfMOeQPQn1+d+5ZXKbv18IjU2bfv69piA3T0TzF503sfAPiW+3rwY9I
	 3PB13IKFLCcLTJoLKtQiQ2tYxqv7B+wB4bidF+fpyUyzo32DHyygGmasaBwBRggjU3ozi
	 8W+bUnRF7XT/Is9R0NQ0mbWCZ5yPPEUGPrzTxb/3YPpbIx9epsHks+Ugxs9CymQW+1HmS
	 yCyTetHHQVhTMjva2J0K6a38jXfBXEj9vmtHb4Gbil1USwhM+T+Uv5xO1gzT0pjwBaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb5srLGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2C1606A31D;
	Tue, 15 Dec 2026 02:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb5srLGv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300785;
	b=mvNTMvivlwjS87BewfccSdvbW5PT7aDRob2L4PHpgYVwHqT7x5WV2oPhFE/R6m4fiHeK
	 U+XJmJdWzZSxUort5X+QARsGJBuN+wjw8N+SJZabmKdPWEcHU8vjNUZjEeeZ/xFZzO4Yy
	 D4bZuGO8bNTUS5qHH5f26ETUCEeSR/cYO/sIYm4z9wv2CMc5ryqgQ/snNcw2Z72NMZyxC
	 XrbwTv8kpMyoaYF8L5S5UI0y5Iuj5QZGDMgVchrvbJjXTfQ1u94Vzbqrhw39zBimSgHd0
	 R74SfhDcuwCE7VD+FGdVl8MErUJ+nxI3EX6LWexQPJyahr2X74i3Mcf9KIZdE+xuDZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5JajxhFR2T/WAyFqIinNLQZ7quy2v652D08zqsD+8fo=;
	b=jxIHj29JQqzlNlyaBT0euDTiGOQS5VJtkC449KPzz+OAhPxqpssGBz1ChUErs/g/1rkI
	 4RIeM1pw/HA6+b86CvKLXrxSKyjAEFF1XdiYMS4lHoZNGUnwKnIGJJ33ie6EkMqBe10QI
	 V9opqELj37VpQg59DFW4b9wZI+ArQhAfVpMXs4L6WD+KMDPBbkr+w7ZsSyc/gO6ftyhgW
	 YUiTzRphEJVgU5sA6oPHebnODZPB/vQuiKs4eeC9Z1gizYX16t8Uw44eIDfMwKZJgFgqx
	 orubXGfSU9mavD6YEGJfKcNZqJuO7RMoAHFUE6WtpN3R6lH2nBeNjEmOtJS+wQiTSaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAE9B1F00936;
	Tue, 15 Dec 2026 02:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300785;
	bh=5JajxhFR2T/WAyFqIinNLQZ7quy2v652D08zqsD+8fo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Kb5srLGvDYZjICMOjmsVi7+77e+DFooz8N4VHTZEdIXOLCJwkxiIwRrhMkkWLmBSf
	 iGGZWA72gWnLNSFO1Wani4uOzoTQUbDFPg3RdeZDC4UAoJJTG35O/SW0NkUSjcngeZ
	 WLwDq0QEo/eZ5wzWcZJgxXa4D9by/ZR3/a55Bf4vGLJgoTWh3y/ojQrcDZpyb0Rnvr
	 nnUKN0hMVnWlm0/czbQZ/GxZK5TNvR1P6OWV0jEzGjIY4BvUm9aN8J0cFrThlO7Bfv
	 0dQ1bhqwKcOingV4Op2FoA0mrYlS9VavSDnO1Zf+CuQfPh6dHX5Ts7Ov/S0TgHjziI
	 zkSQQotUPjaPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24D7053EF6;
	Tue, 15 Dec 2026 02:13:04 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:13:04 -0600
Subject: [PATCH] media: amphion: Limit the bytesperline requested by user
 space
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
Message-Id: <20261214-kbug-l2267-v1-1-88d59aabb8f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAC+iIGsC/yXMQQ5AMBBA0avIrDXRQYmriAU1GARpVSTi7orlW
 /x/gSXDZKEILjB0sOV18ZBhAHqol54Et96AESqJMhFT43oxI6pMxHUb6TxL81gr8MFmqOPzm5X
 Vb+uakfT+HuC+HwPh3ERuAAAA
X-Change-ID: 20261214-kbug-l2267-3ad0c87583c6
To: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Shijie Qin <shijie.qin@nxp.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300784; l=2556;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=KmrX8WSQ3oV1gUyWiENbFTLvIM1/deZMfxdj6GitWTA=;
 b=sOObariiC7wa+MqMJWeI7aRfOYCVtFhg5kdXBEorgbNpvk1srTMhjtWRlrDYrU99XsuBKjUdW
 uro/Vvu5yRBA4GMca3s/SUTe05x5nHYfSh0LVzQSeQ5fzpwBsmu0Owa
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

vpu_calc_fmt_bytesperline() takes bytesperline from user space without
an upper limit, and the plane size helpers multiply it by the height in
u32. A large value makes the product wrap, so sizeimage and the vb2
buffers end up much smaller than the stride implies, while the encoder
still passes that stride to the firmware as src_stride.

Limit bytesperline to 64K, which is well above what the largest
supported width needs and keeps the plane sizes within u32.

Found by a static analysis tool.

Fixes: 3cd084519c6f ("media: amphion: add vpu v4l2 m2m support")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/amphion/vpu_v4l2.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/amphion/vpu_v4l2.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_v4l2.c b/drivers/media/platform/amphion/vpu_v4l2.c
index 7cccc994fc50..2fb462a0b685 100644
--- a/drivers/media/platform/amphion/vpu_v4l2.c
+++ b/drivers/media/platform/amphion/vpu_v4l2.c
@@ -24,6 +24,9 @@
 #include "vpu_msgs.h"
 #include "vpu_helpers.h"
 
+/* Keeps the plane size calculation within u32 for all supported heights */
+#define VPU_MAX_BYTESPERLINE	SZ_64K
+
 static char *vpu_type_name(u32 type)
 {
 	return V4L2_TYPE_IS_OUTPUT(type) ? "output" : "capture";
@@ -172,7 +175,8 @@ static int vpu_calc_fmt_bytesperline(struct v4l2_format *f, struct vpu_format *f
 	}
 	if (pixmp->num_planes == fmt->comp_planes) {
 		for (i = 0; i < fmt->comp_planes; i++)
-			fmt->bytesperline[i] = pixmp->plane_fmt[i].bytesperline;
+			fmt->bytesperline[i] = min(pixmp->plane_fmt[i].bytesperline,
+						   VPU_MAX_BYTESPERLINE);
 		return 0;
 	}
 	if (pixmp->num_planes > 1)
@@ -182,7 +186,8 @@ static int vpu_calc_fmt_bytesperline(struct v4l2_format *f, struct vpu_format *f
 	 * so the bytesperline of luma and chroma should be same
 	 */
 	for (i = 0; i < fmt->comp_planes; i++)
-		fmt->bytesperline[i] = pixmp->plane_fmt[0].bytesperline;
+		fmt->bytesperline[i] = min(pixmp->plane_fmt[0].bytesperline,
+					   VPU_MAX_BYTESPERLINE);
 
 	return 0;
 }

---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261214-kbug-l2267-3ad0c87583c6

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


