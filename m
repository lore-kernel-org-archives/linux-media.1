Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864035;
	b=lM789PdUOPKcGjZyPcLVwyOXXNYjEW1/bcR5ph7OVtaMiNSwVtSS6UwmRTYv+XU2Wue1
	 BHVyRgyhBlLMJbtMrBXwJNA8N/EPtNyLPzLEfgyglWx26n1haDWe11FGnPAidVNo2Rkdy
	 6F0kEiBBlLWmtdbjINQo49PL/Nrt+6zeVHvvkA3JsGYTHZ1ImLylQQ7TgE6ZrQOpP7c7j
	 wao14A1g7BHvKTu8NdbmTPdItHBTIqpbP72MLtaeWFWV4MJ/FIck35jEXRT5LYiRnosng
	 L0DKkGNxqthdfF67v2wfLwy8m21t4ZibsQaKxV1tkPt8ydZWSq606mh6AF9ORrXvIgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864035;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	b=mM7SbJmGR+qwcTStx+ZCNh5hQggtE+tx/RW67uwKQE2wooi8iL6qFppF9AkwT5aR1kdI
	 Oh5YGd4nhV3aNinhIjKcvZI1DI5kT3r3SS3Sk5TfnMSpdC4aOqkOAtAT2xF8tDTd13I9C
	 /1CV2lo/CrmbS597XqNU3tbuwnaET50s64JRCtSDC9YSqbIWgJ3EgeJX5sFooH4+eSPE9
	 IA1tdzDJJMRNEjH/yYdlhtongv3Dxhf63UoZTZ4yWJ70K3Ew9gzuKA/GPqyFuCj07Zj/J
	 raKau7a1iabyl1CJWNtUm+Bs3vNCntb9a8TkIPZXQnNp3+sDvGFc4sHFH7bWq+Jsn9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbiDc33F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BA3606A683;
	Sat,  2 Jan 2027 04:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbiDc33F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864034;
	b=HRFL6LTDJ3IRGRe1tSC0721n1Pa0I3f4cAocb3XXSpDttRmZdFAiL1h2P8g8d1Z/y153
	 32hZCOSNuVThz2htwJM3ZFeMmfhgue1mwH2pJjPhM97Y0yY5f/7h5+e6I27LahyXlV6qp
	 Dg1u0Q5MXQyR9/uIOfxEO25ZVoEFypWdiNImIpN8ECsKRiNE3rA46Wm9iHzF05OECBEZ8
	 JoN2IPR5Apg8qq9/+BuyN5gWUrJFNQA25k8yH6ajCsUJyDlTCiknVKu4jtEGZMGdp8V8y
	 bhdwT4WD+Rv+wB2fyWVQS7FesWHDiq5okgwLMEQCVKvzukcieEKLH1wFlxVgPaQF2Lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	b=T8rn+mX/DNsJNNjfvBa3nVct0FXv/Di5UqkGFVaLtAVrQizcv/JTwqt7Wqu1HO7AZFJr
	 NWy3OywIJeZBoiGgxcmNQlH/DlZv/wvTOSaxDeXmoUqxq0iRgTmGxY6vUeOR7neTfGo2h
	 ke6KQxexxnyALEg6H6qLEes9IpRI+A/redSi6FFgEeDVTA3HXgcOctldmyRKfnh8hG3tJ
	 OTlCPREcQkrvBAWKrDUvM+EnHXGZu+DB3gl2tWRJxHky69XOr27vKCM62sIlZwMKBuwjf
	 2pyDPAJhfpp10os8rGpX5BlIzvFbVJ+YuxrG9TTUZHoQf8hXPqim8KKinXZcGZnrE1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 578681F000D0;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864034;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GbiDc33FjJ9zUclS2Z1NEa9LJgncSj9FxPguD73YIRRdJOjxx9Azrm5ibAMYg6QK+
	 r35/LGx4ZkPbqrVorS3voUBn/mU9x/Dd25ALUyQ2ER1WwalImoYTLIV/0eq9hfPSa+
	 T4lK0jzsgfKws1tR1ps7AqAio5JtbNBt3IIiv4sGdgAor24jKKKrekwU9qqaeRIHbv
	 s7cDrNT4OkgN50EJECYow/wzWF/NfHuue9YqaqjuRDASY16kT0EMvLysTiwjKVqjtO
	 O6CyEtKFKuXXmP7zP5QLGr+3tdnGV7gQYWmJXyFWaOO4fZkHNjj2gDxYXcY8hdqx4x
	 2fn3w+zSD6d9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D563C59432;
	Sat,  2 Jan 2027 04:27:13 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:27:13 -0600
Subject: [PATCH v3 1/4] media: venus: core: reserve full CP IOVA region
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
Message-Id: <20270101-venus-hfi3xx-v3-1-723af9df0770@gmail.com>
References: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864032; l=2373;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=FmO4if5K8+0AJZns6iWYj7SQj81F7Fu6nf1wULKa+hE=;
 b=hIzYUENlFIMpEHMtjFUYBS12zQiaFKsqW1QhFpy9X4KuzcijBd8vxI5As+HMp3rq5Tc4277F8
 33K8UVMB7PSDZ+nAOlcAubVsxTE2tSRtPqL/hd+Z/jAydrCMLBmtMe9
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
cp_size via qcom_scm_mem_protect_video_var() when core->use_tz and
res->cp_size are set, leaving the upper part of cp_size unreserved
allows non-pixel DMA allocations to land in the TrustZone-protected
range and trigger SMMU faults.

Reserve max_t(unsigned long, core->res->cp_size,
VENUS_NP_RESERVE_IOVA_SIZE) only when no video-firmware child node is
present (matching venus_firmware_init(), which sets core->use_tz in that
case). Non-TZ platforms such as sc7180-trogdor keep the existing
VENUS_NP_RESERVE_IOVA_SIZE reservation without losing 1200 MiB of
usable IOVA space. Resource tables with cp_size equal to 0 or
VENUS_NP_RESERVE_IOVA_SIZE are unchanged.

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060).

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746d1d..8b748d923197 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -430,7 +430,9 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 
 static int venus_probe(struct platform_device *pdev)
 {
+	unsigned long iova_size = VENUS_NP_RESERVE_IOVA_SIZE;
 	struct device *dev = &pdev->dev;
+	struct device_node *fw_np;
 	struct venus_core *core;
 	int ret;
 
@@ -472,8 +474,14 @@ static int venus_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	ret = venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESERVE_IOVA_START,
-					VENUS_NP_RESERVE_IOVA_SIZE);
+	fw_np = of_get_child_by_name(dev->of_node, "video-firmware");
+	if (!fw_np)
+		iova_size = max_t(unsigned long, core->res->cp_size,
+				  VENUS_NP_RESERVE_IOVA_SIZE);
+	of_node_put(fw_np);
+
+	ret = venus_reserve_iova_region(dev, &core->iova_state,
+					VENUS_NP_RESERVE_IOVA_START, iova_size);
 	if (ret)
 		goto err_core_put;
 

-- 
2.53.0


