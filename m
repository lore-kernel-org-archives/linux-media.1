Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667308;
	b=qJGTutPpnad254amUU7+RWhTo+LnkEq3J95IVQAT2GB3KsTK6f2MPmEDTFWr8WKUt5p6
	 Yu2KPGa7wZFAffWlLnw8Aohue/4JFTLX5zsF0eQCgups7VBGEKbB0i6RfUwN12Cbkqj7X
	 y/Xsz4PgahZqxXsiHzOC1CycC6D+xGSHjklEwt7I8i4v7DMqqKE64MN5Iu2Vuu0tx9MIv
	 DikKtMaJbNcD7CqdpNtM6Ct/EuDXDDb0++UG6RHcgdkUTkUzyV0xBJFtOOwckM/9rRYpr
	 SLp0nk0WgF2I7Lqww1taF45qF3kmRCkERONYnc1UWfpbbslStQBEYJZI0PQOc42Ke/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667308;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OxwwvMH5pconr/0JwZabKuJQNtSs2mDkRObtpyiPIgc=;
	b=1qMO1SOX7lQt9tMbvY2N+LqylhDAxNvyjauX/mbptaqujJu8AKwtw2g9Xc6XCtFF9K/I
	 vIn1F/w5BbxHfzIfiq8TA8CHfiLBMzRt2g9bGD7WWbCd7bbPnqkyw5T0Drdzo7biCp5P3
	 TfQfRKZMVhVzdpZ9GfGiwlo0plm8LUoiDG1A/H7xE8ESFVBO/2O41AC/SA4VdnRCjK/58
	 5onakYoXXo6B7UxLYblq00m8kQrx+wy8rxaRrI7BH2/EIsPY+krA5PrZMhMN7Sin9CyjE
	 D7ny092vnnw9BF8kiW++C569zheRO/W2IJfxFSzMRvajqTjtnvX/9vkE7OKvvhejYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=efo+aHV7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0d+cYQJN;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC78B606A335
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 18:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC78B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=efo+aHV7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0d+cYQJN
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 475A5EC0480
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 13:15:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:15:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1796667306; x=1796753706; bh=Ox
	wwvMH5pconr/0JwZabKuJQNtSs2mDkRObtpyiPIgc=; b=efo+aHV7BFFPx1WvrD
	m6uYQB43LU7vDuiiUjNW93+lK7ySbJoW10pIfGPdpkIJ2Nm08Z6hSm3eYVlq30eE
	AJhDGYwpcPjzNA3mPBDrtNpkrb1CftsjJz8XhwddpicNYmdNZOboCqEFBJ1lUYIf
	9LjzEgL6200B3Jn9giHhbcs/ATCSNtFZqTtc8n1vIxdnaTvklFvuG5/qQJVD4Mit
	yCCnULGPjYZgmLdJxe50Hl8MKixV+UCEIPVlU5VKnMl49Gpf6xb/2zg9CW4wYbMb
	YS/q0OD2SmAzsXIT4lIwRTNvyKv+65wfgBmpwb557TTrbh07pHPtluhKr8wEygsb
	TT4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796667306; x=1796753706; bh=OxwwvMH5pconr/0JwZabKuJQNtSs
	2mDkRObtpyiPIgc=; b=0d+cYQJN7PGQNOfl4WiNzXBaP0w2D0sA8S3Ly2NIoP04
	7Td81iXC5cBjaguzX6aY38nlJd7LkoaveAnRdq2WcHMbV7ETzELgtOJ5GtmBruCI
	zLBnbbeGzVUolPF5qAVSEcZkTjkGe1kFmwqZGvh0E/xMDXPiKx/GZEVXZD/mfBz8
	Jb8k4U8Oi1LAW1GBzkLSDg90pAKGWybA8Ozztkq9gk6x/E7ijOYSR3HjIvh+X0/F
	hou9MT8/e6wAN98uv8DaUrxdyHUzGTAO64KWd5clvEugWxTVyJhOJhhmgKC456Ba
	tScE1+ZwupxMxCyvDg3j6eicmwZFSQ1EUQ+dy6dt5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796667306; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:ldHGkYh1+e5CJXGoOkGkzJlyaHP7GyLx4A7SuNuvn8m5bLr
	GMl+2e7IFWCFfKM3rM0gKQOoogrXHrArNJrlBakiktXSg0u/AaZjC2akR79MByvf
	QMSgkJGEyit20JO9ZyhU9Or8vcMBWsH36d2L5RQIi8pH3KNp1KR+pg/jatGA9p2q
	XnUABLXjSSHuSFcluRhXAzozcZyHR78noMITxvuAjRdr10pBoj3zTf9Bwyy8FK2i
	whkW2F/4zz1y/DqgxUMm5ymTygP77JRpKXbGOVAQRXy1BXobCQtPeVGMOoOjMN3g
	VCv+CzhGiAZz1Qlm7QLkKbeUCtE8W35CI/tlfyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:AP4IGQW2GcBFt7DAQVGjjx4T9C75szrMCtOJAOpGTaQ=:48Jq04K7DB//jK79qb1Lz7tKaxnc/eBy7jiQ1aaOkeA=;
X-ME-Sender: <xms:qfcWa8qh8-m_LRTaJ45gMjI4Gr8tYCQXQ683zc1IT3cEWh4Pzowzog>
    <xme:qfcWa-pcB7Oc90dLXDObqfxPV31ORy0NihIE2XBLEooemdS1BDxGPB2Z-ZeFj-yuT
    IBg-SIxX-fETBHwEjFXQrjSKUv0o3WvKFsKxCXh_tnFn4cPM1V4dSo>
X-ME-Received: <xmr:qfcWazYcGO5wjo2bOaF41UBLZySv-VX9PaY8CoFSx2dVF6MDl9O3FmOFcwneXV_9jbcsMqsa0rtC909PzIxzVjBdiJu2MeQ>
X-ME-Proxy-Cause: dmFkZTFxLlrzgLI6MWSH2sIKR2CwfZaMA/gj85gsboFE7o1eMd/zHRx1wQRmzKkqDxeFZA
    Ax2N8M/9awaxW+MX/ghozk2XexG3Mkt2kVxtjsvWPRFJAJ6nkU/5sz33cnN97Xotl0HWn8
    kjsrAeOuYgyjX9nU5LhC2GwbXa0K0C8sJqSqhEdo+xFehvwfSQbyErQteb8woqj4wGPfAJ
    hVPGFpe9IjPik8wodBRa81lQpTrETG0IKWwf062h2tRHmaiXzmWDQlAHuE422lzoaJOjKK
    eliRiAojUUUqs4YcrXIAtFPYk4Bte9NOmHXBKY8NRRz3lnncKiR4Ghk3kKfmjXcq+pqJUf
    MfxZPOEJDAs9hy7yg1k5NGCPUNj20FLOfCPHyU8Ym75pRN1oEzjJcab9xTZCJmuJ5tFDqL
    XFBnvIKZt/HYztv2JPDSChr5RKEraxifwYZnDVHKbFJfWTIwbH+tbyp+/wofDSiASsejMG
    BHfnU+VCkBVnRGBeah5+OCT23i8wuKBw25f07N0P6H/cojFWUxBu5oH09U8m5RO5NV+etU
    mqAaTkg7hPME/6zztnDWpEvPxroeg9MMvQ/LSyp14uVxwcYqrLDmHvmkCtJTakZWuNoXsv
    O5DMG1p4MRKZqEw9JfIyqlTYyoSdSocgR+qBLQBaDQ6LA8hOH0es0rGsJtZg
X-ME-Proxy: <xmx:qfcWa09nGBJfmpqqTmJVLqQ18zEHx4GYHjlAN8NRBIrHH0REC15HHA>
    <xmx:qfcWa5nLJucH6ORLfQOuxTzLIXG_BFcjGN6PCkPszD1xfHl-Eh8Z9w>
    <xmx:qfcWa5zbCLMW6cuSzWmzAmn2m-ifaSoIdSlEkwTXXCbtmAdjVjGovg>
    <xmx:qfcWaz7ZY2309d-0M-nQrOg_oEUno-_aNpwICmGuRdHBdeKRZnMCEw>
    <xmx:qvcWa15KSvPsHIb0CmOCzqPCuwP0wOPQhXd7JnWQimFm1M05KjZtLLEl>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:15:04 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Mon, 07 Dec 2026 19:14:48 +0100
Subject: [PATCH] media: rcar-csi2: Stop CSI-2 Rx after Tx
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-csi-stop-v1-1-1c43ffa7c612@ragnatech.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrE1Ci4WriIXWlLHQpoNIxN0Vy
 y/537tAKDIJtNkFkQ4W9mtCmWdg52GdCHlMBlWoplRFjVYYZfMBHWljnR5cpQ2kPERyfH5XXf9
 bdrOQ3d493PcDU2DiPGwAAAA=
X-Change-ID: 20261205-csi-stop-fe3bcf3af43b
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1400;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=48Jq04K7DB//jK79qb1Lz7tKaxnc/eBy7jiQ1aaOkeA=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrFvehTajYZn1vgPOH01mhmt+JecqARt28a9NbN
 ZtOqDOAEkuJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCaxb3oQAKCRAJtP95BPlN
 JLUJD/9a+OjxnZBw5omp/fsW0pWFdjiXlXiJnF4uzPCwgNy0dddjkShkScDUuuq9bJHzQQ4aT4j
 jMts+IGaaEu+ScPIGL/IAnJb96cBD8rkF5LNvkAoEpI/dlG/CyI+mv6ce5qmifC33FcxCOpjKlb
 KlC+rERIwzBeDszgnwEpKb3LuT3x8LHVjJKnWrrQqVvO7iDP1VGbIjpyirQGQa+OtqyFpqTizD/
 SjMvcVnS/3uasJ3duNrDj/NhoBpAQ+NzeiDisVQDnb18D9TEFt4FQQ9nmu+LON/4m1imQAn8LNF
 Bf7X+l3XaTJQn8dAHH6klWXm+IeD93JVIlxmNUuZy5MM6FZ2jtOm/0OMQO62YPZ7F++kE0eVFKE
 9cRIF8Q2oEcZGqrKv3BsxQzS0Hy6c/dnsl8MH1ru+sYnIFHGajmZEa2xXNX24hN1lGT8Ya37Ds4
 VR797V6GnsYQo9d1qAZIN/kyAfpRDJEFEMO11KSHsywx7flkF4ekKqMSnSvKwF9mK3W+ZlPmqti
 2AkB9HlZSgxuuwvPZGXYy05K2/92rNE9dBOr9LXbq09vvOVz8jcRWQbiFS3Y8S2aDWVZ/7Ykzte
 o/SQhzTvhAxF9za8EiFmn6lwHl7j4KK3+fY5pyDWem0isZ4rcQLT3rGudRryjuxzgI7P65hXSvj
 1uZoOKQ+gcfqPUQ==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

When stopping the video stream the datasheet states the video source
should be stopped before the CSI-2 receiver. Move the call to stop the
CSI-2 receiver after v4l2_subdev_disable_streams() which stops the video
source

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 drivers/media/platform/renesas/rcar-csi2.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-csi2.c b/drivers/media/platform/renesas/rcar-csi2.c
index 4851fe649d8a..a289b9e433e0 100644
--- a/drivers/media/platform/renesas/rcar-csi2.c
+++ b/drivers/media/platform/renesas/rcar-csi2.c
@@ -1940,14 +1940,14 @@ static int rcsi2_disable_streams(struct v4l2_subdev *sd,
 						       RCAR_CSI2_SINK,
 						       &source_streams_mask);
 
+	ret = v4l2_subdev_disable_streams(priv->remote, priv->remote_pad,
+					  sink_streams);
+	if (ret)
+		return ret;
+
 	if (priv->enabled_sink_streams_mask == sink_streams)
 		rcsi2_stop(priv);
 
-	ret = v4l2_subdev_disable_streams(priv->remote, priv->remote_pad,
-					  sink_streams);
-	if (ret)
-		return ret;
-
 	priv->enabled_sink_streams_mask &= ~sink_streams;
 
 	return 0;

---
base-commit: 52fec895d81d2b587f1b2c43e661509c1276096d
change-id: 20261205-csi-stop-fe3bcf3af43b

Best regards,
--  
Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

