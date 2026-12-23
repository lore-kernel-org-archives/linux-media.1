Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031200;
	b=rAjXd0DyHvRopK29DcpFeBhWGvGQj281MFTnHF6d31PJpmdxwkIvTg/cNHDYeVR8nVmU
	 8t89uS0eJfbWjgsd2KFB9LMA2SMpsyjwy5lru++fTmR69kNhxhn0lOFCKgxZRTtrVacfz
	 jI6TTMStMzxsbGR45wTpJkIjNKYUKTd3C3hkrjBQ5bYivjStR3vbT9y6zOf8XVG9cgo70
	 /MWOifHiRlKExRw0jby8yYrcgOebibiJkzvOx0oHF0KVsWb/7/Sdr7KT6eMwnCNUXsTU8
	 sdpxdfOwH0SdSjtA8AbFS1+o+EYMMznFONE6wcQ7uJnWJhy275oX2pqfBFF68SOrDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031200;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=0Fyd3S5jr91kU2sjGSiqOcIz2yD9gO6NmhJT8VO8a3c=;
	b=soW+OUbxY0/EANse0KRHC56orLH6BvO7GzXQj1456uh/Sh5ehDVwmAHrvN18PuwKbATV
	 8UwIz5h3uhMGrDkxfFkm0TLno8PXxufPZQ0mEEQlcVXZ+cs0uF4hJDyP+MGh+eOnqnwy2
	 zTsHABwst5yHAqoNIW4Uu45S8npT/jRkwkd7Gt6ghxuphEThU2dvQngCumGPI2CUmZI2T
	 KVuRYKGr/svCnMyq+GOfILXZZmiDaabqlcic1sUr66cQWJJviARrBfnyHiZRoulbsV4jW
	 7+7owmWtbJljh9xrY9JBRCN/wjSrRcf91RYLvWb4WvNSbpvxywg94icP2q3uTS+NupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=2RjOwkQp;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508F1606A336;
	Wed, 23 Dec 2026 13:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508F1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=2RjOwkQp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031201; x=1829567201;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GsCrkQLjkh7yiiVfPaypt9kAi11AbBUjoTN6VujHje0=;
  b=2RjOwkQpnsWppUyuTeFCArZD3OhINxeMWplw9/uvOmPmzjIOxFcWhBEb
   GI4Fae9aHWHAnBMmoDxaNwh5DvdLzNuNF58D/YHgRLqogX8k/zZmjC1VN
   xNJGenTQgmSmOsC5DEjb2iAFnC1dpuBFWp7WX/S3MQGbOdxiW6XaXYv0w
   AECPYTRQVycEopYe8Nh9UVMJKL61dQuHCZxXXNhQfHwdCyBqp77rK5e1/
   78EfjzawP+hbBKRx2KC6yqTRjq+TfQihFc9B0EM9FFNFaa8PT2dkOtUt6
   5KoCionnNQjLN4iIoaPeaEOms5YMbc1LOpFXg/5FeLaAaLcG69aZLupNY
   g==;
X-CSE-ConnectionGUID: wC/Yvsj1T4GnqbYToKbQWQ==
X-CSE-MsgGUID: AVzHaqE5SwuLvGiKzkqAoA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299708314"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:40 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:38 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:36 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 14/14] media: microchip-isc: allow the full AWB offset range
Date: Wed, 23 Dec 2026 18:35:55 +0530
Message-ID: <20261223130555.697160-13-balakrishnan.s@microchip.com>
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

ISC_WB_O_LO and ISC_WB_O_HI take signed 13-bit offsets, -4096..4095.
The control stopped at -4095, so the most negative offset could not be
set. Set the minimum to -4096.

Fixes: 4e52889f48fe ("media: atmel: atmel-isc-base: expose white balance as=
 v4l2 controls")
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 8e631e4503f4..052f28311802 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1699,7 +1699,7 @@ static const struct v4l2_ctrl_ops isc_awb_ops =3D {
 		.name =3D _name_str, \
 		.type =3D V4L2_CTRL_TYPE_INTEGER, \
 		.flags =3D V4L2_CTRL_FLAG_SLIDER, \
-		.min =3D -4095, \
+		.min =3D -4096, \
 		.max =3D 4095, \
 		.step =3D 1, \
 		.def =3D 0, \
--=20
2.34.1

