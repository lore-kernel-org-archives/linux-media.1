Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798859997;
	b=csyDrIR9ipGwP5vspDLdM6d4asKYcXQKTiTOFqztgjwYPcOzly/nrf4ECBiSxr6o17Vs
	 t8362G28NHsWFpWA2zosPPVp24lE7CP4G5fvn5BK6UaWyJGK5ActBtM2fwKry1H3aXbiZ
	 L0p1TZdX7hwkrc74nVhHm2A3hui64tzcEZ5tCtp/OmNpOtIrg9IAYkutVc618FN6NilZd
	 oMVdUh7qmv0EP2N2wdjqor83dMH/USIgft+zGwBsXqEZmbKEdDx4wlZP8Tp4BDwACD6kW
	 aROTDB9tMEkpTSI+bJCHR4AS6I6xaLEzwHoy7SqNRDhBN0mtpsVbLY6794Jub1MQALg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859997;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KqR5rDk2a+znpMsbN3zQFsgqZA3qWGSLMgPp+x84HVk=;
	b=GcM9faJwSMUsdlg0tbHtq8bvqvX3JFz5xqT9uqab18Bib6QO5xTox0Ay9K3jWw/wvhg4
	 v3dt1Rfjx7oj+2CxlGUGgbuJ1tUfAr+kaaIJ0xgTA4himurO+pzcPYkP6vl/jDB/4cVug
	 6mtt8unMI7fHYqOAWco2M4Qe2r4sOQM1Jjk2LiTKyB1DUjHpEbrUgWw9qujW3Y+1Z+zmJ
	 upwWKdo90w0jITvnTpvO2117oxiX0wVSmK1/bmGEvHeFcVHp4n/3TSRWiJMu3bccsJKMn
	 tw74slPnoLOkTEfTCvYb8x6uXCzH+lV0Zj1oy1MOJmFbpcNmpQL8FqC6g0lIjPLhSxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH0wzWLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEF2606A688;
	Sat,  2 Jan 2027 03:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH0wzWLb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798859997;
	b=jQKo4jPa5gyPEeAGSS53cZx1QU82m70TsXvgswPWmj4z85pdMIYMUUYjSHX/BXmWxNnz
	 QhxhoW9MP3sAWJeoJ/ASFvgcXMDM6GRlyJKnFmgbKpMHBAh6MSQlD4sapAGOGt21UIybX
	 JNmRCgqB+Wbb4dz1IaNlY/CeCVPd2qAv0crOlj31uF/5hQJvqxhZI7fzwq39lx3xT/tPf
	 OySxJ5zlq8XIAXBwUFpqXxp/oEqVILQz/ON+rOGhjzPFEI8qfIgaMEEr3DM48eTmEF3FN
	 ie4/cNBH6Q+6xgOSOdk/pXX03PQuQyRjX20dyNbcr0uUoHC38l2rKzLwt++iwrYuOBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798859997;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KqR5rDk2a+znpMsbN3zQFsgqZA3qWGSLMgPp+x84HVk=;
	b=DMp/gA1oZl5ujUhQocDEJyMj7iB6WJS2wpCzcLLXbvCyh7W5k5Wps4R3VhCeoCxwwsgC
	 e+yvFaAby/AL6PUfO/DQsJyzmRnCKogJHBp80HqySUfJ4c79hBMpd9BL2N/VFYt7Vd9NP
	 sinnq0zq3oLqEnsJnuHaFLRtl+TR7XTd3VR+KENi9HvT53p5kKsQXmRCW8/YCPR3FRbzT
	 rPaaxO49VGxpREPu8XDzu/D4GHdxpOd0AxSpluD3Kkj47L8fyHN4TyJGIgwAKIoTaXl+L
	 xSN/19zaA2y4Zyu8oWZ0gQKomMwMn/tO0DBovaTaBHZr4SMW/cIIGfO+85z3W/MgpZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7C2D1F000CA;
	Sat,  2 Jan 2027 03:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798859997;
	bh=KqR5rDk2a+znpMsbN3zQFsgqZA3qWGSLMgPp+x84HVk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hH0wzWLbDnp8foasX4iC6vhA4+hoEgECsJjL1Z+S7huV1s1TcbLj6eG81AMgwgeYD
	 soUYfQ8JVEcZV/HOPAyFWhpxz+9LUEn7Sl1JuouVe8VNJ59gGlqIzWEZYqmBUPBuSs
	 ENaCIJyn2Yadu9WnjjU1H29VWaMd8/tBTrd4Up+gO7fYaJRQhgS4t+cWDMgYbGAxdD
	 /9OIDbFEUD92ByFlN+mza5CROGSPjMQE4W7dsjJh3gHTFMV2gJy1sDtkofFp83EN2U
	 I7tyzmKuRM8EaZeiahV062JM2hsPn7lL4fWJJB8f8PjtCFhL/VRxA0+JRqfbBvCJyB
	 7sbxuvmISf2xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E31159401;
	Sat,  2 Jan 2027 03:19:56 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 21:19:55 -0600
Subject: [PATCH v2 1/3] media: venus: core: reserve full CP IOVA region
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
Message-Id: <20270101-venus-hfi3xx-v2-1-1e6b1c03d339@gmail.com>
References: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.varbanov@linaro.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798859994; l=1631;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=gsmNQamSSZggi7SvxxrOTp69zgV/nfbF1xIM2+YqOHE=;
 b=/IICnvPterjX50ak5Wq//H7nfqh2dCvp6YlRwkeJEpENbHMKJwLEIaqeO2OcYamv1fjrjMCnS
 Su1lyM6pXdbCImnSxYuA4iVxBLU3b0a9McZDddy+WAVAg8upB5yGesZ
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

core->res->cp_size exceeds VENUS_NP_RESERVE_IOVA_SIZE (0x25800000) on
both HFI 3xx (sdm660_res: 0x79000000) and HFI 4xx (sdm845_res_v2,
sc7180_res, and qcm2290_res: 0x70800000). Because venus_boot() protects
cp_size via qcom_scm_mem_protect_video_var() across all HFI versions
when core->use_tz and res->cp_size are set, leaving the upper part of
cp_size unreserved allows non-pixel DMA allocations to land in the
TrustZone-protected range and trigger SMMU faults.

Reserve max_t(unsigned long, core->res->cp_size,
VENUS_NP_RESERVE_IOVA_SIZE) unconditionally so all affected HFI 3xx and
HFI 4xx platforms stay protected. Resource tables with cp_size equal to
0 or VENUS_NP_RESERVE_IOVA_SIZE are unchanged.

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060).

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746d1d..e398fef96ab2 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -473,7 +473,8 @@ static int venus_probe(struct platform_device *pdev)
 	}
 
 	ret = venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESERVE_IOVA_START,
-					VENUS_NP_RESERVE_IOVA_SIZE);
+					max_t(unsigned long, core->res->cp_size,
+					      VENUS_NP_RESERVE_IOVA_SIZE));
 	if (ret)
 		goto err_core_put;
 

-- 
2.53.0


