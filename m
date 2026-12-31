Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740962;
	b=PghFcwJEZtkW6KlyspP19/aQSiL8Yt2xsk7tfFVAPO7r0ZR6yLQlRWuVQGicDFKqIkYg
	 BSGQZiAmQBmhyo8JhRvMRmOYp+fbTjQIbiOX2Q73zFp4wJJz/YbzauR0wit/CHfSqOP/r
	 lERYEcWUL0lIvJp2pdgnoFMUyhvP6DltTqqDFDcIoosZZzTD3N8xMh+/u83FbWjfx7FmS
	 8st+ERuUaP8G3GY/Fcgtxd0I0aIuyAMoikjw22IKWbllxttr5sgbREnAYVIYhF90mImt5
	 830c+ETgeFcmQ6z6HFoTFdjxBQIMhXqgsBAIpTmZuEKoxA4Z48f2PU41oq4zry0CtcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740962;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=1CXT6kw9y3WTh5EZ7AGbUyzczxOCPBsQPrKCGWEJyTQ=;
	b=hwDJH/wA4nexkZWKqRYIO+S91sNf8XyQv46LjfGduTfujGZ7R6NRnjsEkvUTEXiB+yif
	 6mrN3+o7gPznKbIYda/cDszuGs0UYW3RuC7wT90k7Sl4DM2uCsA2mStI6i4JvtCBn+Lph
	 AKzM2cKkqSTaFlfrlDLdqeH9YGQiN0ZTTStCDjl0OcXU/fBlCtAIVBiye06z7lNRbAirg
	 PrSvF6oP/Rb150MV0bNvN7M/MpLbj7Yf0Neh8slCXWUp5vWoOPcA+gcwtLOouB6aBgp7x
	 WbR3/avOwe/xn/UB+OT+Bv5G+GzAcRiq8Zi6lDQlLEnA+EkbNfK3G7V+mnmB4QUPjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=jhPZrWaP;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=DLQZaGn9;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F27D606A31F;
	Thu, 31 Dec 2026 18:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F27D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=jhPZrWaP;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=DLQZaGn9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798740960;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=do6WWgN8h+ZLvmgl1Jgd8M34sVS//w/UUu4oISXp8bk=;
	b=jhPZrWaPP3xRvC8jA19qz9SeHpz/VxlGwqHcdSpaaIc+wWiZQBE8Ial2E3rVQCtq
	ES85QHxdOyswzIpQyYz0nZHAi6B5o9wihfV4oG7+UfPQ/YOPd18G4qSfJXI/nFF2CEH
	gLoMuFpS2vq+sduAKCqfjl5vfUb9kckO4BQUM8LA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798740960;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=do6WWgN8h+ZLvmgl1Jgd8M34sVS//w/UUu4oISXp8bk=;
	b=DLQZaGn9m8oa32PucKYgYH+/KMpPGGss6vCnGbZqCnbgdghnXrKNhAZNSIAPr54g
	w7BrYqzgFnTCCn2N8TZiBgBMJTKUiYohTGEKzunLcls4l2re45nOiybTUQkqBQQIRK3
	0rB7jh20Sg+ItacOBPll674yjGKTO95idHclsDDA=
In-Reply-To:
 <20261005-linux-mainline-7-2-sm8650-hdk-rfc-0-v1-0-ed985aefd611@kernel.org>
References:
 <20261005-linux-mainline-7-2-sm8650-hdk-rfc-0-v1-0-ed985aefd611@kernel.org>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, wenmeng.liu@oss.qualcomm.com, 
	william.bright@imd-tec.com, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/4] media: qcom: camss: Add NV12 capture on X1E80100
Message-ID: <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 18:16:00 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.31-23.251.234.57

Hi Bryan,

I tested the full-resolution PIX path on a Surface Laptop 7
(X1P64100) with an OV02C10 sensor. This series builds on your
SM8650 ISP RFC [1]. It adds one NV12 node per full IFE680 on the
X1E80100 platform and keeps the fourth RDI on the Lite instances.

Patch 1 fixes a completion mapping issue I found along the way.
Stopping PIX can remove the mappings for RDI0 and RDI1 because
the write master numbers differ from the completion port.

On the laptop I captured 180 consecutive 1928x1092 NV12 frames at
29.94 fps through CSID0 and IFE0, with a 1936-byte stride and one
memory plane. The IFE880 white balance settings initially gave me
black frames. Setting the IFE680 gain field at bit 17 in patch 3
restored the image.

I ran this test on a local integration kernel with =
board and PHY
changes and frame mode for the separate IR RDI path. I =
haven't
tested concurrent RGB and IR capture with this series. I also
built the RFC on arm64 with W=3D1 and used a register model to test
buffer layout, simultaneous completions and late interrupts.

Would you prefer to describe the IFE680 stages using William's
per-version approach [2]? Wenmeng's Gen3 series [3] also changes
the RDI backend. Which base should I use for the next revision?

The RFC base was v7.2-rc1 with [1], Loic's size fixes [4], commits
9f90b69f3f55, b54a4c8ebf61 and fc02156a3efb, and [5], in that order.
I adapted the contiguous DMA change to keep the metadata queues on
vmalloc.

[1] https://lore.kernel.org/all/20261005-linux-mainline-7-2-sm8650-hdk-rfc=
-0-v1-0-ed985aefd611@kernel.org/
[2] https://lore.kernel.=
org/all/20261013-sm8550-camss-ife-v1-2-d50de00077b7@imd-tec.com/
[3] https://lore.kernel.org/all/20261203-camss-vfe-v1-0-d306e66476d4@oss.=
qualcomm.com/
[4] https://lore.kernel.org/all/20261222-fix-camss-height-cla=
mping-v2-0-0cf6d4c118f2@oss.qualcomm.com/
[5] https://lore.kernel.=
org/all/20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com/

Thanks,
Jizhou

Jizhou Tong (4):
  media: qcom: camss: Release VFE =
completion mappings by owner
  media: qcom: camss: Route CSID680 PIX =
completions through IPP
  media: qcom: camss: Drive VFE680 through output =
descriptors
  media: qcom: camss: Enable full-resolution NV12 on X1E80100

 .../platform/qcom/camss/camss-csid-680.c      | 140 ++++++++++++++----
 .../media/platform/qcom/camss/camss-csid.h    |   2 +
 .../media/platform/qcom/camss/camss-vfe-680.c | 138 +++++++++++------
 .../platform/qcom/camss/camss-vfe-880-pp.c    |  31 +++-
 .../platform/qcom/camss/camss-vfe-880-pp.h    |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.c |  91 +++++++++---
 .../media/platform/qcom/camss/camss-video.c   |  55 +++++++
 .../media/platform/qcom/camss/camss-video.h   |  10 ++
 drivers/media/platform/qcom/camss/camss.c     |  12 +-
 9 files changed, 374 insertions(+), 106 deletions(-)

