Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031197;
	b=WjrxesUIi1ENVn69INrHsswjbs/BDSvt7sYMaPB5uXFJ4Vkev19Cy/RBpwQlTyfG/laD
	 m50cJpK03JnoNvgJzwE9u5Bt7lEsnrBShvZziPzEdMqZvcGj1F+D2j2FD04Q4ALVPC7Sa
	 9uhtTL5lIcj4e/nccAgW7XRiXh120txDgZyHAJxstk1Y7p77sAYzV8cV4JXPx7GSWqvtt
	 f04S0HC7MYf52FNh6QlJNgS1gJxomtAiaclJTbHeE5Q4UI54fUslPQA1qLiBr6Mo3yhNl
	 pTaKszQLG0IBzY7qDor0SgF2AupMVkh6oKEtRc4zd1wIwDWDp3HGGH55mr7yaeeXUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=9so9OymSLcpJ0r9ZssAuu5C1EtoVnkl2BaXwr8/OhwM=;
	b=AR+40LWQ3BZ20ohGzh86wz1B63ZIi7kVbvsdfmixabWlo7cGoVceYaBdUQMUkoMWA+Gp
	 vRJft9KqwC+lIZc7bIQVLyjtLexzMzOn+9PWcpDsQMPeKVy60nFEs6xXXbQmkd3UXPk9/
	 ZfMlA5bCWefIpvYiUxKjUyAss2T1Py3Ixgyu1JnoiJLVDO8fTA1T08TLCfnrT/Iz2lev/
	 cGItH2nL+QSDzs2dYzAQDDiXrQsaYBwmLyInygJu8h81w9gbMMCpcPboWr632MvqSrUR/
	 dHT82ZxJYPb2p3ayCbPMoY1uyAL8HHPgrdat/bM5E5i0/MQQjyfxVhXvTRPi76gCUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Cr7aoJAs;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED930606A338;
	Wed, 23 Dec 2026 13:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED930606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Cr7aoJAs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031196; x=1829567196;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a5fHbPupBmbP+1vO+PFAhdFdINOQlG5JOoF3OkYCjhs=;
  b=Cr7aoJAsAKZ/uWVXgUaiRFR9TswQt44GWPlbWU/JV2tSCdQNqxqwJr6/
   6FevJteWdeT3sKDPzSUm0z2Tivqj1HzYfp9SK78sx+q4SHKVWIccr6pg4
   bVkCh4ylZ92HIDHi0xpQMJ1VA7WA2ClH3hiq9XXMPDmt2xLSJ/zXfSN5B
   7GNrER+ksnWWNy8R63lROqbQICMQ+uLBNRN0pFwSrS+UechyBFFaOoylJ
   juwgEfzjMbKnBaZINsJkcG9S8AhXdxJ+KcZ5KbL/UuzwKPMBVLPJP8nui
   c8kaeGjBBeoLxydCZKrXIFWBXH6A33d+6tmDkXJja3GsIOXfuuzkW/xPX
   w==;
X-CSE-ConnectionGUID: LND8y4rOQJG3H18bjlaH5w==
X-CSE-MsgGUID: b9ZNHzTESdy+E7mICloiiQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="235289775"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:36 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:35 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:33 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 13/14] media: microchip-isc: skip histogram restart on AWB writes
Date: Wed, 23 Dec 2026 18:35:54 +0530
Message-ID: <20261223130555.697160-12-balakrishnan.s@microchip.com>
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

isc_s_awb_ctrl() re-arms the histogram on every AWB control write while
streaming. isc_set_histogram() resets hist_id to the GR channel, so the
channel rotation starts over. Skip the re-arm when hist_stat is
HIST_ENABLED.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index a0a40c1bfffe..8e631e4503f4 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1635,7 +1635,8 @@ static int isc_s_awb_ctrl(struct v4l2_ctrl *ctrl)
 		if (ctrls->awb =3D=3D ISC_WB_AUTO &&
 		    (isc->config.bits_pipeline & WB_ENABLE) &&
 		    vb2_is_streaming(&isc->vb2_vidq) &&
-		    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
+		    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code) &&
+		    ctrls->hist_stat !=3D HIST_ENABLED)
 			isc_set_histogram(isc, true);
=20
 		/*
--=20
2.34.1

