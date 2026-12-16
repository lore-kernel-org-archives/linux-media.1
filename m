Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462952;
	b=BmYm0Uf3iemJcK2ZNb2TUbv1ZJknL1qGJob6EY3WqR3x1gF5ryEtws7CTNU3X7rOIHdq
	 GTbcCDd3cFx5SnFbHvqcixWQsvm1rYxrjI1urUAXl/zi0pbB86i3uhn/eIWsAJWnBSav1
	 BYt0BY+c2BkCU0XwjGzZGuZGNCUD9LroB2w/fsCQ8iYwKP3M6LBMLGCxDNm8FfzPQH6sa
	 HTd5fbQZi95oKRo0B2AgMBg5yMfZGJGlP3x5sADiWyMINs9VDKQoObuRv18eRq88M20a8
	 tFR7xrGDQQSXKDgHb/wzmfoXL+fbYfUSYHCGm/F+23myJUR6iTptkO2Tq5GMDSZ8PSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
	b=ne6g5DRmjcs4pNCFac5smf1UqwS30F9lfMms+uuxGnVD0zKZFQpCJigvZNgchZ76EW5V
	 7HJQVkXVBYCMviZrfp1fj2LW4H3hwJEioKIyjM3y37oWrhqQBqDt+nGWff+apyCtpMnUe
	 8OdCRV7lukQGR4f7RCHbwDlJ6R5QwPde2lvfwVRKNPwxYiSxaFGbIRdt+1b73MeW3s55S
	 CimNqP3hjTDtatbCb16K7X89GMCWLyRdHgjK4iIDwhPO5d0zHgkz1cMgUFS65vatJLfBh
	 Fz7tm+LTe3PPHMhCMrsjX8rxqB9CTMlLMTDaggwQdCCykf+3p3EGgO97B50O5LcG5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DA360A263A
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DA360A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fBt3467242
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=; b=esfwj9EQPEKC/gaS
	hJBQXFW5cm8IMkagNeWOodUhTLHFIQf5wZUih8KRSLEgG7+g+VlAk44pJrupBqv0
	ekvAgpHjKPov91GlZfNf0cksxInmXepHg2o4T6CM3o/q9lzLwpPmp/Vs3MqJA6BL
	h2JEOb598SmlEAAxDep/YToBsdY0xeOK4Goh4cCJnVWsjPsvbJhxiJ8xFxGsto0f
	QimSuIuZIg4dmRiOq5sgPz6fqTQIAT5z7ND6ncltlrm8JmUVeIisjSi933naA6ty
	8Uw8gaxvNRe4UzClMn0Z+Xm59ju+JAA3NMoEQZmHc1oiZ/wPiJCzTpizPegUakxh
	wBKxWg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct66b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso993706d6.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462950; x=1798067750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=QIgaJXvdjMM5EEDCHtNlTpOI3NxKWWD+1A7ckJFC7SwCM18nsFx5/pahdK6W5ulNyl
         BoGjhnhDM5j/KW8Qn9+cUIB+l53j0P86Myiu327kX2Iv47KKtn6eCadTpgU0wEaNI0bx
         EcTMyPYx47MyxVd14uE3IgtZ2+khC9YIacA5I+U6d8reESlnuqE2C6EVfMTMCh9xtKha
         OszRY41K88TpvM6wFSN9TeKEg7tyv8INomAEjgMFVyJPf8/qtaMUHDY+mMIGNMPPpybT
         dIEA+ifWw3qtaxO89VrNttF5KDVQHI6Q+li0jfxabaDTTXZ4gUoOVatjCQgSugdW5gSL
         bTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462950; x=1798067750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=bmwdhKxTJjmVSN2bU9lmuk5gT9Zd0wFNHKDtpjR0DTWW5elSOLLoW9g7apxgo7w2nc
         Ba6bYwuF0HbEYyl6CmMuTYILJbjgYKxhdKlTghLAczmHExsAQMvKkdFEybAmkkvc8hE+
         3py1bF1zy0/CVj8s88O5JMN3b+5TMMfykUeWIuTiJLnL6GhNxjANZOYt/QLEmqPAyxq+
         tSq4wT8lHQuPSjzALBU4CZhdimndbky41hnV3EkO6FWqrAbu5XFqeSY54kr6MbtClNA9
         h57NxNPZdarZR3YiofGEwy6DekmpiDdunjwoLms4p8ouz/tHngAQOxDsjlNw6nesqkn0
         zplA==
X-Gm-Message-State: AB4q+uHFUPDfFC/V3DIgaqjFHtJR/8KBjvV+uDxcQi0TMHLsNMPQDwCy
	QB9ZDSOphsKQr2KH1Q5VEXhk2yQ1qvcjFoOzHGrGZnHaQR7pgUGxCnvztnvvMFELMBMBEriYjCZ
	fwshqZFN67SYvE7w4lQb0if/ULPf9XCxxHWWeT1QC3AYr654uXRDMSJHBm+7hPBr4sw==
X-Gm-Gg: AZFdTZeLSyJHuWjn7acOjgxFmtxAtkna8xeP3V3Zo21zrUBLksEbC0GIV4LlfXjmk5N
	DLGVVx33KLiw+IG9NEcKMjFzlEUwfEOnpv3AX7PB/ZNQ9+jobQ0rEI9JnaHpiLmClybs1b2VbgN
	3LbpeYSGf7M8UAeidgJrfyKm/RIYaEHHllbN7DpJjqeBNTOm4ne/91Yc99+3dwE6lkpjkR9hLwG
	oq1DQKuUMnzCWzJDP3b84HgUu05PQ/PU/r0dr4D4lGO4wec2PdhtH88iFrptUvtfffbFReXsALx
	w53102CEX8/enphYNIgykAkqkeCsP3jsS2dl0UZx8fRTLXTYA4xSMmrltFnbjhh6gEnOs7g8tJX
	LgiKToMpAoQ4197+khhY5NynwN0rZUB6rSOONrmRnKarYhSelyn9uzeIY2Gw6bBYxG52BdV2aGq
	CgMviVOi10N5S9EKmV3cgwRJpOHdXfW95O42t8eExi1NuUG4/bIldySa4gAJaM4TleRp1qodNw
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596639085a.69.1797462949654;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596632885a.69.1797462949003;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:52 +0200
Subject: [PATCH 21/27] media: iris: return dropped Gen1 capture buffers to
 the firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-21-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=psJr2D0a87nuNMwnMTTNkoRsPoCA7tIgJSjd9NhfgiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtxN+bcn2CgBN82tzxE35euKH66OazdDoPJR
 tS6sMy/BTGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcQAKCRCLPIo+Aiko
 1cJSB/49piGrJgawusMefJ5KKxV6JsLaoFe6uEXjG+l06wzOR2wbM+lPY897EMshdG7wVbJLPw6
 K/XNnHx2KK6RlFrTnFg/WxKcenOcZ/KZIvqWMaPlUjzUY0fUhtX71aJzkz+dvyna4f7pCmlgbrW
 sVU4honYJHMHXK1D2EJa3JbjZpySpsL1vS/lFkizFrqqTge78z/TUC7ZS8HtGEa8rydxBl5Sz6H
 QclVgv/UX6PFpUmHyBi37/6IW/VCQQ2eoF//UaTuU7k7kXOVZZQtOFesLq7/SweAsgriyaXTu8+
 gZSpSsp4xjWWD97uM34r/0U44O0064FsqrmBZLCRcWh7Y/b8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231ba6 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4cX92YyENamh
 Xn/gzqMrktmJCRfgl4RVM2qv4sJG3J2qLuRZn5bVVqNqs8uZ11HUSAhMULnRSKLRtWdF8jzb3q0
 wVJ2QaJ9uID/qtucrYnfGvyvSMcHKXE=
X-Proofpoint-ORIG-GUID: ttdFVjcE_qWPBwikzwhj3ErNUthZboJM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7iJ05uDiHkKs
 VMuifKLggwHB8ve6iVrxkrIFaNmTBME/JrHySxPhZN9osuRIEq8QVpZV3d/I9wGxOo0yG2ty26F
 HKvYQZ0PnuuEJew/un30m+D3iHde4iq2JOU1rJdqUTVXf/8JjK0J45UrSQwFLLtVTc2uZWxgrkM
 7d0xnAzrNJpSSKTSI7u71OZngWVjd3+dbnCy9IIB8aMwhh/+zY3a4Q46jWsm7wcQ+GfNz7ipNEc
 +4ctfYzWODafoS2igIvfIXpzkKHoOyIlP7oj8A+62VdIv4jdNI+K1pwvYO0IVXnWhyD+L+8UNO4
 BYuvNPdz7EIknoKyWizRv/X4BzBi5UF5WZmE5KfWhkM3EiP0SJNKy8OLMP2Tw4uqUjj4vRFTiqE
 zNe5mO8lPqoNEBCcVzqC1sy0A2ifWZxxwX3MxGPg6kVGyCchDpCvCDIN63Yktbg6Ib7JBGPcmOv
 jizUorNQcEAkiD6YLng==
X-Proofpoint-GUID: ttdFVjcE_qWPBwikzwhj3ErNUthZboJM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

Gen1 firmware hands back each picture it decodes but does not display,
such as VP9 hidden frames and HEVC pictures with pic_output_flag unset,
in a capture buffer flagged HFI_BUFFERFLAG_DROP_FRAME. The driver
completes it with V4L2_BUF_FLAG_ERROR and no payload. GStreamer drops
these buffers, but FFmpeg outputs each one as a frame, which fails 17
VP9 conformance vectors, among them the superframe, show-existing-frame
and intra-only tests, and HEVC OPFLAG_B and OPFLAG_C.

As done for Gen2, queue these buffers straight back to the firmware
while decoding. Buffers returned during a flush, a resolution change or
a drain still go to the client.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index f3a1efeb29d4..c8b6e198a386 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -490,6 +490,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		return;
 	}
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    (hfi_flags & HFI_BUFFERFLAG_DROP_FRAME) &&
+	    !(hfi_flags & HFI_BUFFERFLAG_EOS) && inst->state == IRIS_INST_STREAMING &&
+	    !inst->flush_responses_pending && !iris_drc_pending(inst) &&
+	    !iris_drain_pending(inst)) {
+		if (iris_queue_buffer(inst, buf))
+			goto error;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

