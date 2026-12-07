Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659567;
	b=p/BLzkytMlYpb6PH+AOHkE8mvdjpZs8zhK5VidH/WKcD3tXAy8TSCMkIKNyFoVHKmGmQ
	 JBieBw0wjsrpW8URBt8fv5MoRx9ETig4EgMDD/807sYEJsBNyk+AkZEYiQNCSrvB+xUtP
	 hplJ/WpW/bqdtKzbxHCxxSKmHQY+/3tMbKAqp2veWV9M/VyxRuOxQuYwCusuj4Bga1jP9
	 QCymzMCT5z1icsBo95/zD/t6ggRC6fW34jM3D6WUIoMvsbTRfFf81aFJyJ5iyVqkVkzZD
	 uTyPSq4EmDcMPqma8XZblN4yeQZ6g8/zCIWu1orBSrn95WnaE2VJirSysM/oWMQt05w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SpjG4YBxGpmfw6g3bRx/SEX8NyvZo1By4hSKPrXUsF4=;
	b=xkJQ8h9uIn+4HmR8yNrjaWGOVmTqKIBaKeyLxAvZV6BSvLnQNz4ccoR2PFyqTYHQDW44
	 6Sc61M3yWRnhLBIxhJdJ2wJzoZfz8P426BGQBqvPgAMVaP7ST/J0p1wUOjIYQpeVPvK3M
	 nJXt/iNFO4uy1YC7/hPfq+qT+ox8quTJM7DnJoH71NheJiW/UmtV2JupohyuI5BmRuy+7
	 LUEnecyeRcJ4B4+ASARQHhoVAt06cKwYxunW0vGNGttgxcke9fxsjU8W1jeHLqKoQhWIQ
	 jjWVbgIAKo056yRmflc+lTpbXXA44IhhI2M6r5VUX4VHe87Td2Dr46EP1X9cCXMCmoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjnIr0dw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5502606A321;
	Mon,  7 Dec 2026 16:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjnIr0dw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659567;
	b=wGv4Tja2mQ9bShdrnNgqChoQXEKmDh+g4g9HbvQ7Eb9pQSfOOrk/xHek2eIJWGd97Qe2
	 /v8dfUWw2s59ZmUWvnT3qFimtpX7a5wD4Py19tx9/Fbm1QGWKdkQdktq+5UXbhD5JJI5i
	 +TSzvHB7gsYoynVDIMJ+F1lTMv6KN8hY/ti7KK5VgKFYExox8Df/Pk1qWmhTSDow/DzFZ
	 cKu58gcwC01a1MaDFVs7IWJxTiJASM0R3uFk0SUCcoiCMwdXbfS0789nBew8aX1IoJ5yn
	 LrjkS4LMzzbCCeDO/lHun1xMPzPLSN/y/p0VsCRud0v/T7WT0smG4laPOH19B86PEAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SpjG4YBxGpmfw6g3bRx/SEX8NyvZo1By4hSKPrXUsF4=;
	b=iLEtc4QHmsmQcYREtiCx7d19wzQOVx6P4fzgvVnS3cOk6OLOKbQLwqx7b1BUfQ5RBJ6o
	 2ccaz43VoNGJABjEvThnCcHscbQqIO6Coh4dDsHYSSmIt2JkFY2RCwlDj/B9Hfd1U2FPQ
	 QYtAnYuJ1pHJSybByZtTvrZ9kw090VJvhu0VPtn3XNgOq1EnXY3IJ9HR5AsaMPDX7ESOx
	 50AP6xIUVIicpTMgZnwvtYsTmt5UZpwEZX+gjJUrTSNSIsVFpsDbDrAa3pditw3l+ytSm
	 IPAvy7iejf2y/ga/uuSdi5n0Ei0U1ygBGXkXJYK0lwUi+2YMgDJOiKxW2JnvlPvLplw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00BC61F00A14;
	Mon,  7 Dec 2026 16:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659567;
	bh=SpjG4YBxGpmfw6g3bRx/SEX8NyvZo1By4hSKPrXUsF4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cjnIr0dwmucO9tX+Kfwn7dB+fUJEf4P3VQypOKKNG++tJNlHHZU6t/LV2vaF+KSw4
	 J59DUiqzJSgjaVfjV1GIDFSVLADY5GlR/CeWxBCjnpA+24JRm2voZqe9ptj6RKCn7U
	 nK+vgf2rs9LNatJ8p9E5d0BtnMbmzJC/4LWyLCq3Ddqwoke+ixRfOHKaJK/SCS3GJg
	 e0c5UsGoDWmN6/yGAMRMrZCX2sow1QBFZdj5BTgMFSkAANdf6zyHsvr+lHePUxIZdY
	 TqWIaxGg5QbdQmDDbkSnBZvgLWznjWPs8nl77NYmn0UR5MAcfLLIsHG1uhjr+bCblS
	 t8+e5PtpqH0gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5496550DE7;
	Mon,  7 Dec 2026 16:06:06 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 16:06:05 +0000
Subject: [PATCH] media: i2c: ov5647: Disable runtime PM if subdev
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
Message-Id: <20261207-ov5647-v1-1-47c1ebb5cab8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGzZFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3fwyUzMTc10DQ6O0NEvD1JRkkxQloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0A98KStWoAAAA=
X-Change-ID: 20261207-ov5647-012ff91edc4d
To: sakari.ailus@linux.intel.com, mchehab@kernel.org, 
 dave.stevenson@raspberrypi.com, jacopo@jmondi.org
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659565; l=1672;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=kmdkD82N87y+TWF2hGzD/Oruzz42rL+eHAseBQD/yOA=;
 b=GyNWutA695uni9NdJoV11DlDTeWdNhGRmNbfqiSCqf77l8qk/7OCl6+oKIBbu8fuxT2pVoFau
 0TkDK4lEknYC8HYSxrXUvdzmNshQKdRlSP9j+B1LWW5yQx8TP8+cAXT
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

ov5647_probe() enables runtime PM before it registers the async subdev:

	pm_runtime_set_active(dev);
	pm_runtime_enable(dev);

	ret = v4l2_async_register_subdev_sensor(sd);
	if (ret < 0)
		goto v4l2_subdev_cleanup;

The error path powers the sensor off, but it never calls
pm_runtime_disable(). Runtime PM stays enabled after the failed probe,
so a subsequent probe attempt can hit an unbalanced pm_runtime_enable().

Disable runtime PM and mark the device suspended on this error path.

Found with a static analysis tool and checked by hand.

Fixes: ebcb6cafd10f ("media: i2c: ov5647: Switch to using the sub-device state lock")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1). I don't have the hardware.
---
 drivers/media/i2c/ov5647.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov5647.c b/drivers/media/i2c/ov5647.c
index b9d69ee50a0e..1a8946009c38 100644
--- a/drivers/media/i2c/ov5647.c
+++ b/drivers/media/i2c/ov5647.c
@@ -1242,7 +1242,7 @@ static int ov5647_probe(struct i2c_client *client)
 
 	ret = v4l2_async_register_subdev_sensor(sd);
 	if (ret < 0)
-		goto v4l2_subdev_cleanup;
+		goto pm_runtime_cleanup;
 
 	pm_runtime_idle(dev);
 
@@ -1250,7 +1250,9 @@ static int ov5647_probe(struct i2c_client *client)
 
 	return 0;
 
-v4l2_subdev_cleanup:
+pm_runtime_cleanup:
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
 	v4l2_subdev_cleanup(sd);
 power_off:
 	ov5647_power_off(dev);




