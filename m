Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372691;
	b=4NLN4MqpzBgHAEzHEnZRLy/a617l3bZRDOswQzBctFTqkW3Mek+zdib0CO3cKK7kvdV4
	 +tYjVqmo1VGoPm16lK4+Esx93OV71l007h33aC0h/pjCCxcHWltxWOxJyfp+9IGrIuwTH
	 YSqTWZITKwwG19gareuz5QNPa7VN0SOSDOHb3YaAl/0FeRZfwwsXmTn2yu3bXWH8mjuOS
	 UWS3B+xM7Rwra2dqAHFQXPpC3nye8IupSAdJcG1wHyHk31H1Deu+EVQhngijYNxTz8/ZU
	 PiDwAmyGcn/tUco2H6YyGfEwc0HMez89nvcuDQOWJvqcfXNlBMk/K1idtpBkcB0DMqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M++qBRP5JQsouYt+7VmeE10tNjUFsXhjbOzbEwxxebc=;
	b=sPvhjYqpFxI5pa1BMlvSkoxTxfd0KKqCd2XUiSIDWnxrQ5vyorMown2Zw66INduaDdQb
	 3FEV+CzhpSXV6gcCcfd+APyH2trIxm3o2M0s+juHAOtbcxCz2kd3vdBuov5Pj99Zr8lqH
	 LF1rGTREEwn3QRln4D99POSQwNWePhRn+iAfkejUcR8okGS4a9EjMwpT+gaj/OXZuA9H3
	 7due5sX3CL7OLtT5hP+tZoeaoOaIqvrJXk5fUSgP16e19XeEgdntx1+O75Hdf/Sx26kRN
	 55HnjXAm+wRTe1bQBo2ysQa4MGfjnyTdkuwjNXBGvRZ+YK6ACyn0VHZrZaeXRlkwNIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwFmsfRX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9108606A31D;
	Tue, 15 Dec 2026 22:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwFmsfRX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797372690;
	b=Dqky1vc8KT++0yQvQdwGUF4jjzR2HxeZUacWgFhSdPr8R4FOKVcSZyG+uCHZqWkux7ja
	 mhlnGcoZEJ2czMVu86tf2DnOiffWXo+a5VEUB3STpCMfSdM/qXH4WDMdL3mVxvGR1uXhU
	 K3EtR6CwavmuAtCy1PBt1o6py0CC5xF+JESWY4SjDBmuQEgV8L7W1bltbxx8Ht6XdIJrS
	 Rcc5lxB/X5Qh/DjOolHFc8wnu4B3bdX8qvfgYZlOppSifWa44mSneT0CiTCFmMW+eBtf6
	 AY9XTg4O3kCBXfoMiGYfkc/Ut3p5GwNXNVyM2zndxp4HbILR3lLr/N6sEI/L8spr3LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797372690;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M++qBRP5JQsouYt+7VmeE10tNjUFsXhjbOzbEwxxebc=;
	b=Sn3Q7a86+DWm5heDUl82GKa8SrEID5jevrn1tt6tPVeMyE9jTuEeh9KXuKlHSvLxam+i
	 mybABeqoXq42x/YmFUebs+8PsIf5/rjLhquSMnOonmynPQYa4LQbJsEoPnp21814dlbhE
	 yGoQBy8PiI/57IYh0xnwYCrVG6lbPDC5NFMslmWH3yegzN1bYn4ufd5K6KFXKRKYhUsPv
	 UE+KrT6wjl8R0yyvrtNtZtI5uSLzG1lU2BYAVjtoHTkFkr4ANoc47gTLnsIgLP010OoiA
	 uYUdbJZBcNs3fTT3FmVsHVKfhd3anY4rZGIn//ixnWD4EerzCnr14ikOXKOKixEErZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E472B1F00936;
	Tue, 15 Dec 2026 22:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372690;
	bh=M++qBRP5JQsouYt+7VmeE10tNjUFsXhjbOzbEwxxebc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UwFmsfRXvbVdBNGVvyz3aRc02x5RnYbwZi+CsnDmXg0zszghfGm/4QsUpFYjb4Gs7
	 8UtjBc1672WG6OSEkkcfkJVhUA2Ut6gmEhQKHCmBnimia0JlsZH69O4HxDF/M9FJze
	 tpdNHx3gJPNg6bBvyuPeqJ4naCcYMwB+mE4psQ97NZ28brSYv90EMJjdEw7mDYAnA/
	 Jw/7fJZJF5tZgzbb7LXdJTQkQbyJEXa2kLn4M8DA39NdmjkjgEgYQ12OqlgjC4Qulr
	 5os/TnLI1pz22f6qnyAiHU5cixB6SvqNXIH3libCdIMgn37lQUTSl0C3BbrRu91OlA
	 RLhg4KhTv69Qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61B1C5438F;
	Tue, 15 Dec 2026 22:11:29 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 16:11:30 -0600
Subject: [PATCH] media: i2c: ov2659: Fix runtime PM leak when setting test
 pattern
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
Message-Id: <20261215-kbug-l3379-v1-1-70fabd3f0a53@gmail.com>
X-B4-Tracking: v=1; b=H4sIABG7IWsC/yXMQQ5AMBBA0avIrDUxlRKuIhZag0GQVkUi7q5Yv
 sX/FziyTA7K6AJLBztelwCMIzBDs/QkuA0GmcgMJSoxad+LOU3zQmRGSZVjgYnWEILNUsfnN6v
 q387rkcz+HuC+H7Lpx+VuAAAA
X-Change-ID: 20261215-kbug-l3379-6c52571910bb
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Benoit Parrot <bparrot@ti.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372689; l=2078;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=zGSOkyJUKDvDf8+DF/upE52KhW0cNGYEpIY8C75sh7Q=;
 b=60dqpOVdKy5LsldJw++7nbo5QtwP7LtUM7PNQOk4NGSiFFq0bVanLqXQgr46DPbtyetNC+DRS
 bkZtmD7Of5yBp+6KVWyNzXnjM0PhrrDT1zoR39RZ+AJSTnXJtb6lBit
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

ov2659_s_ctrl() takes a runtime PM reference with
pm_runtime_get_if_in_use(), but the V4L2_CID_TEST_PATTERN case returns
directly and skips the pm_runtime_put(). Each test pattern change while
streaming leaks a usage count, so the sensor is never runtime suspended
after streaming stops. Release the reference on all paths, and only
when it was acquired.

Found by a static analysis tool.

Fixes: 2b4a07a0dd33 ("media: i2c: ov2659: Add powerdown/reset gpio handling")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/i2c/ov2659.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/i2c/ov2659.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/i2c/ov2659.c b/drivers/media/i2c/ov2659.c
index 5bc30e7b8325..275dd5d76683 100644
--- a/drivers/media/i2c/ov2659.c
+++ b/drivers/media/i2c/ov2659.c
@@ -1231,18 +1231,22 @@ static int ov2659_s_ctrl(struct v4l2_ctrl *ctrl)
 	struct ov2659 *ov2659 =
 			container_of(ctrl->handler, struct ov2659, ctrls);
 	struct i2c_client *client = ov2659->client;
+	int pm_ret, ret = 0;
 
 	/* V4L2 controls values will be applied only when power is already up */
-	if (!pm_runtime_get_if_in_use(&client->dev))
+	pm_ret = pm_runtime_get_if_in_use(&client->dev);
+	if (!pm_ret)
 		return 0;
 
 	switch (ctrl->id) {
 	case V4L2_CID_TEST_PATTERN:
-		return ov2659_set_test_pattern(ov2659, ctrl->val);
+		ret = ov2659_set_test_pattern(ov2659, ctrl->val);
+		break;
 	}
 
-	pm_runtime_put(&client->dev);
-	return 0;
+	if (pm_ret > 0)
+		pm_runtime_put(&client->dev);
+	return ret;
 }
 
 static const struct v4l2_ctrl_ops ov2659_ctrl_ops = {

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261215-kbug-l3379-6c52571910bb

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


