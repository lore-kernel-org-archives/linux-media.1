Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585486;
	b=kFN4xNBL3ufh0lsgY4aK7mEcgaXKI/xH7igly+cfizd9bBrejS8nXp24+zcRqL15DJq7
	 pKM43mPEuaR9wsujD8mCkBsCXn4Fz8/wERnrPDAM+z7rQnJAAn5apZispaAjxEuvg2VHt
	 Q3jAPpqBX01RX/C4AK3c9RlTLuPs2/kL2EWoo3q0l0TzdIfBgfAFiJYOsCmBEql208n3t
	 HxwZWai7RF2bCMwXZ2ZrM2l/5u1RGD8EBS/kpg0dqxEeXtTRDpStdgLTZSBkFj8SiWP0v
	 nnENf/9fGsXzED2gzZEukiqhVjuKQduEKQmTrQESAmflLwuRdfJePzPNUV2n1gAUS6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	b=rXQl632ZOBiNs6Dn+FhoH9+nrAcfUHT0J7jcf6TQjUtLh7LkqnZCBLCZ2rKuerYQp4m3
	 KKylPPOFYcbNyDv9dBVGvarlo3OIdn06pHwmb3kkAzl30b5VmCiC9RoA3DS2cLmYNeKph
	 D4S6gUnc48/eOe2Z8znrdl281QN+a51DkVAfxVKpqvvYMlGsdrzhcBe7iDClZDJqTepMr
	 aGTAJKz5NdZ1mExoCoSA/cMxbDBYzgESeo/PoN6RnJ7Z7grnmjU78PQ8xppnXtoTp7+Nn
	 vMjZCACHPeSIh/5ByjS7w6gtPTABa4kj5ZLPeDB93qgFiI2D03VfVYTJwanL+USxxZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/bBVBlu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E165D606A326;
	Sun,  6 Dec 2026 19:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/bBVBlu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585485;
	b=gh6U1XZ7zpVXvqAdLPq9mkb76/BM6Wjz6AjIu2MjLIC8qe2YubY3Fkgq3Prc1oSW19DY
	 80fyyTgWCPhswTItugS1Sbv5mB606492vr8MT3iIcsY0RVkZgYzbJn0xJnr2NlMV5+hV4
	 s/VR5ikzhvMklPdCb2v1GGDjzT9eZzN2tq4KlYvoIpi3QW4u6SlWu9Exr15BXDpO3zYuc
	 TDQvu9WBIeY0AuWFyTNLvdQIptLaxS773HhafE72mUZr22t9RXQtstf9aEMBz7pDUdzn+
	 TrC+LRgzDPanmFPycm46rounXIcj9MypxYedGO3MTKujsLsfM2FDI0TjoXp+uZzUzRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	b=pw3Pxo8q4bls0kgp1tXhaQkQakRUhWHCBaM71gC8fQ334XWd5tU7dUrJGkR++8tO/Ha2
	 1GCC775zkWzne/lDqpJMQVzH0Q+xUfrM/0wng8w6GVYVDvJkizZnODMFoXrMOtnygK3A4
	 s06o3W8ks/wfmfGTx4/CWQXLju8nuNyC00vgw6gvkFX+jCEXT+I6sNetILfTmHgOo0k8s
	 Abo6N6i/o2AuR7hGqL1nLr4lcSAPgPNv3uL4Xv9PVH9eh07DN6EiAfLhqSI5kx/FxzpRw
	 5Ghz7pSuki5zmThcEXNAAldRIzHqwmjiC+Q+5YvtgkRM8nE2Ho1FRdNCGKKKGRa1i+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC7AE1F00A14;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585485;
	bh=Pv/yDVZwgKkFKnN5Bmsk4vbavP3QKJl6f2XFw+bAztY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d/bBVBlu1gpF7OLwrza/jO87Llnq9tVMCrl3edrKsRPRPg5GF4u3LcxItqT06DHnR
	 hcMx/CdrdotkwiwGzjxvRomypdFE/vKtFWM7w58tlxu4vriaaOCuOvGygNsPcgT0zr
	 pjJqpokqTyJ5XrYasisKpegtx9xQ/lCkmPjQIlohCIcJy6O++1Ndm+dCHJUFLJ77WY
	 tiVFfrD4Z2oZ5K0ePas+n8Bm2Uoh2ORpj/txhzUbGYaAmx78RxgweBPnrR9f1f2aeD
	 MugMENN0R1zFm5Ms47lI/XGiIF9nS5OV8FTSdvDz4l4SHbDssDwuX3DWzVPCOwEdSW
	 3Abp8o98TWTIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8173E508D3;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:25 +0100
Subject: [PATCH v4 4/4] media: i2c: ov7251: support non-continuous MIPI
 clock mode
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
Message-Id: <20261206-ov7251-strobe-ncont-v4-4-f4562c3cf5b5@gmail.com>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
In-Reply-To: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585483; l=1906;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=V7dzKtUYg7jc1kWazkf9jvpDE2p1yVALgbO0MPV2ACY=;
 b=/+6WYud9T/P2mG1otFS1fqZP+rAh3VNmSNyNk/SxXnosD21R0gqXjzwSAsM8a8TrQE9a2e5Kp
 zrKnzUqV/OrCtgVqkEVub+urPArK8xRl/M1i4DCYCSvy/U2bBlaNv1W
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Check V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK from the parsed CSI-2 endpoint
in ov7251_check_hwcfg() and set BIT(5) (CLOCK_LANE_GATE) in
OV7251_MIPI_CTRL00 (0x4800) during power-on when non-continuous clock
mode is configured, allowing the sensor to gate the MIPI clock lane in
LP-11 idle periods (required by Qualcomm SC8180X CSIPHY).

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/media/i2c/ov7251.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index fbb056274ad2..07f444403ced 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -82,6 +82,8 @@
 #define OV7251_TIMING_VTS_REG		0x380e
 #define OV7251_TIMING_MIN_VTS		1
 #define OV7251_TIMING_MAX_VTS		0xffff
+#define OV7251_MIPI_CTRL00		0x4800
+#define OV7251_MIPI_CTRL00_CLOCK_LANE_GATE	BIT(5)
 #define OV7251_INTEGRATION_MARGIN	20
 
 struct reg_value {
@@ -172,6 +174,7 @@ struct ov7251 {
 	u8 timing_format2;
 
 	bool power_on;
+	bool clock_ncont;
 
 	struct gpio_desc *enable_gpio;
 };
@@ -715,6 +718,19 @@ static int ov7251_set_power_on(struct device *dev)
 		goto err_power_off;
 	}
 
+	if (ov7251->clock_ncont) {
+		u8 val;
+
+		ret = ov7251_read_reg(ov7251, OV7251_MIPI_CTRL00, &val);
+		if (ret < 0)
+			goto err_power_off;
+
+		ret = ov7251_write_reg(ov7251, OV7251_MIPI_CTRL00,
+				       val | OV7251_MIPI_CTRL00_CLOCK_LANE_GATE);
+		if (ret < 0)
+			goto err_power_off;
+	}
+
 	return 0;
 
 err_power_off:
@@ -1310,6 +1326,8 @@ static int ov7251_check_hwcfg(struct ov7251 *ov7251)
 	}
 
 	ov7251->link_freq_idx = j;
+	ov7251->clock_ncont = bus_cfg.bus.mipi_csi2.flags &
+			      V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK;
 
 out_free_bus_cfg:
 	v4l2_fwnode_endpoint_free(&bus_cfg);

-- 
2.56.1


