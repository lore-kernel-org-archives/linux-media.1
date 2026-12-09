Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793022;
	b=RUs8mCW1llM9zTPYL1c5CTkQwW4QWpZas88ZzEpOciuv45oiRH/31w2XGeWyFpCXyd2b
	 yywwcB7VV9ZyVWP8fPAkRyktzx9IwhhbyEXfVky4/RJAwDFst/cLcuW41+GiDkp+fP61f
	 qZqM6JLLRrJ3ioO/llXByW1o7Y6Y8UEr83BR5+zdXMEo0RapRTzMyjKQn8jbe2oGlkeDR
	 A1WwBfDPEm8VO9N3tNYkgSlASIDWn2XCbhOgTYC/R5Fpi4zRjTyperhpXlfn1ZZAEJ6CM
	 hNgrbx29D9Yx0WFpvNPrJaOqvmFWZMYQ3SHNsPXpogMvVhThSycnlPOF5Zmf1eopmwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793022;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SfYafThETmzxd7Ov+n6rWWALT6LCs59WnXaWtfvYulQ=;
	b=p7x2jrk+H5Oq3Ck2FQB3lkxb7FULruHyReBypmUSp0haAwGX53JZ0sE4xj2G455o/vmf
	 k5JFKDiu4X0VenoiJC1Yn1jf6oyPSeXRZ/3p3MOhHcHO64ZK/ffFxA4Cc0VlgIpzzAcyi
	 pL7Hv3FmHAi4IA3D67HMSEjY+BC313Ny/HVNHH1pPLhM3+fnCklW4NAzvkwRvUx/jp4wJ
	 VoB89Ly4poRcOM+Sxc4gQBMw9cZkteRgtIdLZEDXVbj0psrkgBMgBNNTEBQfrxowt99pU
	 zE4qb0B8tziQNQfHVdi8nS2DsATIm7Fp8ssldWd5fBI0jZ4Q0Cp3mT6nnoxR0nU9d3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKm7Frsv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55033606A31D;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKm7Frsv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793022;
	b=Ue96LT5scjUZMT3T2BlRrZeDX8KNPaiEUM1eQj24svRhgI6AA05TI1ANwl1yzitQWe8m
	 vmF+AMbAN6rAAahvgvCNTXuaTg8Mv1EexqePxS4ReZtwKlJfS9spWZSfjDAOaVLMRGN6B
	 IByil9ekD2BamoPSsMqD/jEFaIGX2xQtDqFlNVzpb7yAOFOsBuf+Quloc7Igpn+QuOP9i
	 ASopGnKF2PfFnuuhxZw5SysSwYVREsjlW3IqLlim6YXvrPE1w8Fp2aAaHnB44PNa+Y22M
	 IhalQUDn+P3UqtSzJ/kIhjg97k1J2NJsAVFlz70rPPtU+B8KLyivx7byFlKB25eKn1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793022;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SfYafThETmzxd7Ov+n6rWWALT6LCs59WnXaWtfvYulQ=;
	b=z14NJKNMx8/Yb+JbngytxpOM3n4Q4AfV6n8ugp2qEjqW+F0nJ5eye3bhtPwA1SaHus18
	 IbLf7UcP/rWu6q8oJ9oHN2b8nM2qGbW5L5CdXsU6PKmZmvmy9P7ZX5WKI8sVcKN3YGmh9
	 U4AT9JqYIJrgzMf4cj4beVToF55g9tALp1c1vvusEWVluTgUJFslGmGreUrqQSGB340LL
	 D7JdCiWTBiLpyDtq7FG70FCSipNNbIp9snCxcadP6bbYqNI8EUaKrGI99mllal68vxzpE
	 kiK9ygn/74nxZUl34dEvcqpZ4b6tfUa1oJIYLt6+YyTFQAHvsR/2oeS76EIR6somxJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 866AB1F0092B;
	Wed,  9 Dec 2026 05:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793022;
	bh=SfYafThETmzxd7Ov+n6rWWALT6LCs59WnXaWtfvYulQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FKm7Frsvlg1813LMQZOI0yYHy73MqfmrMT7av2XVdkI7W09hXVzdQ5pGra8vfAM5n
	 NtFocC5RHaM9Rjh/eBa75NXdriOFtkT1OYwcJXIvbs1p7Ylvn/Fq84ON6EbsGc1g4O
	 j5VjYVfFig+5q/m53Hn3repzMTZ2Xl1Op/fgqANuj3mq/XnxgKb4C3t7BGh8WRDKDY
	 3YvrBhYJkFaPsuVyji/UT5GncT3BVrl3wTwKxzXxl27nl8EhixwJb5feXiueE419ts
	 FGTl3s6AyyEEOIdpfX+81Q17mNidRUvU7LMd8kJkV2TnVaxOuHsyWD8LLJ8vf+/U7Z
	 c3zqDhspvgMcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7C285171F;
	Wed,  9 Dec 2026 05:10:20 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Subject: [PATCH 0/5] media: i2c: it6625: fix link rate, CEC and HPD
 handling
Date: Wed, 09 Dec 2026 13:10:16 +0800
Message-Id: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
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
X-B4-Tracking: v=1; b=H4sIALniGGsC/x2MQQqDMBAAvyJ7dsFEEqtfEQ+hrrpYo260FMS/u
 /QyMHOYCxIJU4Imu0Doy4nXqGLyDN5TiCMh9+pgC+uNAs8tHUJhQT68tw4/HGcchHYc+IfuVZe
 mCq6wNYE+NiHN/3/b3fcDWohW128AAAA=
X-Change-ID: 20261202-upstream-it6625-link-freq-fix-589317a5029e
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793020; l=2096;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=nz5SgZziWNC7YJtgmskyAirGP3JoxZjfv5nQbMX2wcU=;
 b=Zeyq/+2XT00k/7BnB3Thnv21cx7AMiPdTShOvwGeGkN8Ey44TOlN3AjV5xLbop7N4dAjk/U8J
 l07g6eMzG2cDezIcO1cR7d/L2JzCy4X9pCkgOv1HblC4F0X9lQT9r1q
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw

The IT6625 driver reports a fixed V4L2_CID_LINK_FREQ, but the firmware
sets the MIPI rate from the HDMI pixel clock and the output format, so
CSI-2 receivers configure their PHY for the wrong rate in most modes.

Patch 1 fixes that: it reports the link frequency through
.get_mbus_config(), calculated from the pixel clock the firmware measures
on the HDMI input, and drops the fixed control.

Patch 2 adds a V4L2_CID_PIXEL_RATE control for receivers that read the
pixel rate directly instead of using v4l2_get_link_freq(), such as
rkisp1, sun6i-mipi-csi2 and qcom-camss.

Patch 3 fixes an older race on remove: a VIDIOC_S_EDID that arrives
before the subdev is unregistered can queue the HPD work again after
remove has cancelled it.

Patches 4 and 5 fix the CEC interrupt handling. Patch 4 reports the
transmit status before a received message is delivered, so a reply that
arrives in the same interrupt is matched to its transmit. Patch 5 drops
a received message whose I2C read failed instead of delivering it with
a zeroed buffer.

Tested on a Raspberry Pi 5 (rp1-cfe) with 1080p60 and 720p60 UYVY input
on four D-PHY lanes, on a 6.12 kernel with the series adapted to it:
the calculated rate follows the input, and with the matching rate
rp1-cfe no longer discards packets with corrupted headers. C-PHY and
split mode were not tested.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
Hermes Wu (5):
      media: i2c: it6625: report the real CSI-2 link frequency
      media: i2c: it6625: add a pixel rate control
      media: i2c: it6625: keep the HPD work disabled on remove
      media: i2c: it6625: complete CEC transmits before delivering received messages
      media: i2c: it6625: don't deliver a CEC message that failed to read

 drivers/media/i2c/it6625.c | 146 ++++++++++++++++++++++++++++++---------------
 1 file changed, 98 insertions(+), 48 deletions(-)
---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261202-upstream-it6625-link-freq-fix-589317a5029e

Best regards,
-- 
Hermes Wu <Hermes.wu@ite.com.tw>


