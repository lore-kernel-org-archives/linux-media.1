Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462913;
	b=i4ZvtH0eIrRwBaPGMkzF6PGgZ1vjGASh939z8XJSc8ATrBuBLCH4Vd6gIlaeoATK5Nr2
	 vHpsW9+D44gy/eHhX0P2j3unfACIZTz1lrPZn4XPkF7Vj0MGbMBlaD1A9otgpb2vtgMnC
	 IV7BXpc4x8ACSpF/LLWCrmbzfAA/A9BarZmnD2/UntYMZwADgg6z+oCp3akiQb0J7v4Lc
	 DmMZ6imeQL1c8lzLce1piZW4fcGI/i8EyQlsYdNqd0m0ChgL4IswNdTzJIgo22wmuLf4T
	 t8bS3BEWG4RK1Lkr67RIzny/Z7Q2sHkNF1vLHErhE64X66FfJZxzfK/oWnnNOVLfhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
	b=mmlyvTdABCB2t6TPtRPPVlwBL4Ajdl/9EErWeIyw0ba/pg9/LGCbQ2FuRVw4WXVEzkqU
	 X3uKUyX/nNkeJ+s//jniUhl3ekhNAo9WXClYVUFZH57ahwyqGe1m06FqGLuHzW878O9MT
	 8ardtlB+NdggLb+DbdXmbF5K8A/kpp4FrA/YEW0/WGgvFDK+qV3h+Enyy46OvbzT8ljm4
	 HNe0MCIrCzCmlWK2mUQbiDIgWJcs+UO91Lla8A08kxl+dGzxAS9trNKZg43KevgFzB/4n
	 Tu3kDoPuBf210lWsh7EnNZmu076u0NZfmAxkmRqDQc0rtJPbxZm+r2pLFB/arAXfR+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy+r6WFo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EB6606A69C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EB6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy+r6WFo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fDb2540263
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=; b=RzGcDcGMACtCY9Uv
	MTx0Fuot2R7IqxkqavucgVy3U9D91p2PK8q+MVaFVk+84fDAA8IUfzLM0ETZY11N
	klqXRl/uihAKwKxKDWWTOULKKpu12zx3pBaPH8k4iGadAJxsRbJUqzTORwNleK7W
	42UsqUlNEHHWpt7bMrk+3j7w49pL60gTkeSZfL9jYv2pEuJqfmUEu3JoP6FxKYAD
	ku3p53GU4lU9mBLPNCSkKkQ6qcfxw4B09A4xr/5WR73D/f9ge7dmJoI28J//PdFe
	YUPbRY7PKiERKgi8Mda4q+AppfasaqVXgHcTczm3toRySYRwbnmkl5BYbN2WOLgh
	fyj6rw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-948d83322f6so35736085a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462911; x=1798067711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=jy+r6WFojx7MD68PRyFQNt5whWym4N3soQzjit5PfPvNx8dM2VIb/7JD7U5Wo/gati
         RzqFv+b/m6uejnOj247YnykysL8BaLNExBIcQoRkEbI4Nnjl7f/akEV4XhSQLEn1xBJj
         mGijQKqwGOzkYWwGQwXZKrUt6/iMT8DVQd1dNpSX1hcqdXaSt6R4oR/FpI016lzU9emY
         dofT1JzvknfrzS15Qv7h0u2ZUrHLHZhcHFezW75JtjMu5v+GY2FSkwUU73oo1X9Nbsj3
         rwKN65gefQg6hxQUx088Gk8fJcviI+EUit9QzP5wtOGNBn7Vr09b3uIWjKON6VgGP4Fk
         I3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462911; x=1798067711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=C0ZOs50VleZz7hcTDTPADt4Cz5ACUPFh6XXdZU8lmMvOmOIkr50YyCaXF/Eyq75OsZ
         YnM6q7ExYxBKl3Mp56cLnypoH208C3kF0z5RbAmEqseB/Y3EhyQ5T+cxfM2xVFx0Gwyf
         LmoJUclEP+0HEFr00MprbppBcifaObOdaGskfj2eQ0NTChpq3CVaV+J891hLggtcAhGG
         CxPGpUwmz77lY2hsZ30oQP5KhsSzgBtdH+qEWjj797ZRlMzmEbx+u8IAU3b819ZFYa/G
         FKrgCB21b0yUagcKs3boYcymLRr9gBQbGSWCug1Y8l6sXT+LdoOjqZvuvnNhzsdOhTAW
         Cxvg==
X-Gm-Message-State: AB4q+uE1wKPzq2sU1lTVNyApPNwmu0DQHIZDtTarx68fYicrrivWzw6M
	96ComeTcWWifvLz2RxGG06KjlvdZvmUhujHEX1MJt4ouobOaQvAqm955WW8zf7Y07vv9Omh+heG
	ldlfwnzLb58QefSL03kvGcZsvlJsYQyCasKiIXdApLeNw5SMWJURv2CPR+dKjtMwQ/g==
X-Gm-Gg: AZFdTZcklNSoetfYdolKQS779znuM31Y28IgBl9Dmh4myX9vsK+0ky1eK/lxs40iw9n
	Hcec5U62qdAWREZ0sypLKJqliMF7+jhYosaW8Wxlv2tZkXwssRRqucdnKoyzWUKURFMPH7TYoU9
	Xgh889tl7NouqtR18X4E4OhOZ/wND+MDGloOJOncvv4Wf9haPQLuWjTbw31l8zSKWQALa4KSN7M
	pzcAKjuMa/rfjFKjB4dS/5wmhkrbum3ZbyEsv0V49Z3s0BDwMw5BUn7/lkOclddTyJVG+/e5hrn
	RpLLgfoc5BSGkgLqcULRGK9KTwU4mlpcJBYUAuMuBb7Gc4Z6ghNH1JW226CuGqgUozUge962OpA
	xd/2iy/Auz8mZ/5jFEDYSPR2GrwxfAgPMqsr2q8KUcoyhHaBHEIGBS02Q+TNBHjxQMquRY+hbXZ
	n3eTHj4u/BY/blPmzytsf7fLziqAx44T4ytNmN1OSr+8H2RTrvzrqBGh4n5OtjCKM9FUfqxPsP
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715435585a.47.1797462911131;
        Wed, 16 Dec 2026 15:15:11 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715430485a.47.1797462910691;
        Wed, 16 Dec 2026 15:15:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:34 +0200
Subject: [PATCH 03/27] media: iris: keep returned Gen2 DPBs until the next
 keyframe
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
Message-Id: <20261217-iris-gen1-fixes-v1-3-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5495;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JEhfTJJ+bFb/S7VK6PDcpFiz+Q4ilzlU61KC/1DVlJ0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtgZriuKkQy6NvpYq6inOqkyCMJ3CfSlm80x
 Q97jH1v86aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbYAAKCRCLPIo+Aiko
 1ehwCACLWHruF9zp1DP02RtxcgudtQ4GDHgTHRW+xVPfpnySDz8cBAEgzo3ksn2NLYE7RC5mUb/
 +DL1tF8UUgyErPPDsNcC2JIof6/Y3XVEPrX3wBNq0hPvF0QPSjgCyUQ8flFoiFhVliP6UtTGNev
 U9pVpOrx1M1jGbUEbuHFYUz71U1hGiJfZWVgP0cGuF7+i8608a02sybW+D+JSd7Ke7vFW0MzrBr
 9hNMOdOkx6umuh/8gi/9UhL9kVLFRqhlugcgAWx0DCgw+bH30U8bvoSE0Pf+i3zx8BjNH/Rtb+O
 +SEWZ0fQRJ6Bedpjj4/vATZ8Ss+IEp14xxBerhSDK+QlD7ck
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/IjviczBXgrJ
 F4k+KGtGvM2QrlLRqbLrA9NHUSUL3LVTafKBk4iMY955GErHAIBjEAKDAvBJH27r+QiIu45BFnd
 KZB6o5z2jtss6o5zYFW81VLAuds386P9EqtHgrNXLaN/M/MXoU+P0HBVRt0MfrgLoGQvop4HykS
 1eJyAGlnLGuJMNpKjrYUVm1a5+2GJD9xaom4ERkY0Nn9biBpmlwo4N96JEaNJtFBtP5810np1Zf
 QC0iaRkN8vnCsCXmuDM4SnRiIB2X8IsNqjoooBa+ZgtafnXuR0wsn9GBpcHWQkovBzt2YOlkIDg
 u80MMpuHYQB/J2VjD6lGW7R7iiEO3H/+TaenHV5Tds6rD3x62UGKvYn52NzDlCCCgSnLe/6Djud
 oTJ0bXNbEmOqO6wDTLryM3lwRl+Ro06RI+OwPydKKZjhQLofU5hVI3kS1HOQz9LFuF2LiAWtNBS
 IpmXx4kLYi5e+KldvJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX446SmKMCEUyd
 7yGhe0relEHUENQNOuigPgRi+dTUpccs5baUyrcOq+8QpS6eXFo4lRWWS7OI2D76to695h8O0Bc
 33/GdFW30YRRVb6TYEVUuUO/Mriyq4M=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b80 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ii3lDhZ7sHkUyLQVqDMA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 18holyOHlMd5DA1PW-CrMRxIeQFHz6XV
X-Proofpoint-GUID: 18holyOHlMd5DA1PW-CrMRxIeQFHz6XV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the raw port of a Gen2 decoder is stopped for a resolution change,
the firmware returns all DPBs and the driver frees and unmaps them right
away. The firmware has not finished with them though: a VP9 frame after
a resize may predict from the references at the old resolution, so the
firmware reads the old DPBs after the new ones are queued. On Agatti
this hits an SMMU fault, the firmware watchdog fires, and the following
sessions fail with it. Every vp90-2-14-resize vector triggers it.

DPBs the driver asked to release come back with RELEASE_DONE set and can
go at once. The firmware gives no such signal for the others: it rejects
a release request for a buffer it has already returned. Park them on a
per-instance list instead, and free them once the firmware has decoded a
frame that resets all references (an IDR, CRA or BLA picture, which is
also how it reports a VP9 keyframe), once the bitstream port has been
stopped, or when the session is closed.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h      |  3 +++
 .../media/platform/qcom/iris/iris_hfi_gen2_command.c  | 19 ++++++++++++++++++-
 .../media/platform/qcom/iris/iris_hfi_gen2_response.c |  9 +++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..681d085b6e16 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,9 +33,11 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	struct list_head		retired_dpbs;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst);
 void iris_hfi_gen2_response_handler(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 73c705e562e1..f9827eedef6a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -846,6 +846,15 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 	return ret;
 }
 
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	struct iris_buffer *buf, *next;
+
+	list_for_each_entry_safe(buf, next, &inst_hfi_gen2->retired_dpbs, list)
+		iris_destroy_internal_buffer(inst, buf);
+}
+
 static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 {
 	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
@@ -871,6 +880,8 @@ static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 	kfree(inst_hfi_gen2->packet);
 	inst_hfi_gen2->packet = NULL;
 
+	iris_hfi_gen2_free_retired_dpbs(inst);
+
 	return ret;
 }
 
@@ -1155,7 +1166,12 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
@@ -1385,6 +1401,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	INIT_LIST_HEAD(&out->retired_dpbs);
 	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index e836628f4fec..f45b75575a3e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -390,6 +390,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (to_iris_inst_hfi_gen2(inst)->hfi_frame_info.picture_type &
+	    (HFI_GEN2_PICTURE_IDR | HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
 	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
@@ -447,6 +451,11 @@ static int iris_hfi_gen2_handle_release_internal_buffer(struct iris_inst *inst,
 
 	buf->attr &= ~BUF_ATTR_QUEUED;
 
+	if (buf_type == BUF_DPB && !(buffer->flags & HFI_BUF_FW_FLAG_RELEASE_DONE)) {
+		list_move_tail(&buf->list, &to_iris_inst_hfi_gen2(inst)->retired_dpbs);
+		return 0;
+	}
+
 	iris_destroy_internal_buffer(inst, buf);
 
 	return 0;

-- 
2.47.3

