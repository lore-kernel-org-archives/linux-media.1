Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593250;
	b=TNTlCozCwKfQuI8IzMb4c0IBhj0WnXkv2gYfbCLN3sHsP81JcBBfN4alfNzq/e3ODsNU
	 y6K5SU8UkNuvYAzVzOeJy6jc0AWX9aPouHBNtB1QIDaJdAH1me/glM2zmi3M+Vzw831vx
	 CypjB3X4tZmdYKch9keIp90Yk20CAP6o31zdG+a79JwXSfgVbkrIyYprHKlk4b3cx26PV
	 dkQmNcwBTiX83PLFAunxE/772uc7/7Bwuv5JQ9Jro7klIfXEZ8z6DTdpS8Jk2SYraQfB+
	 13acgKFS1BK49oq+HIfCaI/yi4HiXmiS5JcnC3OrFV5i76oX/jV6Me9ldUc3GEqcilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A1uP33hQ+XUNPMt+DuSKqxyakRxLVlOD2EVhbnwQipE=;
	b=hpHKctgh2odWKTjIYmIrKxYH7NKL6BCQn61+KJ6FZHc5YrQGFfeEtII3Ncyt+9LlVo6O
	 O/oYtk8OnyYA9/7iTtiqu5msh3OcNX+T0vhknztm6GIdhFzNkbZbi7IV3ulygjKzMU/Kf
	 w61x2jDuhueUSZFgoeqWgJWXEeQHxmu4D/vQehjOvVLnQXgWoZs2IidNu/chnNmdzwjCU
	 zHBavlZlZTPPQSogclYMT56AafmF+JKO6H9XMyYveSTEDblcW/bhQITw/xVoAwwvWStPj
	 D0rckzY9Cm12qgxHm4Oa99AfQLlOhmL98eW8BIP0DdDzj1WiJ4emaZthLnCze3SsiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4KqOLxT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bp4CRjP5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B1960A261E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B1960A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4KqOLxT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bp4CRjP5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qgic1841010
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A1uP33hQ+XUNPMt+DuSKqxyakRxLVlOD2EVhbnwQipE=; b=k4KqOLxTup4ts7l+
	cN28ehCWs01wfe085ypP9zPpPjDpRiMlwgBxCZEigQTbTRWHuF0Uf3PdUop1WnHr
	48T3WSajgcsF3pimArBMoQTkK7edgvm898bAGQgqiv4uarolRT5mVD7Hyx2dXSw0
	mAa/mInsU9xyw81KvulqYChVF4vSph53GtDKbbsdE6agFxNF6F9Q8k4eJHJxA796
	iYu/Q7bdnlNm9/sEhpsBbAc0Z4Mdn1mpQCvQdvzT36A9Z6cRr/W9R0DcovGyaeTx
	/vObMj05LnOlEmYysO+5bUewYkUs96Yel79pEMYzwg/M2h99+++IFtOCXdnfQecL
	8BN24w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2asu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso467632685a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593248; x=1798198048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1uP33hQ+XUNPMt+DuSKqxyakRxLVlOD2EVhbnwQipE=;
        b=bp4CRjP5Y0NrRDI5vtiLYjqTDSIHJcQsaII4/aJkCBIop8+YGiYAI6NfmPqsKcv7J6
         rzLq/ZsCaAPP7NrWKhpR8t1mgxmbgOY8is+4A6CbBGbyYOqmIllN3YFiUV9xqzbS2qex
         RC/xdnUkVs7LMyKQCUqcspo62LzL90VTquSCNLycuwSkFc5+/god94CnIblUU0CMvTrF
         ZEt8OVpBCbAcmV3RJXXfccIk3v5fD3KR2lXEODeTZ/9s78aE3McCdFVQYVsTgNjTEtiY
         zoOVyhdHQxUcVBUwnnydOQiuEIae28fuPZLKbYg5GYOA+3cd8BO6fQ3mWOLa6clPT3rj
         c0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593248; x=1798198048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1uP33hQ+XUNPMt+DuSKqxyakRxLVlOD2EVhbnwQipE=;
        b=S9m7QAP8ULE7g4x18VnQWtUmgHBDE2RomY23LsRghxdqoVSY8q3MYHrQkoBeNs4Z8K
         zqIyYM+rEYmn9MTVrQhIjLEhtzFCA5CPP5Hgfa2wJYOGsZNgQKGEFaiYTgVx2cAk4QXx
         tV4igiqZisgtoKjZNGgDeBDF2+653/QI/NCTfkytBV+okv1MbZaedxMwu89JH430z1pV
         Uk6jT1V4hd47fgC+HaxVQka3AhxfYKAjrhYxpoPFi8o7D8Jp/S/d7t9mauXXIDZW6t+K
         o9Eshnm+FwPfzDVICfgRUULAon+Xy75Ai7lDoebMfwIF2BjpD9y+0sXatA2AqdFYDEuU
         ABVg==
X-Gm-Message-State: AB4q+uEfh7X9bA3A8AjBJucRO/apxT4vv5RK+YZ2H4tzXC4R7ieeH+E1
	rjbfBbzI2AKMYREIPyMn+yUeDMlO7SPBMmmsCii/x7dfWZeVNgkA9zd9cMy44ZY5ImHcNEVKz40
	TPdT8/0pSMjMGqjV0AUNJQgtiIfZQVquWPXrB73Uh8EwTdvOeRS3ric1CIKO418yptA==
X-Gm-Gg: AZFdTZfKdexPliWaNP3lKxhQyyJjMX0URMyye5CwET8yHPfbaa3G7iHkDg/7/dVjokp
	wpA9dcwaa41AcWsQtgDQCKo8q8a98PvutUD2sJLhOe9Uaz3AQ1/9owA7nE2vdbYE9HhpDM0LJax
	ZsWRzUtFuaCGxvGFc0YSffWYoSou1wJZbMTM9PU9vweG+oDxqJ18FP4n5DPcT7DvgkYSl25xl0k
	VS7u1/V4p5MOEoz3ijbNFQ2IsL01MwDpN13V0EboAukZqXVxfWMDniN9ln4xIu1QrMtKxWHZ3ig
	KnybXaV6IhujyafDgRcb7aVuT5YNOKjv3oR5soDaq3X1WxVHhDBSJKZujglfy6v6/2/+FrZQEgj
	PS/lUymCmztZ/W3GNRol2K3SdjrAjptOa72Dr3dBFns3Xa4Fk99J91UbHDoj34L1sd5pHWGmCrs
	uS4nyKhM7VLn+LYk4c0Z0o8h/qwqYP2BLLknTqar/2/HTTKMmrskcciEuwx6DzCkM4qb2HhkGK
X-Received: by 2002:a05:620a:540a:20b0:93f:5717:e7b9 with SMTP id af79cd13be357-9504dec54f1mr237028285a.30.1797593248052;
        Fri, 18 Dec 2026 03:27:28 -0800 (PST)
X-Received: by 2002:a05:620a:540a:20b0:93f:5717:e7b9 with SMTP id af79cd13be357-9504dec54f1mr237025385a.30.1797593247395;
        Fri, 18 Dec 2026 03:27:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:52 +0200
Subject: [PATCH 11/11] DNM: media: iris: add SDM845 support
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
Message-Id: <20261218-iris-sc7180-v1-11-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5mRl9ezs+A7kd4qoCDTI+Ku1czLG7jKQrb197EL4lmc=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslGIPIEvuADZcb7CIaawyaYmLfFkWPnNQ6f3kJurpAGPrWR
 YkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJRiDAAoJEIs8ij4CKSjVWGEIAIaD
 qUoN+PLf6nngnSAkdUVhw+d4Eusr3J7zwNBkQ/q7v+hg3ZLx4OoyHXlanGp0sDkOFci3lH4Bx00
 WWIpLsw1DUoK+zQ1Fbn3IvKJzUkgP+ZwApnJlhZmDLVnw5rIaL+xTs/yGP5qi7J4q3VJOkEMi9F
 0oNC3SvvzKJkpaX+XTgbQg0+7y0Rg5Z6G2HnynqE4QWXJI/S35hSS3s1YyIZK1oi0YN/eXgGsCn
 k+bKqciQV6Q8GrXl7+n1nR9UNEQ8fHYNUKJ6t8e3U9ImDKHDnmTtr2luzYadlq991/kjxc8Eg3x
 bCABnC6EpyDgi2Ydm+RWIf0U5N7Nb3jU0hrJlFs=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2518a1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=3nhakmDXxv9TRFJSwv4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX22Ta95fMzIVv
 ZRvue9eLEbWNropgR2zqtmlpiHUIR9NTm2RPDzdqsC8z6ViWz/4LNS+YvQosgC8EFmMSCZgxLNC
 lrdKQPyCQJ2gmegMehiJv9b/1JmrGoYtc2oVl50/NmEW05NeHWXs80YQeHFM4kW1m459bmAfcyq
 yNwzs2r3EMKRvIwii3h7TserG+vw8m9x59GKBLBdDwULTY1gZgo8Wf1s2DVilK6JQE57fn9ErAf
 NSJWz+v2MkuDYrwzUzYeRzVXiXh0WOAuzldyHvcKzAKQEubnJxkL8H/R2O/O6BfqHtXlrZwmBR6
 vdMzGBLcn4c76Iys/38rNcmIFRGtzcQTRsMoVwulJaLhUIiBZ2sauV6rklOO+uW7KZ9JkpCv75I
 M+xtZlBmRD17vk0rKGULf2PjYX4I87doXa/mAA+8ZVXdeL90sW8GemcDGHkcf+tEy3UUiRS4+3n
 58IYDAwbojlBDsFDjuw==
X-Proofpoint-ORIG-GUID: GG2QlmfDiTRip-T-TmgBsvLESnFcZmAD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4x5yoHsgnH0l
 817YC+v2pmy8Ma7YqDEVuShUUYGwJBmJV79BpvUFMWysm7g5EsaNTdfJdb0kbNO4y/YV5cyQMha
 gC2xaKMLp2KoAd21zOm6T+X8J4HOKeI=
X-Proofpoint-GUID: GG2QlmfDiTRip-T-TmgBsvLESnFcZmAD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

SDM845 has the same AR50 video core as SC7180, but with two codec cores
(vcodec0 and vcodec1), each with its own power domain and clocks, so it
is still handled by the Venus driver.

Describe both codec cores in the SDM845 platform data and let the AR50
VPU ops power and switch to hardware mode every core of the platform
instead of just the first one. Both core clocks are fed from the same
source, so the OPP table of the first one sets the rate of both. The
firmware is the one used by Venus (qcom/venus-5.2/venus.mbn).

Stop the Venus driver from probing SDM845 if Iris is enabled. The older
qcom,sdm845-venus compatible has been unused since Linux 5.7, when
sdm845.dtsi switched to qcom,sdm845-venus-v2, so drop both of them.

Pick the core for each session from the load of both cores, like the
Glymur core selection does for HFI Gen2, and send it to the firmware in
the HFI 4xx video core usage property. Clock the cores for the busier
of them, as they share the clock source.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |   2 +-
 .../platform/qcom/iris/iris_platform_common.h      |   1 +
 .../platform/qcom/iris/iris_platform_vpu_ar50.c    |  69 ++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/iris/iris_vpu_ar50.c   | 105 ++++++++++++++++++++-
 drivers/media/platform/qcom/venus/core.c           |   4 +-
 6 files changed, 179 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 77e91ee28c5b..ec932874d7d2 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -818,7 +818,7 @@ static int iris_hfi_gen1_decide_core(struct iris_inst *inst, u32 plane)
 	const u32 ptype = HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE;
 	struct hfi_videocores_usage_type cu;
 
-	cu.video_core_enable_mask = HFI_CORE_ID_1;
+	cu.video_core_enable_mask = inst->core_id ?: HFI_CORE_ID_1;
 
 	return hfi_gen1_set_property(inst, ptype, &cu, sizeof(cu));
 }
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 4f04223f6625..8b3218ef2db3 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -68,6 +68,7 @@ extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
 extern const struct iris_platform_data sc7180_data;
 extern const struct iris_platform_data sc7280_data;
+extern const struct iris_platform_data sdm845_data;
 extern const struct iris_platform_data sm8250_data;
 extern const struct iris_platform_data sm8550_data;
 extern const struct iris_platform_data sm8650_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
index 62af4efd67ca..240c3efb9a45 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
@@ -19,6 +19,12 @@ static const struct iris_firmware_desc iris_venus_5_4_desc = {
 	.fwname = "qcom/venus-5.4/venus.mbn",
 };
 
+static const struct iris_firmware_desc iris_venus_5_2_desc = {
+	.firmware_data = &iris_hfi_gen1_ar50_data,
+	.get_vpu_buffer_size = iris_vpu_ar50lt_gen1_buf_size,
+	.fwname = "qcom/venus-5.2/venus.mbn",
+};
+
 static const u32 iris_fmts_ar50_dec[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
@@ -49,6 +55,29 @@ static const struct iris_power_domain_data iris_vcodec_ar50[] = {
 	},
 };
 
+static const struct iris_power_domain_data iris_vcodec_sdm845[] = {
+	{
+		.pd_names = (const char *[]) {
+			"vcodec0",
+		},
+		.pd_cnt = 1,
+		.clk_names = (const char *[]) {
+			"vcodec0_core", "vcodec0_bus",
+		},
+		.clk_cnt = 2,
+	},
+	{
+		.pd_names = (const char *[]) {
+			"vcodec1",
+		},
+		.pd_cnt = 1,
+		.clk_names = (const char *[]) {
+			"vcodec1_core", "vcodec1_bus",
+		},
+		.clk_cnt = 2,
+	},
+};
+
 static const char * const iris_opp_clk_table_ar50[] = {
 	"vcodec0_core",
 	NULL,
@@ -114,3 +143,43 @@ const struct iris_platform_data sc7180_data = {
 	.max_core_mbpf = ((4096 * 2176) / 256) * 2,
 	.max_core_mbps = ((4096 * 2176) / 256) * 30 + ((1920 * 1088) / 256) * 30,
 };
+
+static const struct icc_info sdm845_icc_table[] = {
+	{ "cpu-cfg",    1000, 1000    },
+	{ "video-mem",  1000, 5551000 },
+};
+
+static const struct bw_info sdm845_bw_table_dec[] = {
+	{ ((4096 * 2160) / 256) * 60, 3929000 },
+	{ ((4096 * 2160) / 256) * 30, 1987000 },
+	{ ((1920 * 1080) / 256) * 60, 1040000 },
+	{ ((1920 * 1080) / 256) * 30,  530000 },
+};
+
+const struct iris_platform_data sdm845_data = {
+	.firmware_desc_gen1 = &iris_venus_5_2_desc,
+	.vpu_ops = &iris_vpu_ar50_ops,
+	.icc_tbl = sdm845_icc_table,
+	.icc_tbl_size = ARRAY_SIZE(sdm845_icc_table),
+	.bw_tbl_dec = sdm845_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(sdm845_bw_table_dec),
+	.ctrl_data = &iris_ctrl_ar50,
+	.vcodec_data = iris_vcodec_sdm845,
+	.num_cores = ARRAY_SIZE(iris_vcodec_sdm845),
+	.opp_pd_tbl = sc7180_opp_pd_table,
+	.opp_pd_tbl_size = ARRAY_SIZE(sc7180_opp_pd_table),
+	.opp_clk_tbl = iris_opp_clk_table_ar50,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xe0000000 - 1,
+	.inst_iris_fmts = iris_fmts_ar50_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_ar50_dec),
+	.inst_caps = &sc7180_inst_caps,
+	.tz_cp_config_data = sc7180_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(sc7180_tz_cp_config),
+	.num_vpp_pipe = 1,
+	.wd_intr_mask = WRAPPER_INTR_STATUS_A2HWD_BMSK,
+	.icc_ib_multiplier = 1,
+	.max_session_count = 16,
+	.max_core_mbpf = ((4096 * 2176) / 256) * 2,
+	.max_core_mbps = ((4096 * 2176) / 256) * 60,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 8f6e4aea9534..92fd017dc1d9 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -557,6 +557,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,sc7280-venus",
 		.data = &sc7280_data,
 	},
+	{
+		.compatible = "qcom,sdm845-venus-v2",
+		.data = &sdm845_data,
+	},
 	{
 		.compatible = "qcom,sm8250-venus",
 		.data = &sm8250_data,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
index efa677da943a..4e47d3aed0b1 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
@@ -10,6 +10,7 @@
 
 #include "iris_core.h"
 #include "iris_instance.h"
+#include "iris_utils.h"
 #include "iris_vpu_common.h"
 
 #define CPU_CS_BASE_AR50			0xd2000
@@ -208,20 +209,59 @@ static int iris_vpu_ar50_power_off_controller(struct iris_core *core)
 	return 0;
 }
 
+static void iris_vpu_ar50_power_off_vcodec(struct iris_core *core, int core_id)
+{
+	iris_genpd_set_hwmode(&core->vcodec[core_id], false);
+	iris_disable_power_domain_and_clocks(core, &core->vcodec[core_id]);
+}
+
 static int iris_vpu_ar50_power_on_hw(struct iris_core *core)
 {
-	return iris_enable_power_domain_and_clocks(core, core->vcodec);
+	u32 num_cores = max(core->iris_platform_data->num_cores, 1);
+	int i, ret;
+
+	for (i = 0; i < num_cores; i++) {
+		ret = iris_enable_power_domain_and_clocks(core, &core->vcodec[i]);
+		if (ret)
+			goto error;
+	}
+
+	return 0;
+
+error:
+	while (--i >= 0)
+		iris_vpu_ar50_power_off_vcodec(core, i);
+
+	return ret;
 }
 
 static void iris_vpu_ar50_power_off_hw(struct iris_core *core)
 {
-	iris_genpd_set_hwmode(core->vcodec, false);
-	iris_disable_power_domain_and_clocks(core, core->vcodec);
+	u32 num_cores = max(core->iris_platform_data->num_cores, 1);
+	int i;
+
+	for (i = 0; i < num_cores; i++)
+		iris_vpu_ar50_power_off_vcodec(core, i);
 }
 
 static int iris_vpu_ar50_set_hwmode(struct iris_core *core)
 {
-	return iris_genpd_set_hwmode(core->vcodec, true);
+	u32 num_cores = max(core->iris_platform_data->num_cores, 1);
+	int i, ret;
+
+	for (i = 0; i < num_cores; i++) {
+		ret = iris_genpd_set_hwmode(&core->vcodec[i], true);
+		if (ret)
+			goto error;
+	}
+
+	return 0;
+
+error:
+	while (--i >= 0)
+		iris_genpd_set_hwmode(&core->vcodec[i], false);
+
+	return ret;
 }
 
 static void iris_vpu_ar50_start_cpu_no_tz(struct iris_core *core, size_t fw_size)
@@ -245,6 +285,61 @@ static void iris_vpu_ar50_stop_cpu_no_tz(struct iris_core *core)
 	       core->reg_base + WRAPPER_A9SS_SW_RESET_AR50);
 }
 
+static int iris_vpu_ar50_check_core_load(struct iris_inst *inst, bool mbpf)
+{
+	const struct iris_platform_data *platform_data = inst->core->iris_platform_data;
+	u32 max_load = mbpf ? platform_data->max_core_mbpf : platform_data->max_core_mbps;
+	u32 num_cores = clamp(platform_data->num_cores, 1, IRIS_VCODEC1);
+	u32 load[IRIS_VCODEC1] = { }, sessions[IRIS_VCODEC1] = { };
+	u32 new_load, id, best = 0;
+	struct iris_inst *instance;
+
+	list_for_each_entry(instance, &inst->core->instances, list) {
+		if (!instance->core_id || instance->core_id > num_cores)
+			continue;
+
+		load[instance->core_id - 1] += mbpf ? iris_get_mbpf(instance) :
+						      iris_get_mbps(instance);
+		sessions[instance->core_id - 1]++;
+	}
+
+	if (inst->core_id)
+		return load[inst->core_id - 1] <= max_load ? 0 : -ENOMEM;
+
+	new_load = mbpf ? iris_get_mbpf(inst) : iris_get_mbps(inst);
+
+	for (id = 1; id <= num_cores; id++) {
+		if (load[id - 1] + new_load > max_load ||
+		    sessions[id - 1] >= platform_data->max_session_count)
+			continue;
+
+		if (!best || load[id - 1] < load[best - 1])
+			best = id;
+	}
+
+	if (!best)
+		return -ENOMEM;
+
+	inst->core_id = best;
+
+	return 0;
+}
+
+static u64 iris_vpu_ar50_get_required_freq(struct iris_inst *inst)
+{
+	u64 freq[IRIS_VCODEC1] = { };
+	struct iris_inst *instance;
+
+	list_for_each_entry(instance, &inst->core->instances, list) {
+		if (!instance->max_input_data_size || !instance->core_id)
+			continue;
+
+		freq[instance->core_id - 1] += instance->power.min_freq;
+	}
+
+	return max(freq[0], freq[1]);
+}
+
 const struct vpu_ops iris_vpu_ar50_ops = {
 	.power_off_hw = iris_vpu_ar50_power_off_hw,
 	.power_on_hw = iris_vpu_ar50_power_on_hw,
@@ -260,4 +355,6 @@ const struct vpu_ops iris_vpu_ar50_ops = {
 	.prepare_pc = iris_vpu_ar50_prepare_pc,
 	.start_cpu_no_tz = iris_vpu_ar50_start_cpu_no_tz,
 	.stop_cpu_no_tz = iris_vpu_ar50_stop_cpu_no_tz,
+	.check_core_load = iris_vpu_ar50_check_core_load,
+	.get_required_freq = iris_vpu_ar50_get_required_freq,
 };
diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index fac5d75d5801..06565f16928d 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -926,6 +926,7 @@ static const struct venus_resources sdm660_res = {
 	.fwname = "qcom/venus-4.4/venus.mdt",
 };
 
+#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sdm845_freq_table[] = {
 	{ 3110400, 533000000 },	/* 4096x2160@90 */
 	{ 2073600, 444000000 },	/* 4096x2160@60 */
@@ -1003,6 +1004,7 @@ static const struct venus_resources sdm845_res_v2 = {
 	.dec_nodename = "video-core0",
 	.enc_nodename = "video-core1",
 };
+#endif
 
 #if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sc7180_freq_table[] = {
@@ -1240,9 +1242,9 @@ static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,sc7180-venus", .data = &sc7180_res, },
 #endif
 	{ .compatible = "qcom,sdm660-venus", .data = &sdm660_res, },
+#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 	{ .compatible = "qcom,sdm845-venus", .data = &sdm845_res, },
 	{ .compatible = "qcom,sdm845-venus-v2", .data = &sdm845_res_v2, },
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 	{ .compatible = "qcom,sc7280-venus", .data = &sc7280_res, },
 	{ .compatible = "qcom,sm8250-venus", .data = &sm8250_res, },
 #endif

-- 
2.47.3

