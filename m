Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126897;
	b=25fXxSjgdjBUEph2T5D6K76bcQpILYLt2DPptoqsnhIwkD7QCR8rmR3W/TvIDsNUbAnZ
	 Ww8QxFjbXjRgLOOG7I2hrPxYcVrj/NXXT1Y2/nl23vf/4SORDAsPJmO9Vd1XtsNC80ihq
	 x7EMiOEprSRBQYb5g60VM7dI1leRq/DXukAHZWmHnqLGCIOqmZjkcktAZmYMa9GzR+OZh
	 Ze9AP9LCGIpAB1lDRU0l6NKztkhmp8I7+dLJoFOme2RsrGmZqzWicNG/GlIRKNhBAA6OH
	 RqPH1gFk/LqMC8MDKdJSS7y+3rFwvIoog7dFX6i1mABwntTzaMCZeR3tDBz+wZS8dCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
	b=c5dih3/f2Fy0cX72wSQSQgHbwmlsQF1dy6s26lesc1oV0dkgjxc6wQJnWqISBP2smNO/
	 w25Wwk+70cSaNN/6RrhkE5zCUZN7PtB8JqqN4yc0O0eiFOKWaKaVGJo0dktHFKRMaWNG2
	 0Au3vzc6GUSF1YBodYxfxaqZY9B2PkhXaUHUeS6N5+MJT1QazUzOwp3AKaAmKVniAXaCH
	 kGIQZ/7I9JouGm/yn+yF8xE4BDFcpJazk4aSy8RKDIFgj4CE3neCt4vYFYJjjIHou/Rpz
	 p2WhtmIfNFtzRM3zWYRTQNcvoF6xgk265NdvrnBg8cpaak/LPq9YxsB9wkFvePhtO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oQ/KWizA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCA7606A331
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCA7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQ/KWizA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1fgiajs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD1SVsG4130933
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=; b=oQ/KWizA41Pb2D4d
	pa6pEIvv4ZVOKq5QhbqMRWMElhWwM+hFv93n6lKrZjBoKOR5AezfkLWCEpeEywDK
	T5WqICUWmlQOzCu1rxo1T6ahynwhB1NdKrOmctTr3ETNyJpbl2OAbKUZuK1FgomN
	svQHnWCGeJNM/Ayg+VEl3W2Qwr9dlNxG2vqAeOCFIEFtRRu4xcEeSDPd9chtXqVO
	HMGAuKOtzCtrhU+70ZpObFklfxcIZU52RFC/yXiQzub5OLK/25EqIvbEUgVeydoj
	CU75JMR3iR8/HTRpyA9Vk7+4ufP9NpssocuvEgfQKSvIBic036L4cYh3q5CMI8/d
	K5Y3Bg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsu1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so262040185a.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126895; x=1797731695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=T1fgiajswxq6UANsmqg/6gSeOJEsmVpFdGXpNmsTGdYdMXtoMBqiaPyuLSXMvtflYx
         hj15j7JkJYWtN2ve/F1zN6unsw0Tny/fFbk5r9YaI6gKoMibV5z/W2CHLGewIiaBJlHn
         INr18u3vb684mh3k/w3msfbpkQceZpZS/NerD20n18iQOuw49f8XMDXZDk23UyLgbUEa
         vD8FYytouki9BgvB5GmcaR0Bydllnc6m0M1UxkwFkdJL8De8fKcIPIA4Bi4X2MyZmH7c
         uB/SXYr9lwe9A2wOv0B0jxhTPvhWnDDGj9tS3u68JekeM0wpo783EKhZBSZUsju6m+hU
         GiZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126895; x=1797731695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFyuZhVjl/hYvwiS3cDT92lHS5h4nAYLFxNDURzag8Y=;
        b=z/NanSrN0fdq9vBs+95EBtN86fvTe0RPjzv32+CIF8t7U8zSbIiCKXR1acwWYtvKkN
         rf9DE5HYpVg3UHVRuvIYHto9tZk/2y2lanpnKDLOVmrqAjVlvrTpw6P98fn8U03l7xZz
         yJsiuLFh3zKC0FmMs1TAI+Um5nDmlGcyClXbjlqu/VKlMqo7pu0FtZoffVACzGFgYihI
         ENKSob574rT0TBM2sUF3TTF1+bl5js0bHm/wHHq2JA/6Du9XDi4lj2CG5rxl5YUJJkI6
         0IHu8OfhgorjzD65Qv8+IanjeiPiKZl7FxS/B9sv/jLW4lvTbo+yzdBpFl7r2Nc5GBhr
         Lgww==
X-Gm-Message-State: APuU4Z8l2FxIaMouIEL7C7U/rnPV+sCuBSt4ig32oJtPqeP6YfH7m1bD
	TksUq7OGcknaUPpaN9ky1FjO7baz3+FCpW3af8wPs5WnRA/HPDeKVCnV49k34Fv+CVGVuP6xcUJ
	2KVQjrx6XaTWQPFjr8Ul87rYFjCxZRAj7PuFU+btr1WDsFlOwKnQwjA3zlyChYQKhVw==
X-Gm-Gg: AZFdTZdvqxKG6zKNamhID+ypqc38fj4UxqyapI0c/GQKcJUfPpcWGIKHSEgbMO3LLgA
	N4kRpQnHwzNdMPku+t+d9vLX0EWxQBcifcAAIuHnxVZw1tSLuOJxQl9TQWBF0s3kDpBjKL3CqeA
	ph1zZmirizm8hSMDWzVCK+0lrS7jzAnruifWCrRVZjH8FCUkaWPBT4syElE327V/Ex1gkb/6QEu
	mSEdf/HXLx93M7RtJNbkwKLj/swm/SUOiYJRTWiNZYK2LITWYErmSs2Ejlq+2chGIa949pYfZzN
	ZuS3f+XuVW4UCykocSZF4WuiTNTV2TiztzKJYb80Gu2lmcQ4UWmCMaoyOmkWxxgvQXbafPIGZUK
	yQMhjWJuATkz1Vhfl00r7jqI01OI27BZa+9Iga0NpYeiEaI9keZLPOHWrOg0JB+XKBnpmalwWsf
	+S0EQJyv+1GQ98NYLmbkURWjpgpoi5yC0KEJpGpUQuT8YYj/L4V7Hga3EO1gpv7A==
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr397003085a.70.1797126894898;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:949:68b4:6dfd with SMTP id af79cd13be357-94b00311c4cmr396999785a.70.1797126894393;
        Sat, 12 Dec 2026 17:54:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:05 +0200
Subject: [PATCH v3 12/15] media: iris: accept gen1 encoder output at a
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
Message-Id: <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3069;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IJwGvUOPVUgwmYsztreUokSoTptOynGlO+9bbQjJ544=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq6RlVBbMXQm4fIdsV7mQG0qrILAI/jT5KSN
 M4FrAUB97qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36ugAKCRCLPIo+Aiko
 1caDB/42TXRpnusLLdWrpPzOMCRgdk8rC++G/0yJg48I/oEzRr2JGRwWZJCCQ9AX/YwaL7zpPQ/
 /BfGqTjM2vcSP8E/hJC/l5PVNcYnLeUSjQWlUZR7GP9C6DNHm9KzTrZLk4HH8EzEjj/sy9mGpcu
 L7tFsBK8GzdsXjP/0qvW9ACdqcdrLdpaghG9yfae7J06qxWEtI0x6YhzQHokbHQ/PjPffm8dToZ
 R7BN05S3HFJBMrBeDvTzVHESMiNEU16uiuxo2+dN1azR0bmffT4TV2KI9bJ4Bm2teq7gO43ZcEM
 rkOFlAMdDlkY6RE2OYE+QXANxm7ENq1t/lBn9e0IlPjFVyrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX81Xl4qCxw7JH
 IFUw/KYd92NiI45yYZxVcTwarpdgK9Mq1dnDe+PAx13G6KINCBVq6y35r+cfF3nKqQ69dThaSXG
 snmwwn/N3HAbqI4hdCW+a/JpX27crxh/1dK6q/5+/MWvetih6v8vNoe/CxmZXq83iypYHkvcjbg
 k0z1xClvrDPv20GV+HEswLMicTk7lHzJ4yaeJCMLycQD0gP50uSKELU+7Jbq9R863/9aQCgWH8u
 pEEJfnO3Q3Vf4WQh0VpxeiMVuz/GqChLRmDg/xza3OpBdAuRXbVi0g5AtiCs8ZTqIq3jDm+kuUb
 hQBCn2Dh80Rwoe97bgwk8nkQtPu/bm/d0YIxBfllEyYA7dbeHZNotKepQW4j4oTyFCHAhC4AVSF
 RXtPvp51MExuJoUTB3mrFmM7K9puuDWl1SPgn/9wAnZM7vDsfOaqadgVwVlJj78zzOzqDwCy48+
 aMUa1X38fItc2coMwBg==
X-Proofpoint-GUID: NFt3xOEViQGkqLCgrzkPDg4T-EpqfXsV
X-Proofpoint-ORIG-GUID: NFt3xOEViQGkqLCgrzkPDg4T-EpqfXsV
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dfaef cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=EC07ovgzqpr7jdem8_QA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8d5fONQSrQlt
 x52O1C3XTW5eY+eOInCVhbM6KrGeaN0nw344S3FcpFX5CX8yC+lPxAxGvKtuFDBga7MifuxasXF
 kCkaGboOED7nA06bEbHvdMCTk3FqD8w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
and by the offset it was queued with, which is always zero, and reports
the payload from the start of the buffer. Firmware that returns the
bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
every frame dropped with "error in ftb done", and the leading bytes would
be reported as payload even if the buffer were found.

Match encoder output buffers by tag alone and report the offset through
the plane's data_offset, with bytesused covering it as V4L2 requires.
vb2 keeps data_offset across QBUF for MMAP capture buffers, so reset it
when the buffer is queued again, or the old offset would be passed back
to the firmware.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
 drivers/media/platform/qcom/iris/iris_vb2.c               | 3 +++
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 5c0f76cbe828..7be3ca14c7da 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
-		vb2_set_plane_payload(vb2, 0, buf->data_size);
+		vb2->planes[0].data_offset = buf->data_offset;
+		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
 		if (inst->domain == DECODER)
 			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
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
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 6638a899ea31..0b0d798d024c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -270,6 +270,9 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 			vbuf->field = V4L2_FIELD_NONE;
 	}
 
+	if (V4L2_TYPE_IS_CAPTURE(vb->type))
+		vb->planes[0].data_offset = 0;
+
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
 		if (vb->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
 		    vb2_plane_size(vb, 0) < iris_get_buffer_size(inst, BUF_OUTPUT))

-- 
2.47.3

