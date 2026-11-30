Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079360;
	b=Y1Uc92ob1+kwxF6jChnH0oHg//81MFhQLl+RLiV2Zsm1bJxdOyu5dgLbxdlYOe5k4+CE
	 Jq4m/eSeGGGoHodQWC5uaqyL0Ljpilm8Ppkm4oHPJz6hKdmvlU5lvDY56mknishnt9gvM
	 nLUfxhKJJLq96UmpBW9aOGjDK4S94oyesLOpoBZdWfcYx4/CVVd2VyJfnJ1EyNiUrrULV
	 eQM/QTWyssZmU/9COelucMLlMvE9CKI3TF480xVVjPRnMMshEFqQR+xXw8MaXQA0clBOW
	 5Fx/0taoRbMyOzCuVGb+Y7/jAop0NQ9/zM5y1p5uq64Hq0Z5g6a1BvGATk5f3oqpnOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079360;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PoJS2wT+E90Wy/lJSMYGaTo1hX4QGGuFW0sb0mBnZ5A=;
	b=3Vl9+Kg+p1uRY/Qm2rHRz+G/mRV6Xl4kF/7qQKA/c2NDso5RQUdYGZvNtnOIV3vciva+
	 Wbjy6A5O2ZXgsfY9Gf1WF1rsejMtjlcp1b/DmMOn8u68cPm4TkAmZg2VKGTenzw3K12D8
	 CaqVXRQOh0HextQaKSpnVN1Ce64oWSsmojPc3PZIMbP4KTKnC3CbGMgMp+76PynTFe8HE
	 DllBAt8b6FzOfbM+UFIglOOysaHxvfuarueeZEDFubx9uelQG//Ypip4mmobyoTOUkxCf
	 F3hs/FzD1t8qB+axordJgVCKz+3b6KmLn/rENNtSeMtypA6lryf87LkizOn1flcGfDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyVByNb1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB603606A31A
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyVByNb1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079359;
	b=WvU7cAk824bw4zQBATAO3i/lryH8Bw3kxk4ieDG6QfYGB+13ubYKX3C3kuzrgq3sKqlI
	 HtI/IZbmDwOUdfsNhGyNw64er5o+I0qtvN1PhWBNrgZyrlQuMaYD1Xtj+/izUvBBkKMIL
	 fKtOArc29K1bjoweEzFzFf8EZJjNxTUR3JCCriiIFVeWZrhPcJn3e5BXKRK4NjopE9qVm
	 vO1UQqYgPnFK7j/7aolv6DiceGciVlZnbBVhEYL+vLayic6dxrTJOR4k+4n1iLyC1NUpJ
	 rJCo+JZUEOKTRb10qKthxDbRUBrlmcKY2cRo1MoZmTk2rL7ddiqGkvTHYBs5e8cKWQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079359;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PoJS2wT+E90Wy/lJSMYGaTo1hX4QGGuFW0sb0mBnZ5A=;
	b=E4WWguXTuoDAr58QHarb4oTjwwhYaCLEgjDxPbkZXVfHb+9882d1kVLb7WpgccKhOAmZ
	 KnRri8FjPjgHcyroSjVFNC9R5Ddbwa38QFxe1oUxgCtzWDwXv+li5NKTQeWnXsODQAoNH
	 hMzApD0xTUtiC1NQvWH8ZqhOmuuZumpLkQNNgBDDGcBEvc99cJC6adI73WIAZXAp4T5Iu
	 5zBocFcl/gyvbiRhSumXKG+wpldvZIO/dEYX/VDyM4P6wPoy+s2wnFCyAqnqXm/p0cXxN
	 ruTZEClBhpnUvAjaDSKAuQbHX4kM4VlxticyEGZtfL5L2ZOt72zAVIq3PeQbuB6MAwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8718F1F00899;
	Mon, 30 Nov 2026 22:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079359;
	bh=PoJS2wT+E90Wy/lJSMYGaTo1hX4QGGuFW0sb0mBnZ5A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HyVByNb1A1pAg8cJIlfCF0/yBOLm4BDE8JKJccYezYW+JkoQWCHJI23UZJq/ayg/Z
	 t/2kf/FoMwfLZ40bkgVT2FFpNxfirmV+aPoH7NH4VYeT4+DtzM++mzrDHfgsa3rZx9
	 i9am0MBatp18kggOXEBu7CFS6RrzFaK/rfh16l/EU3fdlAmDGVz/HzeSXlg2LLHbTq
	 NDtyeCPo3sjGbkMzUgRuv/F1uDzTAUhc69PKIDxlOlfT6Jj9nsgJvXBSmPGdh+3YoV
	 wPlXt2YKR+yzarIEfakb+NXOEO7BWYFMnIXusc/ir8Xv9gcTHoS8iPGNAoiCUZ1CEh
	 tlKbRddaz8ZSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13AFA4EAAD;
	Mon, 30 Nov 2026 22:55:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:55:52 +0400
Subject: [PATCH] media: i2c: ar0521: Fix runtime PM leak on early stream
 start errors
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
Message-Id: <20261201-s2p-c22-v1-1-368eb5f7228d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt1kIyNdMwOjxLREI0NjEyNTJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAOch25xrAAAA
X-Change-ID: 20261129-s2p-c22-602afa213425
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 =?utf-8?q?Krzysztof_Ha=C5=82asa?= <khalasa@piap.pl>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079354; l=1385;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=QwBjqdZtMBV623EHy1HoolWplTi/0NpLoTN9s8ISUik=;
 b=SRTkL49+loRmVMW+YzW3ElqKe7QvtKTkI6rs5oLmLl/ueChcPS5ZiRTCKrS/TJm5ivMdUEvIO
 BGWLdBdD88PCuQXMbd9M3KFqlahdlR/S0BQ46RT2Qb+oC9I9LcaJPqP
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ar0521_set_stream() returns directly when the first reset write or
ar0521_set_geometry() fails, after pm_runtime_resume_and_get() has
taken a reference. The later errors already go to the err label, which
drops it.

Use the err label for these two errors as well.

Fixes: e0b8d21b6256 ("media: ar0521: Rework startup sequence")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/media/i2c/ar0521.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ar0521.c b/drivers/media/i2c/ar0521.c
index 732a9a2589fe..95bc8386901d 100644
--- a/drivers/media/i2c/ar0521.c
+++ b/drivers/media/i2c/ar0521.c
@@ -369,11 +369,11 @@ static int ar0521_set_stream(struct ar0521_dev *sensor, bool on)
 		ret = ar0521_write_reg(sensor, AR0521_REG_RESET,
 				       AR0521_REG_RESET_DEFAULTS);
 		if (ret)
-			return ret;
+			goto err;
 
 		ret = ar0521_set_geometry(sensor);
 		if (ret)
-			return ret;
+			goto err;
 
 		ret = ar0521_pll_config(sensor);
 		if (ret)

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c22-602afa213425

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


