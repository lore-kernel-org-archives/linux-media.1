Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408736;
	b=ylAGwC1lQAIxV6ki0fl0nXj942LV4koZr2ob4+uJ8+rBqe/z2av+YWLnmDLafxp9Ih5B
	 N33XZI/usVf8QDFPeXAks6/lA82p0hag2S8ZP1INpJYYqIT5okBPwE+eDZoPqRkQY0Axs
	 35BhZACbksgO35h1Hl/iGGXCDT9v8KKEVWc4BIj5qlaF9H5KhYcgXDEBxqFQiIBG1zm7E
	 G3yagtRWQhL/lwaQsjj/efm6+fQO8sTAO/uctzWqyr1k1x3ilrZfHJvB53SchC6d9IQr3
	 75WbKJ66jVbyfTJm0Xav5wRvJGASmoEOGdsQ4Nkhu4VCQt1xW3OeNsbjSrbukMPE9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
	b=I49MwlJz7hJEmENHO5MHJATcuoGPhOUz+9YdXHVkZZD+Z0v2fof56EzuUEgUYFLJcvIk
	 GnWoVwVjpH9F9GML4R3gJFOBvR3bk3KawmoROHpsAjxG9zUzLGVpaOL5GqzczwtvKKSF3
	 kP5PGY7VPxfUE7du2xXWAIRNON6xjiYpQISrp3ju8HYl7JImbvhMubCnzUkyLCgP5UrjL
	 YhPuSVeCpF7GPhNqkvSwjskO+1ALTmnhkyCjkfsoxHtQgKoJDIhbGSW3y1Gint/gJsBDb
	 qY8AonkqmoKGm3MmS5qIgsas9HidR340fZvycRltDct8yt5/iDLLFq3gUESspfrDQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFcaDSK4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQznlQ3C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163FA606A6A3
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163FA606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFcaDSK4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQznlQ3C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6cbu3346656
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=; b=RFcaDSK4bJsx0JpM
	gdjWJ1W17tPEY6qA/jgcp2jZ2Hg99krBOlZwgt1V9mzSvwkauOBw44+XwnT1AR8c
	JADe2NDT8T2wfAKVWjc15lSQCogb9a4ZzwySPOYNN/hHDC+9G2KEE/7bb8gonDQy
	pM2EThZhJIUY4kJkqprlkNezD0s/LEhlt7K+KVFtlS8XeQMzucrTVXFykKknkIB9
	M36lNBIU37RULIe4DsVxBXOsyocltYCoCe67kWAzHbiP40Zi4+dNwmVKYyDn7Hrd
	SJtGb7BRizY2FtdB3lJlj1O1cen5i2otDi6AsZ9HmamrSA0mc0B4OVhXX78OI8jT
	SBVnQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xtg0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so199322985a.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408733; x=1797013533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
        b=gQznlQ3ChP3y5JSC9Z3z3iAdL7ykqZXZk8ZiM3IoQY2OYof4xW3r2kwuK79k50KhVG
         PE+tVDiQiUR5J46oseR+yi9DMQ+JOBv9mY+7Sig2nLBJRcDhtPNGK/FE3KSC1EldZQuP
         rdDC+j3pmQhTvxGvwguqGE4rBim4R2jvGqJysKB69Ubzn5khBVyYV2ZVA00mLPGc8NXq
         +Om46k8tjyas9RtgVoGXVolZFMeBvgMm7yDIBzDstqFXjB4dAW6M50AITU5SyXPbBnwA
         9vvqegpiOIDinwDKdO6WGxTG9J2sWus8+WUeqqL1yGYoSFJi6osls8JTW8vRJ5tNyqSm
         R/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408733; x=1797013533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
        b=mrrm8+0A6zcXVCtJB3CWcmeDkrDfKrvVpQVg0/loaQkoNmco4WN3c5bcPOZxrGpRaR
         aKpoqteX9G3hNZlJN6TsJsSJC5js+oJW/u9civnsb8Xsnr+2cYdf3VexK2/Bi3mm5tDZ
         owhZrnSzw3uizdzfZRnr/LWSjvPcrKSDQFzX156Mr6aluSsKTAQU3CI7cnomjMN42h9Y
         VnRwYcry9JLVw8RyReA34I4028ndenm42ei8R9Q/8SnWvs4LJjaOS29p2ni6CQFC/SXx
         8UbqudawF9gc8uoXIRO85ryEUtdyjO5JwpiP/uUsDK3btXndLcqR4nL5ET2KXpeqP+gB
         y1KA==
X-Gm-Message-State: APuU4Z8tt7yRXNm/EIHOS8/QvZVLOueHPimPNjQwCRHb5Rwxx+hm/oIc
	caFB0fafNKamOC8LtsO6ogbE1zhbhEmfwMvjrZwJyXAPMpZJFuSeoBW6V6wQKa3UhccwvuFHE9+
	2dAm4voWVyWe3DZZB047ZKLuUil/6Glhnii0SuhT8NZsBuFoR9SMsWY6hzxTeyw+gRA==
X-Gm-Gg: AZFdTZfG0r/vv7a4ZQsi57fQnOqXKAFiSDD4ZIwkK6PEE3GePBGQcovXDbflpgykr+w
	cpKLCdrBcobekoAi32mgLEv2XN5lZW0XL58EQpLl+xvCQ/sRY3kSwRFlYpuW/Sp3yK45LHwnjIZ
	Q0/NvFr2kwsbaojm1z94AD0ht5Wl9pWLAjpe+JCp7aGAqzgd+BUGO/qX52Rf0eARSMevZt5uWGo
	Ounm0KIjo/1ttQZS9xJuv/ibCe8vSbyc3WYAgOASBDiPQXT6/TomDr4QA1g/l+rC9BxyGVt/sQb
	iv1rDOSoRZHd+VSMdiH6eU2A1V9cwLB/dlyN56qy1I6xge/Mlil/q7u2aG4XqMH5rHLFE9j41au
	ejKo5Wu7+73/LXO3CvBOdLo7rWWnC/Bnp+71sZL7sT1m3uiGGmEKAgtpL3xblU4IvYrUTtw0aXP
	/X0BC3bgXr8vPgs0gKPbQAZi5msZ6I7Fd69xo4lqT19ByX1AEK6WwyLJ9qNPOBlA==
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr439779885a.69.1796408733404;
        Fri, 04 Dec 2026 10:25:33 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr439774885a.69.1796408732899;
        Fri, 04 Dec 2026 10:25:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:53 +0200
Subject: [PATCH v2 12/13] media: iris: accept gen1 encoder output at a
 non-zero offset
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
Message-Id: <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2202;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+mC8ahDXFKASKEOMd7s3IK27cECDrZtweron2k7rf/4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Ywa0UW6+2d7WuiDY6l9fFmfSxn11qQli7nqWgqrvjvi
 7yuf0cnozELAyMXg6yYIotPQcvUmE3JYR92TK2HGcTKBDKFgYtTACYizsL+P/OsWJTvhQoX/uAz
 n3pKNmxkNlUIn+/5rr71g8NtnYueAmGmyzYZvKwIiHd2Pu2da28w6VLgdxYVl7lGphb9ju69s09
 7PHHrXi66qDH+vtnavqrNt66lTBXTD18nzfuWwS+ZQcbvbMihoMw6g7XKj+7HM3GK+mjV6pkFKT
 79e3Xxuj9HD51I9Zk0M8V3xaqg1Sk/FGU7fDa+/3f+gP6i2vVfNuYLZLgxir5hust6ubnbxmHa2
 wPhfb+MVf7OubZ50+El+nkajnNqbFazMmxwXfy9+6Zj8lqjZ80CZWG7vzzwf5LU9DA+0zIkiXfp
 5WUhJ/g37iqSKgozyL9ntPSXYb3l6/sT+0RyFJ68apUHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b13059e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=e7PZ_4QYzmzr5TRrTYwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: kuSwh69-XnpHsbeQnEdDfaa4kMGocGfx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX08KUfTlgHLrZ
 /sFlZahuj/rqKpCUSKU3SDO/35P0QjJGFliLzZXYKGYV1PuiAp7rMecucsMo+8KvZAgIa0l8NFA
 XqIDmuMD+jtRCWBvwIxCzoLOedzWw0KAXl2kHjpDi1Jgjv79av5EF9V9w9W3sw2wyDOabMo3Tn6
 6R4PROybft3jRIb0HhXOtXUyucCWGRF6XETnYqyRdQLbe5a69PjK2tPYwtAwFsq5L5jhE0Ijyyu
 dvGJ3Gi/jbAwxBf8WHsV8E5//8omre8qgf/Nb2zYP038BOFZIPNqPkWuRCpy8YSBWLw2Pd2B8Cz
 Hh3L0RvXa26RYzqPgSoFMge42wtQHLelT9NgHbfoFd5iODLGqG6tU5sVyMbKuJ4OY4EmazSegnZ
 JJ+Wadkvpu8UxLyhJ1g9Ejq584N6rXR7L3eDYbL+X5QsZUIEvjXZb3eTrZJorM6of6ZMFDrEb+z
 vnBM/WRCdcTQNs1l+2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX1Bd92K0YWOZl
 n3LMY+hY9e29BGkfSvbi92Bcb9y0PkcgUe8QySbkz+PACgxNAryf+J3NId/uPMYJVn/QG6fesLE
 8oclkKNU40N4yuRUAenkbidcgAnW2KQ=
X-Proofpoint-GUID: kuSwh69-XnpHsbeQnEdDfaa4kMGocGfx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040073

FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
and by the offset it was queued with, which is always zero, and reports
the payload from the start of the buffer. Firmware that returns the
bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
every frame dropped with "error in ftb done", and the leading bytes would
be reported as payload even if the buffer were found.

Match encoder output buffers by tag alone and report the offset through
the plane's data_offset, with bytesused covering it as V4L2 requires.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index b5588fd8997e..da8f3bd37f76 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
-		vb2_set_plane_payload(vb2, 0, buf->data_size);
+		vb2->planes[0].data_offset = buf->data_offset;
+		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
 		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
 	} else {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 8de6d86e7c66..4d4bd5fa92d0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(buf->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (buf->index == output_tag &&
-				 buf->data_offset == offset);
+			found = buf->index == output_tag &&
+				(inst->domain == ENCODER || buf->data_offset == offset);
 
 			if (found)
 				break;

-- 
2.47.3

