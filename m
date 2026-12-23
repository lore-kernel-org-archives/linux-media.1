Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031190;
	b=CVH9kH7/x0shoRaTXz2C+1GbrEtN95ZJHEzef/DJNN4pCnGALhJf+fJsXh0FVkzBoUrP
	 Fn28PGZJjuq8DvWeuAvrDPVBQ/e3k4zq1AqyH9SO+OKZvRRypevzT5DJMtOxSkQ/qUU6S
	 xkPLKvcX1q6aUe8ULQPGUNRfhkrmtdgYglDjOT9MLLrIVLocVXDFc2Be5VON4u2zKclg9
	 tqxiZ/PSn0j+Vsc196nVECFVPlhNUceo4KqukH2mAmrcOtJNl952fq2KVJH1ForF0Xx40
	 +yROPFVwUx7UdzjK0jIuVI8J1pJuz/77iQT+na6GfMyeOBPIVp5rZJpaVAFw6fnxDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031190;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=daNJV7I/Osws7QM/kL6MGFncyH4Cq0bRh+jmmd11MPU=;
	b=pTKy4fcTDhXBJlkUNJbW45BSQDBpob0q9Jzd2khTt5Qn8RjG6hCA4pVhYXEE+toTPKQi
	 Zox0xgWrbeI43rxyMTBao0OE0Hlb/+uaF/zCnB4wqH7aXGtpR7Ua6PfEoTwTwxvP/LQkI
	 HLfCopikCYTesBZOtKfUORAltQ3H5PPpT4eSFAvKVr1KcUCg9t+AvqTAP+qBblKYYZtCB
	 +bBWifQqP1/dM05pp1ylmnIX7FjUvyuXN3cpIhgwgqfILccg3SRhrtSGOxkwU6PpIAffq
	 8Hzc4vad4KgeHIFqs848C/LWmq9UJxfTa9JPXYC7jJyT6Kmb38PRqTb3wBxMaa2N1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="BD/YlxRr";
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D24606A31A;
	Wed, 23 Dec 2026 13:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=BD/YlxRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031191; x=1829567191;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dqQas6V/xKBCsc6+W8ffvryiykxpVVhnqh0vZ03lxHA=;
  b=BD/YlxRrWKVGs0OZmeeKtp7rEXPmGuiDsy8KTrA94ycz7t91tQoLfaX6
   sNOf3s71lIePcGIkFW8GBLjSZUMNkv9T82Yg6PDqcvmO+Ot1ETX9/Iudl
   tv01NRLvN0e8yMFmUZw404sdZ3t+xcDgyPo+szuqMHwwxObIz7iqBGyjN
   mQFOSygdHX0kHDQl7kNtImfZAF5IISOMR+RQrMvMV1EG/lz6BrQ/2M3ua
   +xyVHyKr2z4Rgz1eVEYjfKgWxUQX5QB+6zbOq4Ddtigh1OrnUF/d4ptGU
   QjI2hggowqUIB1lNB0Om3rs230q4mkiZRUS4NetpOrhZG+QSHX15p+o0Y
   A==;
X-CSE-ConnectionGUID: cz4UTN4uRkmrHXck6REl1g==
X-CSE-MsgGUID: m8opsVDQRwi5SgphOLGZfg==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299708309"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:30 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:29 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:26 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 11/14] media: microchip-isc: use an unsigned contrast range
Date: Wed, 23 Dec 2026 18:35:52 +0530
Message-ID: <20261223130555.697160-10-balakrishnan.s@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223130555.697160-1-balakrishnan.s@microchip.com>
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain

ISC_CBC_CONTRAST is an unsigned 12-bit field, bits 11 to 0. The control
was -2048..2047 on SAMA5D2 and SAMA7G5, so contrast=3D-1 masked to 0xfff.

Set the range to 0..4095 on both SoCs. Defaults stay at 256 on SAMA5D2
and 16 on SAMA7G5.

Fixes: 8f1b451c87ee ("media: atmel: atmel-isc: create product specific v4l2=
 controls config")
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 2 +-
 drivers/media/platform/microchip/microchip-sama7g5-isc.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/dri=
vers/media/platform/microchip/microchip-sama5d2-isc.c
index 0a6634cc0486..47268b0b407c 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -266,7 +266,7 @@ static void isc_sama5d2_config_ctrls(struct isc_device =
*isc,
 	ctrls->contrast =3D 256;
=20
 	isc->contrast_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST,
-					       -2048, 2047, 1, 256);
+					       0, 4095, 1, 256);
 }
=20
 static void isc_sama5d2_config_dpc(struct isc_device *isc)
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index e31550735fa9..6308c488f8ed 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -293,7 +293,7 @@ static void isc_sama7g5_config_ctrls(struct isc_device =
*isc,
 	ctrls->contrast =3D 16;
=20
 	isc->contrast_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST,
-					       -2048, 2047, 1, 16);
+					       0, 4095, 1, 16);
 }
=20
 static void isc_sama7g5_config_dpc(struct isc_device *isc)
--=20
2.34.1

