Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364440;
	b=XVHJJvFZL6EDJim2a8gYMyW1bU/wLeToPpkRTKwf4/Hs6RbNkv1qwzS6aAdo22LFo4rU
	 9JVIVEF1jnVCOvvMmqMBzB6PjzCUGnzTpFPCpT6A2WBNJA7tJd1n0204nnXks8DBP8+OD
	 mBUAqzfvsHABGddLboHOLLS3sFJbsUBAf0p+TWfRNM1njs9F359ZurPeQzU9YjqUIU5Um
	 sqAGRTdkPzhKG0ShCRdytm3U0bSm96qzThRXZGDvMsl9UVb1TCgetNVKuz7vMpTzZXmp8
	 KMlifsEKcs//z+D56367r6xttBn9RT++hxzOnFhBGirgV8xtElbpS5lJt1Rw3wf6cXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364440;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mFYI6LQAj/hG74nL5pusXw8UmHp71Fv8Oyn/IfpLpm8=;
	b=l33CVi9pBt8eOE19zag+tbVdYXgRTlf8sHi9QlCae7aiBlfK0ezMdrQeRsV8kxq2yx4L
	 ZiOrHFS2NYzcNI7x3vCOG4KELUIBgLTHEmVMy+nU7z2h3ggHyr1fxlXj8v2jrJUHjvlx3
	 Ktr2zzK9v5u3wmS2O60BEZ57ucjn5uTKyejVfQGuj7n5jB5O7omvEbzSOQPbL7sNrYqhZ
	 9jRcX8THYcW5B3yTnB3obEwHAsDwJ2xzsOWkRkvMAxcDtqVm+tgmeNsZidC3P6I2ZFSVk
	 b/fqYTSqZE1W4MnMMTPh17XK8NR1G3PcEy7TyzCnIiCtLMcxkaj1a5shY9jS1fILYqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XArCtJI+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16162606A31D;
	Tue, 15 Dec 2026 19:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XArCtJI+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797364439;
	b=lH1vFrSLTuLmF7A7AizmrH0DMAx/0zGZeOX5coMVd40aWWNQnnpMOcigYsHpVuoF2UM4
	 uOn/aVEE+s8T6Vit7j4lWJF9BfnNpIlLpen3y4+NDODaNeZ1qCgGos7nyV+gsVGFDPu9I
	 GSh/qiwpl1IDGCc2aLyuDR19BO25pb1bD4/27/VSy8EKOjC4JUlZrSlou2q8piN2wU/cX
	 qW7baZdzAECl/BtNu3GA16jAQ+IaGRj2tB8sS5+Owsf6KQDSdFWxMkCrCP90dwnM4PGUG
	 cSXuNJjCTs229heHpl4N3PnK7G0AdjtpeUXHrId9gPKMPlghXhK2vF9TcPaYO081Nug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364439;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mFYI6LQAj/hG74nL5pusXw8UmHp71Fv8Oyn/IfpLpm8=;
	b=Xe2WlrrX3ci36OjWsunSAXpeq0+qwV+iGYdZsVcVlpt2qNOTN4jcqoPwmE/wbp9h+P5w
	 VjADD6QTHvfyfJ9Q1mFDSnbf6ROOi24HltDMA3+bgd57X9r963JIM7dCWGaaS+GIf4Ps8
	 LO4rhlODhJob/qw8QeYxp9V3bGn7kk2mLxAp+ODbX+y7SrtPwdzeSjZ6Y32psqXnVsNH4
	 8nOAf7hMqCTgeUfKqTO1u1sGR7Qp2fmPgbR4SqRQW8DLtkkBtagDkSL6IAoGAevWVXzJm
	 vpACpKn2iL9KOPYaiEGIjGSyZpsVyWAfAmW1nhV8ffAdDVVrPFK4RhajWQK4qFDkqKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 597AC1F00936;
	Tue, 15 Dec 2026 19:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364439;
	bh=mFYI6LQAj/hG74nL5pusXw8UmHp71Fv8Oyn/IfpLpm8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XArCtJI+xWu0eGI+/WtXbHEttuATfsINMGgRDCrLAOLsFex0uDvT+kchNVDNwo92u
	 t/S5ZysRBAvfCTFQMmLm9iUayMRShbThvZo/hf94DcymebiLiojhi4XG3XYgtAhXN6
	 9TIzwtGgJVdAITXGEEwXP81puys6xscVnoRuLjDJiRRR3nuVoza7zEaxV0vxERbnge
	 2/lNoLpr13Oh0zwhw6uwJrJ/hU9Cb7gXboTwSmwZGbN8HhlXBtRaKAkk3AZluVUMDt
	 tRLOBMrL6D+ul1oCyCK5KyAyy4wexpc+rTremlJSBZLt9gNvEHlYIqx9vcOyMCMW89
	 4tNHfes+VTfBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD10B5430E;
	Tue, 15 Dec 2026 19:53:58 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 19:53:57 +0000
Subject: [PATCH] media: i2c: ov7251: Power off the sensor if subdev
 registration fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-ov7251-v1-1-f050dad09f20@gmail.com>
X-B4-Tracking: v=1; b=H4sIANWaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fwycyNTQ91U45SkFGOT1MREszQloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0ANfJ4KGoAAAA=
X-Change-ID: 20261215-ov7251-e3dbd34eaa6f
To: sakari.ailus@linux.intel.com, mchehab@kernel.org
Cc: djrscally@gmail.com, antoine.pichot@gmail.com, 
 linux-kernel@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797364437; l=2223;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=EQL0tWknfag+PvOS80N2Pa30ZCG0zRAPC28VT2weGHY=;
 b=UCPEyM1aTjcUsU3cHqvgj29m7/0x3QY1hFkMB57kaSq4aZhsk58bA/iJbVte0JvWh/lvcprMc
 rKta9iTQ5dnD7qFrFawPyQoSO9HIeLsPo1HtfXnk4kUoj2FwNkWCra/
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

ov7251_probe() drops its runtime PM reference before it registers the
async subdev, and the registration error path skips the runtime PM and
power cleanup:

	pm_runtime_put_autosuspend(&client->dev);

	ret = v4l2_async_register_subdev(&ov7251->sd);
	if (ret < 0) {
		dev_err(dev, "could not register v4l2 device\n");
		goto free_entity;
	}

Runtime PM is left enabled and the sensor is not powered off. If
autosuspend has not run before the failed probe is cleaned up, the
sensor is left powered on, with the regulators and the clock that
ov7251_set_power_on() enabled still on.

Keep the runtime PM reference until the subdev is registered, and use
the existing err_pm_runtime label on failure. It disables runtime PM,
drops the reference and powers the sensor off.

Found with a static analysis tool and checked by hand.

Fixes: 207f4162f1c9 ("media: i2c: Add pm_runtime support to ov7251")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
This touches the same error labels in ov7251_probe() as patch 5/9 of
Antoine Pichot's v3 series, so the two conflict textually. The fixes do
not overlap, and I can rebase on top of that series if it goes in first:
https://lore.kernel.org/all/20261113024059.1087031-1-antoine.pichot@gmail.com/

Compile tested on x86_64 (W=1). I don't have the hardware.
---
 drivers/media/i2c/ov7251.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 9b9bc1226e88..6e19438bac0f 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -1748,14 +1748,15 @@ static int ov7251_probe(struct i2c_client *client)
 
 	pm_runtime_set_autosuspend_delay(&client->dev, 1000);
 	pm_runtime_use_autosuspend(&client->dev);
-	pm_runtime_put_autosuspend(&client->dev);
 
 	ret = v4l2_async_register_subdev(&ov7251->sd);
 	if (ret < 0) {
 		dev_err(dev, "could not register v4l2 device\n");
-		goto free_entity;
+		goto err_pm_runtime;
 	}
 
+	pm_runtime_put_autosuspend(&client->dev);
+
 	ov7251_init_state(&ov7251->sd, NULL);
 
 	return 0;




