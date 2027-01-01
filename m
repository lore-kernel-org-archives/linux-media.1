Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831550;
	b=PY2PlA7FVE1gCJjj0tm6nx7pt5vgD62n/CI2fCkHx8RHZkDRH/rJdMY/+eu7oxfWesWW
	 cr83L5p7l8S6ywENRBouY9cEHgZJZ3rvutCcWGYadC24oe7K4PW+pOUdXGigdjQZD2nN0
	 Sy+lhGLrcpOO2LvzUNJXU8F8di7JdtLQ8xS/WLVHv9ry6OKhWWZxikEyiPev4b3q9faeV
	 XGFFW/mbm+KfAJvb/38ZDaNlSZ5K/etDAf1FfdmBfOI5GMEFJUsocxniABZoW0QJA/Oe2
	 5Y9ZjpB7xKrtYbTzicjWot3qUCsVUez++b+viwjtEWO3S+wZE8ChaxILzSnYP/cXsNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831550;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nHchPL7eZItodEuvsekuUUn3xsmoh04/OYPSF5I2VS4=;
	b=SkJ3nQKtNWVS2jt4RLIcoTQknET+GQH3acQBStaU2UfXR4btjYOoyx5NHmhn/zsI/7UG
	 KumxCUryoP8bDU9jvyP27OgxICmbUCLEzrvcvYTEFNvc8lTrK5wLHaoxdi3M4Ova6/AHH
	 0/pZLEJU3Sph9gsiLMCm0Wfnzn/F//hQ+wDOkvvJFmTw40NXs3Km3Bc+mSpoGGGlNZ16T
	 4yl0yU83V0Dyyb+jd5fB58C1HxBuJMRbF6Vn71L/s6E7iH394ryxPg3z28g5bq306DYNb
	 VsRCVu+bhVFEB6cgCqdicP1ttxAdfQv7IJdytku4+d62i9gRAVcnyBqGql8kor+8WOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrkKdjrn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEF9606A689;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrkKdjrn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831549;
	b=MQ2je2aDR8RI9Cik6ktY6otZPx4+znXJX44NhAqFnyk3qWyIfPVTDP2jcK4ouWGGBQbC
	 441WrlJA6rLVJ4tqhuYGzGYWFB4by/pKS9V63yJ60b65EZ9d/vQVZtCQR86d8/mmP+50W
	 cu4Ys6KYMuMxftu3ZnMyOOO/yvBjVrICPemTH1FA/FI/dS8bEc8x9LndLB6+ShTlHT3Z5
	 o3sY+gsa28lS35BaUPxgSQPoBHggyOgAVky/3YmjvCT/n0K5veUaW19ePMJ/HNMkeFMOm
	 Q/4ir7ljpR9qjb39cw4uq7St+jQ6Ij7+Pth4QkK4F9zEMgerRMSo8Blx9QyYNwzsiHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831549;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nHchPL7eZItodEuvsekuUUn3xsmoh04/OYPSF5I2VS4=;
	b=DiKi7e+kcdu2lfNJbPAlmvm3xLoSLsG7QMyo0s4MRAXcrcLWwZrzS+UWTK7tDo9NsGHo
	 Ctn0oQQfluBr4+Uf7PeEkbpJ77iOxe3jksDsoBN26Ag3RuB6gYuh5lowPGhduEwRvf9KS
	 18zD/pSaJVunrc7rHXDyW8jMFLKoWEHMvd4Sm+E9Z3TNSnt0TrVkDOrF+m5qhMLLidspH
	 AFkET5ZLBSuzv2yAequTbhrLMuhtrZmdyGr39AJkVTUdmsJK/kFCgUmjx0qo05XOfWShC
	 WDIeoI9Lsw0dtzfQAKyI75Z93K5WxPbtrzIaV67wr1hCC+Z0qJtnhlqIn1X1W3z81Jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 500BC1F000C4;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831549;
	bh=nHchPL7eZItodEuvsekuUUn3xsmoh04/OYPSF5I2VS4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RrkKdjrnEO1/9NZY+ca2oJbqqdsrDekCqgXhRGwAsE9I+AlwfrhXR/68EMEOjQS64
	 LudDq7Oo7R1x/2XtlRAScxECIbj0nFHPvtEpuFfGU/n0IPirYHarCZTGxaItG7CUCS
	 Nf+TBF9TfOPnpRF4Jw7itCF7mubgUVMOfo+++ARkAbrvmt1eSABfOVF9PIR6PT4Cer
	 yGkJp++OiXxGtAN3EMIgVIsliX0y/kTuBNrwvPmjF/mhj0+qmAfKeSqNdTs7N5Uuo2
	 ygHyyeycTirMt/sYHLt4Ky2g2Si6v0P8oCfxy8C9i1LMZhjvqI+XHEC2dSGvzlPIRT
	 crdi9GFFRIPrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D47E955198;
	Fri,  1 Jan 2027 19:25:48 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Subject: [PATCH 0/3] media: venus: HFI 3xx CP IOVA, encoder buffer, and EOS
 fixes
Date: Fri, 01 Jan 2027 13:25:47 -0600
Message-Id: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz0SK0yEqV0EdTDDFDAHFBUWKc
 nfSdnzD/wWUk7DC0BVIfInKHhuw7yCsFN9sZG4GZ523aNFcHE816yKPnM3TByJCdEgeWnIkXiT
 /duPrbz2njcPn+4Bab5mHvhlwAAAA
X-Change-ID: 20270101-venus-hfi3xx-97caaa1121a7
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831547; l=2349;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=V2BrQ33e0fO68EoIyHN3a9s4TSed/n43FkSDCiuav+k=;
 b=o/aqDL7ezRDSgWD8WHqYfqNpar1l5kR/u5OCjnweoPHi/f9BdLgNj8APC4x+5zwHp9VA+1BMc
 a8euPdURLZvCv2IUQKLoyXsO/IQTuh91QGYYn1oivaEP+K3hELu3B7q
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com

This series fixes three HFI 3xx (Venus 4.4 / VIDEO.VE.4.4-00060) bugs
uncovered during bring-up on SDM630 (Motorola Moto X4,
sdm630-motorola-payton):

1. Reserve max(core->res->cp_size, VENUS_NP_RESERVE_IOVA_SIZE) on
   IS_V3() so non-pixel buffers stay outside the protected IOVA range.
2. Operate HFI 1xx/3xx encoder sessions in static capture buffer mode
   and use a no-op venc_m2m_device_run() (matching vdec.c) to avoid
   double-submitting buffers and asserting VBUF_ReleaseByPtrEx.
3. Handle untagged EOS FBD packets (packet_buffer = 0, output_tag = -1)
   in vdec_buf_done() and venc_buf_done() and queue V4L2_EVENT_EOS.

Note: These exclude HFI 3xx fixes already circulating separately (e.g.,
H.264 8x8 transform on V3, V3 stop cmd device_addr = 0, and vdec real
EOS buffer allocation).

Verification:
- Previously hardware-tested together on Motorola Moto X4 (XT1900-1,
  Venus 4.4 / VIDEO.VE.4.4-00060).
- Each split patch compiles cleanly with zero warnings (arm64) and
  passes scripts/checkpatch.pl --strict with 0 errors, 0 warnings,
  0 checks.
- Non-SDM630 Venus generations (HFI 1xx/4xx/6xx) were not
  hardware-tested.

Tool-Generated Content Disclosure:
- Tools used: Google Antigravity (patch splitting, commit messages, and
  cover letter drafting), arm64 kernel build, and scripts/checkpatch.pl
  --strict.
- Scope: Patches, commit messages, and cover letter drafted with AI
  assistance and reviewed, hardware-tested, and signed off by Edward
  Jessen.
- Not tested: Non-SDM630 Venus generations (HFI 1xx/4xx/6xx).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Edward Jessen (3):
      media: venus: core: reserve full CP IOVA region on HFI 3xx
      media: venus: venc: use static capture buffers and fix m2m double-submit
      media: venus: handle untagged EOS FBD and queue V4L2_EVENT_EOS

 drivers/media/platform/qcom/venus/core.c    |  3 ++
 drivers/media/platform/qcom/venus/helpers.c |  9 +++++
 drivers/media/platform/qcom/venus/vdec.c    | 18 +++++++++-
 drivers/media/platform/qcom/venus/venc.c    | 55 +++++++++++++++++++++++++----
 4 files changed, 78 insertions(+), 7 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-venus-hfi3xx-97caaa1121a7

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


