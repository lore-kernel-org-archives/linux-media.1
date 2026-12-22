Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922013;
	b=HDP+eeSPFPwmVShkwGdtWATtHjvpa3YOu45hQY5ttwYRkto2EzOr19o8bPkEmt7kV4LE
	 gfKhiNsP04EzbX31QcDCa3yXOtDnws0WFShYDnlKID2EZFpzZhCTPibbSRHTRM+LCSVQX
	 za8KD1HjcWJY5xxkRcQQKwsrksUiMoP1SURYCcFTi2c48NBHqbXeSHqU0jRr+t6ZHQ3M7
	 tHBRkASpBdWSAe8piI+s9wgfYdnTiU4Cg5zVtIozlooiQDttShLWyK7MWJqCeOpXzdNO8
	 JHi28P0nGVlU3wOaiI9b2K5jpP/NnzzrJanyCGRLK5etUFESqFD5pNWfrP43hUMB8yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922013;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=W9UrLbs1fa08X6NPt96Y2eJI5/WOSoG7F6Ev+NE27hI=;
	b=mhBf3ZLTE68aCG8yTA91WmFJ+dV9ylMjrb4bWEkxQJT005zcNOWN64hfD4uhTuzISAs8
	 mVEDztJ6iqs6PEzJIs2+BT+lm/qf5uKS9FP/RqG4GsE30RVYk29if7MJUjonJcad940Jv
	 fSOAjewXerFkm/akW77MDVQJCEab+xWQHPV/B7TWHrgB/WqMqRX30qZMgx4vWoMtDqcqG
	 Wp+ddOcir8VeLS2eMtGZSGYPQ1RVpvulRx8nD4L8gjSCwFvSUPCw08t/cUSplwbLEa+/S
	 e6d0DoIWXSkms18qa1wzKhclSU5BxbknbMLQYoiIfehVStjYKfDVkqiYDQl7QqGTS1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrfpqjDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF782606A333;
	Tue, 22 Dec 2026 06:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrfpqjDv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797922013;
	b=gbfe7BxTm6c6Kzs4e5n+eDQQZG0LIkrE2ilUt0mCDAw15pw+mQ3kpLbHoOvepPNk5ER8
	 fkZNY0sKgFHBVCIK4+4MAwCCjxzxpY+STEQE9yp69EbcaMj3yoPpdBrGxsAX1P01jY0Mg
	 ypaOIzE+T6s1nZx0ejJzs85srngtggDIz7sH27+49t9JegpBnb1F2u9n4iYGcz7hihV6y
	 Jtjpu4Y13KT3oXYMZQgQLtZV8Ht0seaNx63AI0lA5+ALufny1ojWvpNcXcDZlXoWsq5Ns
	 M2lEKTfMuzSCBSYja7LUGeR5tQmzfs/IQgIsuLNJeCbJ3hA1RkalOBxarRB5BvvpJ2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797922013;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=W9UrLbs1fa08X6NPt96Y2eJI5/WOSoG7F6Ev+NE27hI=;
	b=NZ8NPtJM/Sd+B0pRlWL3i0IgbgL9BIM/LMjN8LJZ2bjZB1sYj1C2WmexHk3pimVxSOjW
	 QLIa4zRuPtCo06lNrawTO+v65JcDuyZ0ZalmvmrIMs4/WBkg64H3ry4fK9Cze4vnlbFh6
	 YOX2qi5NBnhE4SQ37UGeHTw8VE0j41uXeUUjgQoe8DABcwXkumB2LJj+YsfUfzA/aC8Pq
	 AGptaq5R4F7rn4ioLIvbhHx4bY4l+pyat8yDgk0IaAsJG1EFtRMLbodiLf5mQ96yDg/vu
	 5G9JbgKfRvFsIhQPhZc+T14xqUY1gKY+SrK2wpMj/GCTqjOHP7kdl0lVvo0tctdAGYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0E001F000D9;
	Tue, 22 Dec 2026 06:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922013;
	bh=W9UrLbs1fa08X6NPt96Y2eJI5/WOSoG7F6Ev+NE27hI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CrfpqjDvoKvtNf50zBHG1nhnlg2odqx3Zg+vPadVApvpKw3biyeIdXtW2VjhVSKJb
	 yAR4DzA81UFAu5+krJWxK6wbKo9LMBnDMVaXc6Av+xPwT7jPx0tjPitR/m77vlemXL
	 PO3VWZQU9zF5MZ1qdgq3bHnH4rB8UzVtTwfqWCWVxtoRrCVu92oDWCY60ZjS/l/5Qh
	 RCkvL9eQzIG1DHY5g/dxxAshzNtXEj9tBylnaY1bINPN17xTy0KF4EuCHrYGKMtmrJ
	 oafl7ytNye/W1mlmPc9IYdrLujtfnWHIMm/cqOijJ7Mfqq6uU4syze9POv0qQ7XuTu
	 4mLXW/FeLN0nQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F348D56667;
	Tue, 22 Dec 2026 06:46:51 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/3] media: venus: add support for Qualcomm MSM8937
Date: Tue, 22 Dec 2026 07:46:49 +0100
Message-Id: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0JmbSOtUsGrGBfTMsCYtJgOEBPC3
 W11+X7+ezsIJSaBe7VDoo2F55hBnyrwE8aRFPeZwdTGamO0clcVJLTd5aY2iquoxmJbd421OPS
 QtXeigT+/5OP5Z1ndi/xSOuXhUEi5hNFPZZoTjxzPAWWhBMfxBWmhdsKUAAAA
X-Change-ID: 20261221-b4-msm8937-venus-56a809566afd
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922010; l=2109;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=x0hf0UNjHuBwwDFGqbP/LmInASGgxuapzy/zEbN3cco=;
 b=ROtroDZ1mcQqYBVRVUNlmeZ26qe92JNJBETyU1H55H91vJWxGn/3ae8ZE7QNv6eIqw/uRwv0n
 wnhCpWvGcamCjq3eeX7nF5Guze+vOYENi7Z1ySSmexi5R2cD3WkZlxv
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds Venus hardware video encode and decode support for
Qualcomm MSM8937:

1. Document the qcom,msm8937-venus devicetree binding schema.
2. Add MSM8937 frequency, bandwidth, and resource tables using
   HFI_VERSION_3XX and the default qcom/venus-3.0/venus.mbn firmware
   in the venus driver.
3. Add the disabled-by-default video-codec@1d00000 node and OPP table
   to msm8937.dtsi, and switch iommu-ctx@16000 (VENUS_NS) to
   qcom,msm-iommu-v1-sec so qcom_iommu_sec_ptbl_init() runs before
   PAS authentication.

Runtime dependency: this series depends at runtime on the separate
gcc-msm8917 clock fix series (clk: qcom: gcc-msm8917: fix Venus
vcodec0 clock configuration) authored by Barnabás Czémán, which fixes
the vcodec0_clk_src parent map and marks gcc_venus0_core0_vcodec0_clk
with BRANCH_HALT_SKIP:

https://patch.msgid.link/20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me

Tested on Motorola Moto G5S (motorola-montana, MSM8937) running Linux
7.4.0 with the separate gcc-msm8917 clock fixes applied:
- Default qcom/venus-3.0/venus.mbn firmware and 4 MiB venus_mem region
  initialized cleanly with iommu sec page table size 135168.
- /dev/video0 (encoder) and /dev/video1 (decoder) registered cleanly
  with unpatched mainline hfi_parser.c.
- mpv --hwdec=v4l2m2m-copy decoded 720p30 H.264 cleanly to EOF with
  zero Venus, HFI, or IOMMU errors in dmesg.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (3):
      dt-bindings: media: qcom: Document MSM8937 Venus
      media: venus: add MSM8937 resources
      arm64: dts: qcom: msm8937: add Venus video codec node

 .../bindings/media/qcom,msm8937-venus.yaml         | 101 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/msm8937.dtsi              |  49 +++++++++-
 drivers/media/platform/qcom/venus/core.c           |  49 ++++++++++
 3 files changed, 198 insertions(+), 1 deletion(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261221-b4-msm8937-venus-56a809566afd

Best regards,
--  
Devon Openheim <devopenm@proton.me>


