Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669931;
	b=j+o7FR49kaYUHlEghpgnmo0ueCURTCql8Shz2CIxqrTLC6nRFnoR1SiILEl48acUk41G
	 kNHAUNE911WO5EnZEIk0HK0HExl3K92o7eoNaQDqEvuq1SSZJO7W+SEsdEWxEJBvOgfag
	 0R4LVFNLsF3i8vKaEwviyMhmZjnqQziZLkpCslsn144MWmjGOlgVjuwm+47FkZlvsHZSi
	 G4GDbn3pHthkCFG1mCKDPMQQF31INpTVennSisZxwGW7rFKZLFamnIL6sTbKJZ3ukpQ1I
	 tq/YNaEtoBUi9eUy3lFbjgYRdUQ/RzHtnYgPBUyGD1cTjCRUj4+ZxqDbKJxQClLZfBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669931;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=F+uusDgO0l+L+8lGe5NuT6QGoMavTQyyjdypmXiKagY=;
	b=Np5jzWc/1Pt6RdgPBqGJ4DBFLhaABw8SRX736in9atbP2jDR17nMuCSV02JBW46ABvo4
	 Q8DRRkSZ15BQmh1UGJn6gvMd5Jj35kQRs0RsZoHft2+p3Me54xTfHmuhQHmEZhyyI5ilE
	 F1EfGxca4XaUkFYB32/WUFGAtARj+ewbDpoA3ZeZAdRGRiEiS/qati+4N/BSyTOxjVarh
	 wD+u3T53vpBYoRuYK8l5lqSLuyImBBCf6nXoCehl9KMUtVWGsDDIjp4dFqxlDaWdPFd9p
	 hdukZqZpudIsjnMJ6oVxjKthMz0n9guH9tzy73IQFhgJbYLe/QsRywZCKRE5nAiYNkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHLn4sLu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987CC606A31D;
	Mon,  7 Dec 2026 18:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHLn4sLu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796669931;
	b=Gp1sGEV+5CzN2/AZTyo8NniF42TKDRcEZpFBFPIuiBfUzE69cX0bCuBYL0EJXIgYxqIv
	 Q+k6ye5gu7TlF04gObNVDSDy21wIsPc9qAWbDW/qdUCqRbHGBhj7y1Nsiyj5bnYEKoUwA
	 DhLPn0sz/kFL1+/tNHR8uQOm6khZXlTyLS0HDck9Ukwy9Tyjo+e0WQJ/mmzD3HvBOqLVI
	 uK0g4rX6FxaLIP2lpRPyzJ7k4esUSl2sTD/ZTOZZvtVaNkf69EFs/BNgDyvNq5tR5uE6A
	 5ZMGO3q1M0DF+hzF6Bk30PQpSKP/+FaEA7BHD6XfACpxtCI66Lxasy0ejTU4gTkXNhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796669931;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F+uusDgO0l+L+8lGe5NuT6QGoMavTQyyjdypmXiKagY=;
	b=AZpckZefZPgNWK1sDtNAeKgI1LGuMtXmqvfUFrQvwyMvBsukNxjv9X61FmVtiBntn3SY
	 KR2oSYMP3Z+yFcsqvDDU/Ak/QRmsSqYYsxysN5WLMPXw0p+dXvjnq8NxSqMe31PRsEdWG
	 pfqCecovJsfUtPH/qM0fD2yyBRHBkbMdoz0LsI5ctr6NaqnYoUDtUoawMhj5HzAr3FfL4
	 CRBm2j02yiPRON5+Z+wla281UkNKgTei8qYF1kU5dE232YA1fo1BsRlk4IkRtlRnNTHny
	 3OYQWkXyuY5sY8WrBa95zAFAcqc6JVyMUR3EtVbGK7wDqTw8v7PIaSW5Hhi09z/jfRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90A491F00936;
	Mon,  7 Dec 2026 18:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669931;
	bh=F+uusDgO0l+L+8lGe5NuT6QGoMavTQyyjdypmXiKagY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bHLn4sLu/tpnyR/wLuK0myguhRIYBziNEHWlKF3KtExOUw/+0aAPeGi7Zoq3o5YWd
	 QI+EevOVkX7iOTCRZR35e2FrXfXUqp04zQZFAqO4FkSdTAxhtZcX1mTbnWIcpQGisS
	 5FdCdOIL6qrFrC+08s31kLs2xSrtbpl4OZXVolIubtNob9nk/68H3t3blE0Iao4cFb
	 /5q48p/z9fMUqPaueLDncgdJl0yQtrmmCt83OMz7pcvNHR11VoCDMNr3uAIMev5v/l
	 6p4bfQj9odcthbfut0InIgfZ3D+y00EtCY14eJKxBXuuN9Ztok6sZJYU4Uvv7lKoW5
	 fJXIXxhNlm0vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0A0850E90;
	Mon,  7 Dec 2026 18:58:49 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH 0/3] media: qcom: iris: add Iris 1 (VPU 1.0) and
 SM8150/SC8180X support
Date: Mon, 07 Dec 2026 19:58:46 +0100
Message-Id: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ5DQBCA4VeROZtkdokuryIOrFEjQbvTikS8u
 20dv8P/H6AchBWq5IDAm6isS4RJE/BjuzwZpY8GS7Ywlh749uuMEkRRvTOOdsypLPqMS3J5C7F
 7BR5k/z/r5rZ+u4n95zeC87wAF2nY3HUAAAA=
X-Change-ID: 20261207-qcom-iris-sc8180x-4096d3e9084a
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796669928; l=2846;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=0rrVCZ8TZgf1LzzGyyOxt0ZerU08nWUXYsJPT0/8lXI=;
 b=1UdbM1uXBwmmwhAZ0O1YmIc0oVA4c+UBAZw2L1RsK/HUIoG7lHKgHlDT9sIN8HVgljWhYtZbq
 wfazAqFSJctBmr9Qnni09gY5KJn0oSMLvYH7TsqlGejR8Gpblr+Uw9q
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

This series adds mainline qcom-iris support for Qualcomm Iris 1 (VPU 1.0,
HW_VERSION 0x5010002f) found on SM8150 and SC8180X SoCs, along with its
Devicetree binding schema and the SC8180X SoC video-codec node:

1. dt-bindings: media: qcom,sm8150-iris: document SM8150 and SC8180X Iris VPU
   Documents "qcom,sm8150-iris" and "qcom,sc8180x-iris" (with fallback to
   "qcom,sm8150-iris"), covering the ARM9 controller AXI/AHB clocks
   (GCC_VIDEO_AXIC_CLK, VIDEO_CC_IRIS_AHB_CLK, VIDEO_CC_MVSC_CORE_CLK),
   MVS0 video codec slice (GCC_VIDEO_AXI0_CLK, VIDEO_CC_MVS0_CORE_CLK),
   three BCR resets, VENUS/VCODEC0 GDSCs, and MX/MMCX OPP domains.

2. media: qcom: iris: add Iris 1 (VPU 1.0) hardware and SM8150/SC8180X support
   Extends struct vpu_ops with optional boot_firmware, raise_interrupt,
   clear_interrupt, and prepare_pc callbacks so pre-VPU2 register layouts
   do not affect VPU2/VPU3/VPU4 code paths, and adds iris_vpu1_ops +
   sm8150_data (2 VPP pipes, H.264/HEVC/VP9 up to 8192x8192 / 138240 MBPF /
   3888000 MBPS, HFI Gen1 with firmware-queried internal buffer sizes).

3. arm64: dts: qcom: sc8180x: add Iris video codec node
   Adds the disabled iris: video-codec@aa00000 node and 200..533 MHz OPP
   table to sc8180x.dtsi so board device trees can supply their
   board-specific PIL memory-region and signed firmware-name.

Note for maintainers: Patch 3 touches arch/arm64/boot/dts/qcom/sc8180x.dtsi
and can be picked up separately via the Qualcomm arm64 DT tree once the
binding in Patch 1 is accepted.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Robert Ijtsma (3):
      dt-bindings: media: qcom,sm8150-iris: document SM8150 and SC8180X Iris VPU
      media: qcom: iris: add Iris 1 (VPU 1.0) hardware and SM8150/SC8180X support
      arm64: dts: qcom: sc8180x: add Iris video codec node

 .../bindings/media/qcom,sm8150-iris.yaml           | 179 +++++++++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |  86 ++++++
 drivers/media/platform/qcom/iris/Makefile          |   2 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  27 ++
 .../platform/qcom/iris/iris_platform_common.h      |   2 +
 .../media/platform/qcom/iris/iris_platform_vpu1.c  | 117 ++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/iris/iris_vpu1.c       | 328 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |   5 +
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |   1 +
 drivers/media/platform/qcom/iris/iris_vpu_common.c |  21 ++
 drivers/media/platform/qcom/iris/iris_vpu_common.h |   5 +
 12 files changed, 777 insertions(+)
---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261207-qcom-iris-sc8180x-4096d3e9084a

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


