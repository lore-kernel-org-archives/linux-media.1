Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593248;
	b=k5P6K0G5K8Sza8/wDYwqh+ASKwO/IxfYp011NLUsFNTJ+exocnmXFA+pHMp5qKw1kfYj
	 oHMST5rGyuAp+magF6TCXav/egTpAGmaHjUXl5eDmk3mDDsVy4jhkOSEYtokCbHsrhb4q
	 mGnD36UthEBzjvlSD4c73SBDn8/vDza1JH6xTX5KioMOOyLxlE+jfEQpl1l5XUTeV064C
	 zJSLw7m6LUoeAEmTM7uK7s/KNpotMCAp4P83XtvqoGRHQlNjW7eC7QEii8mRStta/Z8nd
	 WmdDBnJ99r6JVlHNAoWS1Ehc6OtfxTlsA8nlEQ5cVkrqhWA3o49XH4+abBJZKsyGJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8PEPwK5i37/HjnC2jxV90YajUGE4DL4faAsxwhyDCk=;
	b=Qy8AhI40EiJQMd78pEqKaXN9QMQ4RjOYa8l6Thjyk364j7QKoWoKGix5E4UF4P5F6DnC
	 DTJfh5ikpvhhahNK7UWWCKYLcUufVNPEP9gjUw7jry4CNmC5AhGWGShP7B4uFcHbp5CxY
	 6Az1vhD1uE5aM1Sof2PO4slMTwtd6taMjIMEGYf9RNQNTyQI5aLm//hpowmJBvQ7Y9kbU
	 +Dpw7vE86O9nBvDY/9g5kOsiN9R8yGkJ24HBbyOobIF3os91PxK8Za7s5dcmGXlrhx250
	 SWNl5tVdNk6AgbghZ6QZgTnxO1wf5GNWUht9u9+cM8jmvQWNbIMstb+HMCRg6Susaqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ljo/cNlW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9AZoQHD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C258606A332
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C258606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljo/cNlW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9AZoQHD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Ptf82852081
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8PEPwK5i37/HjnC2jxV90YajUGE4DL4faAsxwhyDCk=; b=ljo/cNlWt6nR04Gy
	+kGNVrKZh3oWUcNyawUkgmwMDeyrmK2/sT3NkyazF2NgwxvWwPW4q5euOURnXEov
	EPALggwB9Sbkld4t+MrKAIWxbpXaQpBXeFTqTBI6/9/rXFwlAYTsGp/8Ub+Lm/7u
	PTaJ1uwzZG9E/B0MTntt8FZgneoJMm5oBAhxDTjK7MgzWmjriN9WNIoMtxbJON03
	i+vNdzE7rkoPtxppcWEpm56wCAzomzxXV3at9DIof/OoPxZ/MXRmgiix+u6+WgfU
	tFADxUuH2Om9A8OayXnXbpOb2z9x+TMvkYAdsI9gf9NkahuK7pSAqAuSHjQosUp0
	HmBn3A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb967h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so592726985a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593247; x=1798198047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8PEPwK5i37/HjnC2jxV90YajUGE4DL4faAsxwhyDCk=;
        b=h9AZoQHDEtN1FZ0CSZ0AdJKIMTybuj1NkLKclkjQEqFlqPzD+nx1YpeVsZ4/hswaTv
         vitFsqKSUi6pqwwdskf7QaaLVld7rCNgQzTjd1+UxvvKQcJVLTMDPHrnuUah/vANjdwD
         PvquxAaIn8lzBejosWyrAQgOppztoZpvEJDWH6RoI9LEVjTDxAqr7tdphjPxn8Ec2np9
         0+umI6xIZ5G+SWJwXLQystVpp7+icrjd6glEMvUZ1kWQGyoZr1D2Y8wETnz2pqULhnTq
         5hVQJvwH/UnjV0Gv0IEpEuqPf4nKi5n4WF2WLmwoYz5UPylqcputz/KJSU3Kphf2TWTP
         SYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593247; x=1798198047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8PEPwK5i37/HjnC2jxV90YajUGE4DL4faAsxwhyDCk=;
        b=Yd9W13g3CGYITKkTQ2K2gbiTpsb/NTcKU5iLvjl8nUoGGE6qi6LEGbb9zMXtOKWvSv
         KP1EIQ4nBpxpy5u1EaoUyJBVLAHJfCTNczdCANm5AgRiDlEMnjuH6BxPvCfZKCUJuZiU
         0HKxn1pFfsHSUAPoJY3I3YFnnyPOaD7wGDXaSoSRfdRYPI3n8W0DmjQBgZR8HvDtk6Ch
         HahCXUK8fkPw/TpkVoPwWTspJ9UhrIlIhh82Cg1JGWWzWcGJG/jfQgz5TJWsYmOtObCf
         ppSc/aRCW3eclN9Fhm64tnDTYZYusrN2JckyUW7H3aOS4/nuUSfNZ5K1gWALSSUGDt/E
         8Dgw==
X-Gm-Message-State: AB4q+uGm0tAyhz4S7Jdo0s7UhTpTOghJFbw4fcnS6g9MQ4Z6siInFgEy
	dOpDmbG9yQOBEevdru50z7MUuF2BsZwKDn7IitGIyoLtcbi4Xzv5QJnki5JDNP0Ap4DLPiSAqgg
	WMiuMnxsqLe/SBOwAZpiMYIAaylsvSxt+5+M/tuF7kFgLDH5hTpwrgDJd9MTqoSoURA==
X-Gm-Gg: AZFdTZfAP77SrYCzEXshDQJchzAsz+2NSS6DC2NTh3LLQrOA0OL2cjfn+YMR/qb87TT
	I+JOd2ZP5zfrQD+EJbbt67UCgu/mhooeK3FDWnA9nopmbgKOBsCQF7Ruz/2ksJE1RdlyUNhoFRB
	VfKpg0EiAWOBg4V2x9x5Uq4NV24tJ5Q9T0wkLw0v4jzKXap+ZbvTs38rUmUK9pBmHXEKdHJK6nK
	8aocPkyPlOTc1vZ5bf0bODt1/AlcEX6tsX2UWhOAxIZv4wA+5yLoeuMXWXV5iL29sdnWf8kNcFZ
	dHbxhYoclNd66sb53sKhzUFVScRx63nNsdXcCi0HxLcgSdVpxIrVkMQaZqDtXZ2rLYtlG4t0/x9
	ODPOFef7SoD6q0qzzUnG9TFAH9ojlvl7Zx4Zq68QV+Gfvv2ZteXiCEZVwOWKLeuURota/jF+hj4
	4EYtB60bY62GiUoGpWn28nAukWqieE45szXFwepq8d9XZ895AVmde7e7r5/rtgDaeMMNQhSLRL
X-Received: by 2002:a05:620a:25cd:b0:93f:5519:5e87 with SMTP id af79cd13be357-94f0f706fc5mr957087285a.4.1797593246571;
        Fri, 18 Dec 2026 03:27:26 -0800 (PST)
X-Received: by 2002:a05:620a:25cd:b0:93f:5519:5e87 with SMTP id af79cd13be357-94f0f706fc5mr957055285a.4.1797593241715;
        Fri, 18 Dec 2026 03:27:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:51 +0200
Subject: [PATCH 10/11] DNM: media: iris: Add support to select core for
 dual core platforms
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
Message-Id: <20261218-iris-sc7180-v1-10-2600d5dd35b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15936;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4m4hFOGTrNYhVqAE1iETUoEHuKlgWca7jWxQ0FaGNfs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRiDp1yqIT6pXF/Tzm0tXLiiYs4ou6XeHnMAc
 yJLoqqZ8LiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYgwAKCRCLPIo+Aiko
 1dUbCACN8Aca1W1IcHTMTO61qZaPZYV0ZsXkcOOUKImXGeTJlNbi0pVrCf6SVkfNtZYeHqMlyc0
 G0HJsm6b70X1IxFL8exFH2aVJ0x8wzh1hBKw27MMML2aCq5pIfndshCRhsjlI2/LCGTCml3Z0xu
 QZs0mG0UJL7p7PRl+REzjcVl6rKkKOJH/VUpTRp++YBJcA6RbWyN97Nllq8oQrq1c4u5HAbH8BR
 wpdn5qy6qlw4YFOcIxYn7X2rt6SinvNztx3X5Bo87OaL34pD+pUuXkc+0oI2caEkasXpUQQdGhl
 9lBU3jZ6gqGnMg8MM950uT8ATsj/tRfp+gHCxvEGW16YVxx0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: eVDS_n01_MYACpHVLapRHafllGF03pN0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4P+lvO23utlk
 Td6KTtJ2DJoIQfgbzG7nKtJg7lHetRWR2OOH4IwXdIoMNjfmy3uLLp2A7Vu7IDVD29m9dQ/z2ID
 8J2QAkV5RUVrcWP4S97ttxjusKAkgaE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4tQcJd7ZgdSc
 mkT2eDUa+LLF7nWYog1xEpOmzMxwSqOcKOtO3C8WP6TWJiUFX8UQ71CEkV0PhxvvYtbakSQ2yhI
 YdA1WfKv6p5Tb1NX+xU3i4xTUIUlClKnVeJ1U4aGz/+CvgLgcnMxr04rn1p4Gqpsf4iJYzpIDi7
 U+sDVbRIAzfjCPDPFhcoJE8hl7NGJuggUVEjVU993KwWY/LYDp8nLiNJVMhjJjxdep785AQwNoZ
 QCbrNBxsQNdV/GoBetHSLAN2AbBjUyyjWLamVM5aIeN/r+FrQ0hBWsi1ZxnaZaOVtW8RhXv173/
 RaO5b/b8/0xCgQqSREJiVH2UUYFdqw+UFDoAxdHsu8iKVeC2o3LGLHj9zZTcCisbt1nfiFLjLrQ
 bqEDY0eEJDqRDeu3NaNWb+ZIM42r1ISv392k+/66jijgUnWjxGzkZEDAOZqMrlN7X2GlpXM7TAY
 vbeJ7yNSoQX0R07Kzmg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25189f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=P1PJT_50v9v5A842JRcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: eVDS_n01_MYACpHVLapRHafllGF03pN0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

On platforms with two video codec cores, the firmware places every
session on core 0 by default and leaves load balancing to the host.
Without core selection, core 1 would stay idle.

Choose a core for each new session based on the macroblocks per frame
(MBPF) already on each core and the number of sessions on it, and pass
the choice to the firmware at stream-on time using HFI_PROP_CORE_ID.
The core is picked when the session is first accepted and is kept
for the whole session, since the firmware does not act on a core
change while the session is actively processing frames. The
macroblocks per second (MBPS) load depends on the frame rate, which
applications can change while the session is running, so it is not
used for the initial choice. It is enforced on the chosen core when
the rate changes.

Both cores share one clock source, so the clock has to satisfy the
more demanding of the two. Each core has its own session limit, so
the total session limit scales with the number of cores.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
[db: ported without the prerequisite series, dropped the VPU36 ops]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_common.c     | 10 ++++
 drivers/media/platform/qcom/iris/iris_common.h     |  1 +
 drivers/media/platform/qcom/iris/iris_core.h       |  5 ++
 drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 19 +++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 +
 drivers/media/platform/qcom/iris/iris_power.c      | 20 ++++++--
 drivers/media/platform/qcom/iris/iris_utils.c      | 58 +++++++++++++++-------
 drivers/media/platform/qcom/iris/iris_utils.h      |  3 +-
 drivers/media/platform/qcom/iris/iris_vb2.c        | 10 ++--
 drivers/media/platform/qcom/iris/iris_vidc.c       |  6 ++-
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  2 +
 13 files changed, 111 insertions(+), 27 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..13b122f08156 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -46,6 +46,16 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
 }
 
+int iris_set_core_id(struct iris_inst *inst)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+
+	if (!inst->core_id || !hfi_ops->session_set_core_id)
+		return 0;
+
+	return hfi_ops->session_set_core_id(inst, inst->core_id);
+}
+
 int iris_process_streamon_input(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
diff --git a/drivers/media/platform/qcom/iris/iris_common.h b/drivers/media/platform/qcom/iris/iris_common.h
index b2a27b781c9a..34e32c60f768 100644
--- a/drivers/media/platform/qcom/iris/iris_common.h
+++ b/drivers/media/platform/qcom/iris/iris_common.h
@@ -11,6 +11,7 @@ struct iris_buffer;
 
 int iris_vb2_buffer_to_driver(struct vb2_buffer *vb2, struct iris_buffer *buf);
 void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_set_core_id(struct iris_inst *inst);
 int iris_process_streamon_input(struct iris_inst *inst);
 int iris_process_streamon_output(struct iris_inst *inst);
 int iris_session_streamoff(struct iris_inst *inst, u32 plane);
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index ed20cdf72ce7..7aa40361b8b6 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -41,6 +41,11 @@ enum domain_type {
 	DECODER	= BIT(1),
 };
 
+enum iris_vcodec_core_id {
+	IRIS_VCODEC0 = 1,
+	IRIS_VCODEC1,
+};
+
 struct qcom_ubwc_cfg_data;
 
 /**
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 71cd5edeaeed..f5b33698ae7a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -133,6 +133,7 @@ struct iris_hfi_session_ops {
 	int (*session_drain)(struct iris_inst *inst, u32 plane);
 	int (*session_resume_drain)(struct iris_inst *inst, u32 plane);
 	int (*session_close)(struct iris_inst *inst);
+	int (*session_set_core_id)(struct iris_inst *inst, u32 core_id);
 };
 
 struct hfi_subscription_params {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..a35e866481e4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1360,6 +1360,24 @@ static int iris_hfi_gen2_session_release_buffer(struct iris_inst *inst, struct i
 					inst_hfi_gen2->packet->size);
 }
 
+static int iris_hfi_gen2_set_core_id(struct iris_inst *inst, u32 core_id)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	u32 payload = core_id;
+
+	iris_hfi_gen2_packet_session_command(inst,
+					     HFI_PROP_CORE_ID,
+					     HFI_HOST_FLAGS_NONE,
+					     HFI_PORT_NONE,
+					     inst->session_id,
+					     HFI_PAYLOAD_U32,
+					     &payload,
+					     sizeof(u32));
+
+	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+					inst_hfi_gen2->packet->size);
+}
+
 static const struct iris_hfi_session_ops iris_hfi_gen2_session_ops = {
 	.session_open = iris_hfi_gen2_session_open,
 	.session_set_config_params = iris_hfi_gen2_session_set_config_params,
@@ -1373,6 +1391,7 @@ static const struct iris_hfi_session_ops iris_hfi_gen2_session_ops = {
 	.session_drain = iris_hfi_gen2_session_drain,
 	.session_resume_drain = iris_hfi_gen2_session_resume_drain,
 	.session_close = iris_hfi_gen2_session_close,
+	.session_set_core_id = iris_hfi_gen2_set_core_id,
 };
 
 static struct iris_inst *iris_hfi_gen2_get_instance(void)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9..96650297e725 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -56,6 +56,7 @@
 #define HFI_PROP_BUFFER_HOST_MAX_COUNT		0x03000123
 #define HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT	0x03000124
 #define HFI_PROP_PIC_ORDER_CNT_TYPE		0x03000128
+#define HFI_PROP_CORE_ID			0x030001a9
 
 enum hfi_rate_control {
 	HFI_RC_VBR_CFR		= 0x00000000,
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..d851ab61df6f 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -25,6 +25,7 @@ struct iris_hfi_session_ops;
  * @list: used for attach an instance to the core
  * @kref: reference count, keeps the instance alive while the IRQ thread uses it
  * @core: pointer to core structure
+ * @core_id: specifies the hardware core on which the session runs
  * @session_id: id of current video session
  * @hfi_session_ops: iris HFI session ops
  * @ctx_q_lock: lock to serialize queues related ioctls
@@ -73,6 +74,7 @@ struct iris_inst {
 	struct list_head		list;
 	struct kref			kref;
 	struct iris_core		*core;
+	u32				core_id;
 	u32				session_id;
 	const struct iris_hfi_session_ops	*hfi_session_ops;
 	struct mutex			ctx_q_lock;/* lock to serialize queues related ioctls */
diff --git a/drivers/media/platform/qcom/iris/iris_power.c b/drivers/media/platform/qcom/iris/iris_power.c
index 91aa21d4070e..a875647b3162 100644
--- a/drivers/media/platform/qcom/iris/iris_power.c
+++ b/drivers/media/platform/qcom/iris/iris_power.c
@@ -75,14 +75,12 @@ static int iris_vote_interconnects(struct iris_inst *inst)
 	return iris_set_interconnects(inst);
 }
 
-static int iris_set_clocks(struct iris_inst *inst)
+static u64 iris_get_required_freq(struct iris_inst *inst)
 {
 	struct iris_core *core = inst->core;
 	struct iris_inst *instance;
 	u64 freq = 0;
-	int ret;
 
-	mutex_lock(&core->lock);
 	list_for_each_entry(instance, &core->instances, list) {
 		if (!instance->max_input_data_size)
 			continue;
@@ -90,6 +88,22 @@ static int iris_set_clocks(struct iris_inst *inst)
 		freq += instance->power.min_freq;
 	}
 
+	return freq;
+}
+
+static int iris_set_clocks(struct iris_inst *inst)
+{
+	const struct vpu_ops *vpu_ops = inst->core->iris_platform_data->vpu_ops;
+	struct iris_core *core = inst->core;
+	u64 freq;
+	int ret;
+
+	mutex_lock(&core->lock);
+	if (vpu_ops->get_required_freq)
+		freq = vpu_ops->get_required_freq(inst);
+	else
+		freq = iris_get_required_freq(inst);
+
 	core->power.clk_freq = freq;
 	ret = iris_opp_set_rate(core->dev, freq);
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..7299330965da 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -7,6 +7,7 @@
 #include <media/v4l2-mem2mem.h>
 
 #include "iris_instance.h"
+#include "iris_vpu_common.h"
 #include "iris_utils.h"
 
 bool iris_res_is_less_than(u32 width, u32 height,
@@ -23,7 +24,7 @@ bool iris_res_is_less_than(u32 width, u32 height,
 	return false;
 }
 
-int iris_get_mbpf(struct iris_inst *inst)
+u32 iris_get_mbpf(struct iris_inst *inst)
 {
 	struct v4l2_format *inp_f = inst->fmt_src;
 	u32 height = max(inp_f->fmt.pix_mp.height, inst->crop.height);
@@ -32,6 +33,13 @@ int iris_get_mbpf(struct iris_inst *inst)
 	return NUM_MBS_PER_FRAME(height, width);
 }
 
+u32 iris_get_mbps(struct iris_inst *inst)
+{
+	u32 fps = max(inst->frame_rate, inst->operating_rate);
+
+	return iris_get_mbpf(inst) * fps;
+}
+
 bool iris_split_mode_enabled(struct iris_inst *inst)
 {
 	return inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_NV12 ||
@@ -107,40 +115,52 @@ struct iris_inst *iris_get_instance(struct iris_core *core, u32 session_id)
 	return NULL;
 }
 
-int iris_check_core_mbpf(struct iris_inst *inst)
+static int iris_check_core_load(struct iris_inst *inst, bool mbpf)
 {
-	struct iris_core *core = inst->core;
+	const struct iris_platform_data *platform_data = inst->core->iris_platform_data;
+	u32 max_load = mbpf ? platform_data->max_core_mbpf : platform_data->max_core_mbps;
 	struct iris_inst *instance;
-	u32 total_mbpf = 0;
+	u32 total_load = 0;
 
-	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list)
-		total_mbpf += iris_get_mbpf(instance);
-	mutex_unlock(&core->lock);
+	list_for_each_entry(instance, &inst->core->instances, list)
+		total_load += mbpf ? iris_get_mbpf(instance) : iris_get_mbps(instance);
 
-	if (total_mbpf > core->iris_platform_data->max_core_mbpf)
+	if (total_load > max_load)
 		return -ENOMEM;
 
 	return 0;
 }
 
-int iris_check_core_mbps(struct iris_inst *inst)
+int iris_check_core_mbpf(struct iris_inst *inst)
 {
+	const struct vpu_ops *vpu_ops = inst->core->iris_platform_data->vpu_ops;
 	struct iris_core *core = inst->core;
-	struct iris_inst *instance;
-	u32 total_mbps = 0, fps = 0;
+	int ret;
 
 	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list) {
-		fps = max(instance->frame_rate, instance->operating_rate);
-		total_mbps += iris_get_mbpf(instance) * fps;
-	}
+	if (vpu_ops->check_core_load)
+		ret = vpu_ops->check_core_load(inst, true);
+	else
+		ret = iris_check_core_load(inst, true);
 	mutex_unlock(&core->lock);
 
-	if (total_mbps > core->iris_platform_data->max_core_mbps)
-		return -ENOMEM;
+	return ret;
+}
 
-	return 0;
+int iris_check_core_mbps(struct iris_inst *inst)
+{
+	const struct vpu_ops *vpu_ops = inst->core->iris_platform_data->vpu_ops;
+	struct iris_core *core = inst->core;
+	int ret;
+
+	mutex_lock(&core->lock);
+	if (vpu_ops->check_core_load)
+		ret = vpu_ops->check_core_load(inst, false);
+	else
+		ret = iris_check_core_load(inst, false);
+	mutex_unlock(&core->lock);
+
+	return ret;
 }
 
 bool is_rotation_90_or_270(struct iris_inst *inst)
diff --git a/drivers/media/platform/qcom/iris/iris_utils.h b/drivers/media/platform/qcom/iris/iris_utils.h
index be23acc0e848..98a898de465a 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.h
+++ b/drivers/media/platform/qcom/iris/iris_utils.h
@@ -43,7 +43,8 @@ static inline enum iris_buffer_type iris_v4l2_type_to_driver(u32 type)
 
 bool iris_res_is_less_than(u32 width, u32 height,
 			   u32 ref_width, u32 ref_height);
-int iris_get_mbpf(struct iris_inst *inst);
+u32 iris_get_mbpf(struct iris_inst *inst);
+u32 iris_get_mbps(struct iris_inst *inst);
 bool iris_split_mode_enabled(struct iris_inst *inst);
 bool iris_fmt_is_8bit(u32 pixelformat);
 bool iris_fmt_is_10bit(u32 pixelformat);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..5a4d0137e75f 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -70,15 +70,15 @@ static int iris_check_session_supported(struct iris_inst *inst)
 		goto exit;
 	}
 
-	ret = iris_check_core_mbpf(inst);
+	ret = iris_check_inst_mbpf(inst);
 	if (ret)
 		goto exit;
 
-	ret = iris_check_inst_mbpf(inst);
+	ret = iris_check_resolution_supported(inst);
 	if (ret)
 		goto exit;
 
-	ret = iris_check_resolution_supported(inst);
+	ret = iris_check_core_mbpf(inst);
 	if (ret)
 		goto exit;
 
@@ -180,6 +180,10 @@ int iris_vb2_start_streaming(struct vb2_queue *q, unsigned int count)
 	if (ret)
 		goto error;
 
+	ret = iris_set_core_id(inst);
+	if (ret)
+		goto error;
+
 	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
 		if (inst->domain == DECODER)
 			ret = iris_vdec_streamon_input(inst);
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c4505..5acb5120efbc 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -58,16 +58,20 @@ void iris_inst_put(struct iris_inst *inst)
 
 static void iris_add_session(struct iris_inst *inst)
 {
+	const struct iris_platform_data *plat = inst->core->iris_platform_data;
+	u32 max_session_count = plat->max_session_count;
 	struct iris_core *core = inst->core;
 	struct iris_inst *iter;
 	u32 count = 0;
 
+	max_session_count *= max(plat->num_cores, 1);
+
 	mutex_lock(&core->lock);
 
 	list_for_each_entry(iter, &core->instances, list)
 		count++;
 
-	if (count < core->iris_platform_data->max_session_count)
+	if (count < max_session_count)
 		list_add_tail(&inst->list, &core->instances);
 
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
index 601f8dabc9d6..f5b6297f714a 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
@@ -33,6 +33,8 @@ struct vpu_ops {
 	int (*prepare_pc)(struct iris_core *core);
 	void (*start_cpu_no_tz)(struct iris_core *core, size_t fw_size);
 	void (*stop_cpu_no_tz)(struct iris_core *core);
+	int (*check_core_load)(struct iris_inst *inst, bool mbpf);
+	u64 (*get_required_freq)(struct iris_inst *inst);
 };
 
 int iris_vpu_boot_firmware(struct iris_core *core);

-- 
2.47.3

