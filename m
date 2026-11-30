Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069449;
	b=x2ydUf5bnBuumQu6lNLXfTojjeySUpRw9RAgIYyfOXxaZE8NWKtiDG/lz4oski2/CPrG
	 44kqA8vh2xytRy7uOqmizT+3wvqDz0+yft9DcccHQF+FSdwIQZCtILNIuCd1HmWjH/wlh
	 VidxGP+DViLCCk+O5girKtFNT1EnmkqQiq7yg53v6ar/A90HQCsw/jhV8+EO7u2GwBNVg
	 DCS0Gi9B3FU6fyW1iGYCYfGe3yXf56QhC8ek8WM7hEVrTVpyal551OZOEBeVdStaGnUYH
	 ZB0kXbMWbmJyLHkLVMNdUnpWWqiFHO4p8Az6RhClQY7rXiaY29hTqI0Tsw4qm8RyRjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069449;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AG5EUCxz4LkuxrU+kBmAWOIVWBOSG/k1eI4b2B74Jws=;
	b=Y0EIqNYxvknDtlojYQpYuSoNmyFwXjtHCv4SEOFJO95SzriAHK8vFSFH6K6an/NecGkD
	 rEK+bws4tg6/1qpGjfHuzisE/323WKHBhvD3ENHIWUJ6ezGXV9Zb/5x4VKkZyVHQZM6kD
	 7Dnps1dsQCp1VlnKwUwsZ0DBRyOb2OGhHS4mUOH/yd9jdD1I8iHgVGC69pgd4F6BZvzx9
	 pzUWqgynHZnNLny8nr3kB3tXXZMNdy/17YBQI+P0Wiw37HnBp+5tQmOmpqOiCjXR/ioBD
	 UZfUI23TZlsA7UCyfhCDHR7HUq30+j9zcVywQfzA99opT5/JWq99kdg7854qPqb7jIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQgWbJqi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98660606A688;
	Mon, 30 Nov 2026 20:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQgWbJqi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069449;
	b=xTrD9vBcPKQ4Syptu+UMKeQreRLAuvhK8IIjWqKoJXejLa1E9UFfJJsSTEtCzfSA8dtd
	 G1ePfkkJoUEg+BWslBzufOm7RttzVK5L/9VGGnZp90taxm7S89O0xzMTlT4ZV+g7w/IkO
	 AGvadp7VQRKICKo8kFJo4m6kAKgKiqisX02efWghhYJzXw7x0gf5pPXMd+Ai46jE52+13
	 fvD67uC2+vH2MBoCHJhyLxYBeRA637wH6VsazaM+0m+qKRFMvbjGJznDrktJ0VWA6rSB5
	 cu8jmoZCCoN1A6WqUX2oovyISnaA9kzJ1gN9yGIg2FRbJg3uLcXPAPR6RcXHwATMmHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069449;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AG5EUCxz4LkuxrU+kBmAWOIVWBOSG/k1eI4b2B74Jws=;
	b=2mBCtL/YVD9oM7dvuzddZCT72RWqA1WdxsIH0AxYRRqsMiysk/KaqNh2kaWdlCic4pWu
	 v6Ih8xdNhTcee93Sg+Bq5fvB5N5CE/HfHTMSVQfdV5vptzxQOWdQlDGGfJU5pBDfPJR8r
	 tF3FwwqGI2A6fM3YbS8zVYQHvf75y0uppRljtUNn7FeDkI4JLPMy9fyetKvp26KYf1Oyu
	 nnHAG5H415JmRjlnTFfvqozNLLKjz2qZkBQnFWkVfNN/60aWHN4e+ZKvq5DrrAoRw3pui
	 0H2CplTI+AOiD1vCNdxrk0lDHfDAEJMf1rX/xw+i9zPsVVUIWrWmeldrlzgJVHv4cqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C8AE1F00929;
	Mon, 30 Nov 2026 20:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069449;
	bh=AG5EUCxz4LkuxrU+kBmAWOIVWBOSG/k1eI4b2B74Jws=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RQgWbJqiF1bury/wodVKerzpxSWdeODkzvxCbXtKWFaHXLa9SMOK9xGCUIev0UpSH
	 UjjQy9UJamsvMfGk60QICIfWa5kNQ4EXkqpbRZ3cNVnPxjqT/SJQAfNkpBVUq5cnVW
	 raYHMGdRdlhHKGrNzP/HHshvrDHu7aNvt+y6eO1+2D5XaSbN9EULtS6peL0dM/BPQ6
	 dpeGABtchq9FeHfFAV1LByDeY+fkNNmg09VS+p4mBkLgJKvxg8zmRJZIS/kQbqCh9h
	 TEyJXtDZ3bW8xQ2ce0F8ptGdBy/Sn7ia15R1GQg4raG3xKiFlAZTfQVOTeypwVK4Jh
	 zBm6vV18VDrmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 929394E9AF;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:10:34 +0100
Subject: [PATCH v3 2/4] media: i2c: ov7251: use
 pm_runtime_put_autosuspend()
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
Message-Id: <20261130-ov7251-strobe-ncont-v3-2-cc706dd0e716@gmail.com>
References: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
In-Reply-To: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069435; l=1544;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=i17+V5OuGn/Ce9nGDT91NYbbKRtgbXDSYbFiBhv8bTA=;
 b=DVCJQpg/zPXIx1sjVmma3TMlRUanefDd3tw0a8oh/wKH4L+SWF9y0x4CjVSEuvn5dhG7J4hL0
 YrZ9u6KA8TgCz1be2R3SCOlbOMc8U5HuszBQBp1eRiZKvyttHMIoQ72
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

ov7251_probe() configures runtime PM autosuspend with a 1000 ms delay,
but ov7251_s_ctrl() and ov7251_s_stream() call pm_runtime_put(),
immediately powering down the sensor on stream stop or control writes
instead of keeping it in software standby across the autosuspend window.

Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
ov7251_s_stream().

Fixes: 207f4162f1c9 ("media: i2c: Add pm_runtime support to ov7251")
Tested-by: Antoine Pichot <antoine.pichot@gmail.com> # Surface Book 2 (IPU3)
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 393260929f29..8c6e610586cd 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -905,7 +905,7 @@ static int ov7251_s_ctrl(struct v4l2_ctrl *ctrl)
 		break;
 	}
 
-	pm_runtime_put(ov7251->dev);
+	pm_runtime_put_autosuspend(ov7251->dev);
 
 	return ret;
 }
@@ -1153,14 +1153,14 @@ static int ov7251_s_stream(struct v4l2_subdev *subdev, int enable)
 	} else {
 		ret = ov7251_write_reg(ov7251, OV7251_SC_MODE_SELECT,
 				       OV7251_SC_MODE_SELECT_SW_STANDBY);
-		pm_runtime_put(ov7251->dev);
+		pm_runtime_put_autosuspend(ov7251->dev);
 	}
 
 	v4l2_subdev_unlock_state(state);
 	return ret;
 
 err_power_down:
-	pm_runtime_put(ov7251->dev);
+	pm_runtime_put_autosuspend(ov7251->dev);
 	v4l2_subdev_unlock_state(state);
 	return ret;
 }

-- 
2.56.0


