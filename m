Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408725;
	b=sA6LCi6/VMcho7Qpe9koXLNAERAcA/b+QnSwqZFvXA9E0g5KsB44FXmpcXsAIEGF0DFH
	 KSViS+6EtmjOqjPIa6MPCsrNDwGZRmRaYvwm2guvB4aUqsairzUy5pE5vLmjjTud3Wwon
	 1zpp0HbWmX/clbJbjFZpI/jUTWaxEOhmFQPu5Ei7IhcVQz6KVYUJDRLxmWBidV1edB7Ax
	 khXEyx2uir7EVGfCy82fGd5MIG/247HBhifNBUhGCPUXpb8hk7ZQLOnZmEGp+114S+jMG
	 guTjeHWobLMM91xUt4rscxoTm2sbX8fcKMi8UAdYg+hB016cHSs3YOgA011yWqgoS+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kLiRfG1+L6zLEUGs00fM0l+cn4nu3XTvwKuY5PR9YnU=;
	b=x/spQp1VvtJpH+Re7jCatlEKixoUyknbPjonX89LxihPQBM62cBjwA1tET5PlDvrbO59
	 l85oJheYugGcxAi2n0A8BTg8vvMFDIPAqOVjIlfQbZpPC65wXTSTowBcH4OXZTR/g+nRO
	 WcejgywkcuFD4W31RXFraVl2GeVpLuoSIgDC4npWySxMdfGPbxoSA+sA9Xl+lKHUcpFgk
	 JEgTyCkDf+KjFsTjO+x0+wZKLw+hNAKdeOrD4cQKzc8pRXELIQKVN6tUIJDHcUi2cq0A1
	 g18x/yH/D8fh6b1JNHLrFJ82s2Hl679xMqCawKlSmXAjbHG7+xM0/BQn8Wq3J8rBhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nEHDHpm5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WTNi9uwl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45903606A6B8
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45903606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nEHDHpm5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WTNi9uwl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6tT2245780
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLiRfG1+L6zLEUGs00fM0l+cn4nu3XTvwKuY5PR9YnU=; b=nEHDHpm5cc3/G6Zl
	kO0umWaREdiRW0ZNcwSYVz1fzqIPp2pn5cgK2BnxQ4apLCrCrCZeQYTwav268ZNK
	h8/C14trpybGeqZJw3f1BxVWnuGP1G+P9+YDkP7wmAiFuOm62ten4Y0JxJVFj0SL
	saxFbfvGZ/LKfk2GM8BvZwpN2UUaCYSfcSgG4b0IB9sjDG3YgT5ghzkWIldzNvr/
	9a5bjXMrbx/tCpBuKA8HZuV65vqWcw5syO8fWz5v8gFDzoxtDpunS85YoQkExnn9
	4S0gDXQ5MiuF/dlEHIXCnV14+ps1NaAChlQVMWyLmoW0djpGMj3A37RzelmxLS04
	KJJ6Ww==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s2gk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961ed97d6so212068085a.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408723; x=1797013523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLiRfG1+L6zLEUGs00fM0l+cn4nu3XTvwKuY5PR9YnU=;
        b=WTNi9uwlP7VxiwOGN6zJe/V1PVOS8cWU71cu5vqUmrJfYkG83PVdl7x+8el9eu3zKT
         /4XtBqV4y5q+/+u4yrwq1R3oaeo2aTbuY0Y9qdavnQJh7q6G1xN5QGy1idl0NY+hWrMB
         9GAys9OyenNesDJwXZloGeff9JxpYhukHa5X69TiVLByhKODvHUeGeOg+rVgGgZhy60a
         I3mIcyqYIs1wd0L8K6NSrNBb71lXF7VEZ/aecFWKaW/vH1D2zv2D7zENHsiwaY8VtwIE
         eaEQv7QvwK/+0EqL3mtHUJAgcLBhOOwvehD/bz7I7IMHJ7stBMRsGCBCJHIHokMVVS07
         UuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408723; x=1797013523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLiRfG1+L6zLEUGs00fM0l+cn4nu3XTvwKuY5PR9YnU=;
        b=h4oFw0NHO22Lw1U+jcaa92fMTz8d/j+vjdDMObOtaK6/UkaHy7S/CVRtRveT/VkEkg
         Sr/7HiCUojDDwj/d0Oltbcg/p/bSzhPyPYdS8Q+n3x1f+4CHsW2Ky6+2T/67aIBn+DnQ
         DjRo10RwNgVCNXBOIc2m8760Q3zKTwZxInPP5/h8dOULnsgBlvWw3VU+SxT1VxZUnamQ
         P8ZVrw1tpLhBTGCtOZRLPfEe68bfU+TniwH2qFKObP/DyzGV+jggoD51vigSP2MjToGO
         ynj/DG5x3OsRUQW9sxdyIzjPPJgr+1qy+655VBWWNy7769p1UO7F+rbHr2hsdt1K1KUw
         7mCw==
X-Gm-Message-State: APuU4Z+UpBs0XVl0k0llt+DL0ic4sjhWD0G+sxN/zOUhZ/wFrMeTCD63
	nQf28uDW86fGrNwA1XoUwevSsgPC/41J4mEiygKcMOfmGYjVjzAfyH8i3PpQMIeUfcfRJBFFXiN
	2ZmeASzt7wMzWQ29YsFAAByvvWckF8/vDd424mugRO9EoBPHYH2ct4y/5NJ9FZ+PJrA==
X-Gm-Gg: AZFdTZeNb9ZI7DMl3ifNxwT4rj1SYuI4+rJsL8vjOivNZXB1fTvY5v2HIPMKZzHloTz
	2P62rcG/bLaTd7ia8QmXbjWKCTa+UJ9hphb7DImWohoFmZV1taoNJF5cX9iz9GjPESprTWKUiSy
	oEbyofs3rKoeb5/akIp3QZ+jk65dECm6hxd3T94PsNgjg1w1wX8lHDwNZD8Piag5YCOL7HFX0Od
	RE//DQ7V5hu2WSHDqkN7Euh2XQViRTPRhMp6ZAo7U89+2dOynieLvIgQf49In72OnAd7I1S22ku
	q+JJN8dcSAYa++UXrpuGvmrt0jsvM8765jAd+KnXGwo//p0hmoCO47ZLCtbtdA9h1hbuhOd1TMo
	QFqTcIO2OjYIPfoR/4OHruvMBf76Gqj9nANVglGnlq51Hi2HADM40RytzSOJHC3JgDtmYv09Eiq
	ufL2vX+Iz/gep2GvUDzTiFVq+c757WYNwNOp1sDjvixq2E9DJi34T3yMS4RtUt1Q==
X-Received: by 2002:a05:620a:a717:b0:93f:22af:ccdc with SMTP id af79cd13be357-94a7de0d447mr463394685a.4.1796408723287;
        Fri, 04 Dec 2026 10:25:23 -0800 (PST)
X-Received: by 2002:a05:620a:a717:b0:93f:22af:ccdc with SMTP id af79cd13be357-94a7de0d447mr463390085a.4.1796408722565;
        Fri, 04 Dec 2026 10:25:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:51 +0200
Subject: [PATCH v2 10/13] media: iris: support interlaced MPEG2 content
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
Message-Id: <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vjxfu0o5A0MajZ1u6RR9ac+hl7qFzeopRkbUqUfn7UA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV3ATL2FDJnDYcX4IWCw1C5PXrhBFq7GaGbc
 u5CDjh3geqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdwAKCRCLPIo+Aiko
 1UfLB/9tVDkK60FD95R7YOioggIqtXNrlIjhmHdVxBBUscsqq8PtvMHdlYURbH6zZ1XtKat/9Gp
 qzVReDLnNNRRVfXEjh23mOnoDfr0eoq4KKmuEqzjqu3kpgSaH6wLLzLVQbhxx2Z3uB9PJcxA+t2
 8LzNvFq2pR0C8xXfObDyg+JUKCxXJivo58y3WVzy0iLYr2g5hQ/dKdboDrPN4Z8G1cobPTqRzph
 5vokuAbOJbgY/UsCeaIXCGK5MRBRQvpm4UEJ+ZafxLNdsV0Pt0yp+bO8J/3z74yQdERNTdXFzQy
 a7YQcAptb6mTrFBmCNgKPYYRE6YH4EFNCIHOQtjZr1PUgbX8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX8PZGxUVvRZKS
 ihj+pf2n6unWfsoc9bm48sQ/PfL3kKaem29KXjUq6MeMsMv0A1lfOePmvUPrpBnhv9lRc4F04Qb
 xLaIb0V3oIhvcU42wyg41m3WxuSlM+0+F5hVV1TMzUoUuTEzHxsos+aNQ8a3DGbLw1WCbBV4qU4
 BcflRMmsgs90VlNeate9w1ASG6nd5IilEq+RT6skb2qwUdy3Jmb8DJYtfplGmuNIRUOdnmb4ppI
 +PRgRfK1MLIV2/SuSAJrqRsIfiCkjE/R1sCrXmHuc4zVEezUQH8TFB3hRYmU9bTKvifxEMzUggK
 aEvqHePqB1RHftHD6iKvGMrEHhuw4O2SKDiRSZeoj0Jgj310Q7y6biyQfWVyFfYH47f/KqMEjcG
 tqDVTpDCGFH4NsynRS7u6sbwzr8KRsSNYpSDGieTdGNA1gZQ5DLn2atm2hirfb594yNwMXnmo2m
 VJQnSCK4mt+AB6rLuPw==
X-Proofpoint-ORIG-GUID: sgPpkEqOuAmBEMzWT5-47Oi6z5hm3vvY
X-Proofpoint-GUID: sgPpkEqOuAmBEMzWT5-47Oi6z5hm3vvY
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b130594 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=4A7Sio3iSqAJAsTUQI0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXwu10LP762Rwg
 LkaOdKb5zwpJ+5Jv6R1Ewf5FxiZGcEnjcBMZUW1O1dX4Ga100r9tDOhimXu0j26HD1hgI2hCeCk
 gl0HpS+MYgmlCXBHztWhXOn1VSZkZZU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

The Gen1 firmware reports whether a decoded stream is interlaced through
the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
driver treats any interlaced content as unsupported and moves the
instance to the error state, so interlaced MPEG2, which is common, cannot
be decoded at all.

Accept interlaced MPEG2. Track the interlaced state on the instance,
report V4L2_FIELD_INTERLACED on the capture queue, use a single pipeline
stage and skip the bin buffer, as the downstream driver does.

Keep rejecting interlaced H.264: streams mixing frame and field coding
(MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
SC7280, even with all internal buffers sized as downstream does.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
 drivers/media/platform/qcom/iris/iris_vdec.c              | 2 ++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
 6 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index b8414c6da2d0..5efbce4383c9 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
 	u32 work_mode = STAGE_2;
 
 	if (inst->domain == DECODER) {
-		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
-		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
+		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
+		if (inst->is_interlaced ||
+		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
 		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
 		    iris_res_is_less_than(width, height, 1280, 720))
 			work_mode = STAGE_1;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 3195cf0ffda7..8de6d86e7c66 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		num_properties_changed--;
 	} while (num_properties_changed > 0);
 
+	/* pic_struct carries progressive_only: 0 means the content is interlaced */
+	inst->is_interlaced = !event.pic_struct;
+
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
 	pixmp_op->width = ALIGN(event.width, 128);
 	pixmp_op->height = ALIGN(event.height, 32);
+	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
 	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
@@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
-	if (event.bit_depth || !event.pic_struct) {
+	if (event.bit_depth ||
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..fe702ebc4409 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
  * @metadata_idx: index for metadata buffer
  * @codec: codec type
  * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
+ * @is_interlaced: a flag to indicate that decoded content is interlaced
  * @last_buf_ns: start time of received input buffer for current one second FPS window
  * @frame_counter: input buffer counter for current one second FPS window
  * @frame_rate: frame rate of current instance
@@ -104,6 +105,7 @@ struct iris_inst {
 	u32				metadata_idx;
 	u32				codec;
 	bool				last_buffer_dequeued;
+	bool				is_interlaced;
 	u64				last_buf_ns;
 	u32				frame_counter;
 	u32				frame_rate;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 2d5052782975..6638a899ea31 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
 		if (vbuf->field == V4L2_FIELD_ANY)
 			vbuf->field = V4L2_FIELD_NONE;
-		if (vbuf->field != V4L2_FIELD_NONE)
-			return -EINVAL;
 	}
 
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 737ccad68314..8ef3aa068c0c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -241,6 +241,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		fmt = inst->fmt_src;
 		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
 		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
+		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
 		inst->codec = fmt->fmt.pix_mp.pixelformat;
 		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
 		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
@@ -280,6 +281,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		fmt = inst->fmt_dst;
 		fmt->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
+		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
 		fmt->fmt.pix_mp.num_planes = 1;
 		switch (f->fmt.pix_mp.pixelformat) {
 		case V4L2_PIX_FMT_P010:
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index e4add2bd05e2..e74746d73ea7 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
+	/*
+	 * The bin (scratch) buffer is not used when decoding interlaced
+	 * content.
+	 */
+	if (inst->is_interlaced)
+		return 0;
+
 	if (inst->codec == V4L2_PIX_FMT_H264)
 		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)

-- 
2.47.3

