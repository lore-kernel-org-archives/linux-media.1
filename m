Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593235;
	b=a3gG/EOtN8uXZxBGPuoeCRCpHUWsgOVwemBjKiYY/iQTa0IvVGIaGZYAv58359478cLo
	 X9RxspCQxRCZkI1kj+sjOVKWvPf3I3v6Fc8pLTtv/NlNEMYUDvba4LqlHAU3SDoqQ6aZw
	 cKa+0HoFwOGzIM8l+eZvj82jfl63+spv6NE9Av+DX8LebFGhgwF8ffyNGQOCSYKjCh9J9
	 NLbCH9zWiJUPsAfzaQb74XhjQEH8XhZiN/1zjhvznVdp9ZiimW/01q0fgsspNpaG7DBSv
	 Cp9/1lfjMPxo7hoB/95yj1KmR+vEE2rtLLf6crlP6+mAs9t2uy9EyaYQJK7U+SIQEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gDrVW47iWbfZAUekQFsyHraRHc2yuoABMDNEH+Nzibk=;
	b=LaY/nSISPtnkNLD9YtPlvP/7THgxjSbGfQhbsiJ6T4LmD2UYt1JjX2hwQHrAhqObUbGb
	 110fcn5ktK6ukoLXCBPyRUC137IFq/UiIwAITONVxVRe+q31FcE1XonfvhGFaBYzI3j7e
	 q1s1ZOx0LKHTQtwi9iJLUePctskDwVRtrDn4WN5GBrPmHaoIzJAk+Lv4szk7GWhcdmvoT
	 Y9ZwssC7fMN5OmcvXKMDAU0PXCS6n9d7ih0kuE2i/S0mLuxwpBFY/wAtx+bgubPObE0jh
	 p9qKrsjc8jk392aIbe2ez1bpTkNxRYF3o5EEbkeQ2mZqMjTcLoVAYNN186YWblI+QPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTuLDDHh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LUXr1rHa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EFE606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EFE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTuLDDHh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LUXr1rHa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psra2852072
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gDrVW47iWbfZAUekQFsyHraRHc2yuoABMDNEH+Nzibk=; b=TTuLDDHhr4hM8f64
	v4Kr5jwh6S2+mH9W0eCJppBnDiKYJ5zDISKWiD2wXAq8QTq4jKWottuDLMDTyzpn
	V6wBQ+FJ9TZO33j4NdAP2XTRMwuJ2MNtzeajnaV+UEFdqOqZbkiqo/q80Y3YlGMt
	6+bv9JLIIGBXOKrRsci6GCxOvhFY/I5lJhjE2z1pqyWMBDPcKeMCgvy78SFXjnxn
	iELMWk7r8Sh1chR3CvpQUSgCZ2+84V0NqnJ/XuQAtkeLdxqIYIlE+6Q5KFjX00QL
	cN8fwca79EGEUDx3nl+H3hderZeOR76PQ9VZKvPDzGjvvm/Pd9TWDYMgnhR483E5
	P0maxA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb966n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso293742085a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593233; x=1798198033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDrVW47iWbfZAUekQFsyHraRHc2yuoABMDNEH+Nzibk=;
        b=LUXr1rHamPbHrVOYLFM1soWA45Pnx/qW9JBzfBCP/UzTYf3lGuCRaE5IytDDjRqg1k
         6wDIi47k4NkNFMe00h9JfdzUVz3l8cevxTVIy7vUf3O/vKY1HKwqf1kgkCkOPhA+2I4G
         Ej08MTqWe6lS9ZvhkFIhaRkNoIKLP0vR7tfiX1V9xm+PC7Ew1U47b4YGnEgH9/r8zfh6
         s3QA4J5/OlfAZHLFj4wlMw8KJ/TZ32y+R0tuXbVQVD4XWlJYZ8I6i5+3DFBaufpCpcgd
         5Bk22M1soP0S8Vi53wJehCRboA+W/OsGAE9b7Q62z1IbJMoiAu4LgJqbNuyfIOoqhs3u
         k7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593233; x=1798198033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDrVW47iWbfZAUekQFsyHraRHc2yuoABMDNEH+Nzibk=;
        b=k4H5ur/Aqwr6GlW2ivFB5TR9PWELtwuw0uOyitH8+R9ttZVh46c4hOlfO6rbGOYP76
         KkXTVSPWR1wQvFWAevz4WNDDPEBceadRjycrYLl4GKrN/7LCAA3KMz3tlJebA6/EVfzn
         uVe6rpsluqa/zxnnUJvBuu+8gC57cVJv23x5lcisdAf43zeb0Jei+H5pO7lz07zA1lI1
         aqdTuxrnCTX3r4msCnm1/IMufDjsUl/JUt8Wn+B2s5xK/RuH5p4EoNPBzf8dx9L8s0bE
         DDoPL6dyKJfX5YlNNMNKMF98euRqeNkUaz33v+81jdRV4dgRZ9PdBWuNiKrLGQ3f5DhL
         Prdg==
X-Gm-Message-State: AB4q+uE4tSnzT+ajhG8VvuXECyyeHzQCaBPetyHxvsdma7uNAAXPl2AD
	lsiANBBnxwRZtTZw3yOmnBR4YBtW7xQWIlJ/ck584h/4xz8toqmX+7xVn45hiXDTZ5cdeFQIee9
	rDtRhFkSYUGMc/dJs58RTt9xgGBa4YKSmAtmMOF8IC1ew/2xG3Rp43rtRvIxmKEQLZw==
X-Gm-Gg: AZFdTZeoF8kSEWK2k+M7DXt9uznhBtR27DnUc8dZx8hYp0kkbpU7Q87tvGGamVrCMT5
	yqYrJ8T/r2GoBtjb4NfthEKyU6x7ZUdFzqtitrNS7+0mimeQ6izzgOMKSvH8H59Auh48Ws+oHCI
	qBfAzjpwKTPESz+Kt24q9IykA38wrDmA84CyxaJfE9GcLdyJL8r786aY1fmHyzRp4O+uIeJDJlf
	iNbVxVVuQP0WPepVkY5iNx8GqA9HsgyunCFum+K0GgmnFtri6tp8F++sCDrvz6ihy+v5qvnNPQ/
	CILM+aUbr6uWmap7QWCE8KpcpIHVaWy+SS0LugJnC7ULr5bQP8sYpjC4jiztOb1vh5QgKvdPKjc
	b9ZAvQKlXPvzJyMzeEzzo73s2XjCYXE9K9AtSfgA6oxHFuF4r3WMatthuyNJ552x87lI+6hPWxj
	rJ0ETpo0hwfOwBwUCyNlYWehwcNvaB4SHW2jBhNQCrNphBw351oJ1VzXS/m8vC3mRTkBu385+m
X-Received: by 2002:a05:620a:5623:b0:94c:b38c:4af4 with SMTP id af79cd13be357-94f120f3311mr704035585a.54.1797593233123;
        Fri, 18 Dec 2026 03:27:13 -0800 (PST)
X-Received: by 2002:a05:620a:5623:b0:94c:b38c:4af4 with SMTP id af79cd13be357-94f120f3311mr704033385a.54.1797593232683;
        Fri, 18 Dec 2026 03:27:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:47 +0200
Subject: [PATCH 06/11] media: iris: enable the sufficient sequence change
 event on HFI 4xx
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
Message-Id: <20261218-iris-sc7180-v1-6-2600d5dd35b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5882;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2wbNdftWlwqO3U6tCbSTTVHlkSLmL8fL1aH8r31QhVg=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aqRMOd+I1n58acu3vs0oTvXhOZEoP0/WPM4jRetb6tY
 pTNmsXcyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJODCx/4/T8Qk8oXo+7g7D
 gm8yT43md8oIBwpM22su8PaHzbR7L1pcX0jli1x/arU4ZFeEVeIL+6pJXhVHlrpx3bJZv/K+8UG
 20nrVqvMVTKsnpdqFyXD5vxau2mx6SLj6Mnec2FKryT3NrBtljNaKLV1ddsFos+TRXx2PZ/RZWW
 iJVq3dOjmwpMrksNApB1nWw2qMO5M22JSq7ZJYOPf7cd0JtRlGIUc3cBd9zYy2LJI7xfVEJXJTD
 osfV4/h+1g17vRJvgVu3K+sXv/+NjM6PqSYyXrd6e6zvNc+rDVOn6a0mv/avJb9Wc9frF5nwMLo
 mC6w0PizZYZaZstzB5NFCnPOfyjWVzj9Nqjsnsb5Q90CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: y3Xw7eRFQ-DTK6OBMt40LvNiuUVgILhm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX2YGiXfotvEVJ
 vqo8ZCbH3PC3Fz3OBpBSePcGQIkwUQ69oBGtK67e6hCNvQBZ3fosPK0oXmRqDPdxh4tlEsFUO3L
 XEvBwmy9C8aoNIDh2ljbWEd3o2UNvLk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX9OBeLorH/SV+
 rw6p5mzoNMBFnvoMJ1EvhoYrXPiKSgWXXQbaO1Jx0fC0UEWcF5ZSDAiUzV2U3TN+C7r4GjzMrSl
 OoqRlqt1+zwRdjtOIbrCrAh25pEsOLQyTyZ8eizOZincO6L+JBk2yxtV8YkHNBvsa6Ir0eFLpxt
 7RhGQz9PRW/xWGZu5dZaiVSWXGB7QvpLsYNBQxkI7aBYQvgZAwEIPEJS6Ga9iS7XWLKipu4DAnW
 tmxkHRcrG7ZU90V3mQ2wT93Do6JWZ6nDZfw8bF0x50mwegDaaWjmp3urIKcqZQHYfw3K5Pe7bVN
 d9orf9LdC+cKthldHPpqW11ryHEFcTzakxp7kmQU1N5ig+l25R6JJf3J9dfWBVG8+bJraHXipvS
 LdtQArDr0iYlH+5KAOJ/fdbZyt19qs+G2H/vo18XMauYJP7w3rqu5iAcW+AzYe1yi8a5KHQ55OC
 i+FQT5s9dyLBYlCP+VA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251892 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=tGCF91avIkUBSkSpibUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: y3Xw7eRFQ-DTK6OBMt40LvNiuUVgILhm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Starting with VIDEO.VE.5.4-00051 the HFI 4xx firmware reports a sequence
change for VP9 streams only if it is asked to send the event when the
current buffers are sufficient for the new resolution. Without it the
firmware doesn't report the reference frame size changes within the
allocated buffers, while the Venus driver enables the event on these
firmware versions.

Check the firmware version in the image version string and enable the
event for the HFI 4xx decoders when the firmware is new enough.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h              |  2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c          |  1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c  | 14 ++++++++++++++
 drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h  |  1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  5 +++++
 5 files changed, 23 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..0eda0cfa2e5c 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -82,6 +82,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @needs_seqchange_event: the firmware must be asked for the sufficient sequence change event
  */
 
 struct iris_core {
@@ -129,6 +130,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	bool					needs_seqchange_event;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 1f87cef986ef..857507ec7c6f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -396,6 +396,7 @@ static const u32 sm8250_vdec_input_config_param_default[] = {
 	HFI_PROPERTY_PARAM_FRAME_SIZE,
 	HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
 	HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE,
+	HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT,
 };
 
 static const u32 sm8250_venc_input_config_param[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 08eda68b8a99..77e91ee28c5b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -595,6 +595,7 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *p
 		packet->shdr.hdr.size += sizeof(*pl);
 		break;
 	}
+	case HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT:
 	case HFI_PROPERTY_CONFIG_VENC_SYNC_FRAME_SEQUENCE_HEADER: {
 		struct hfi_enable *en = prop_data;
 		u32 *in = pdata;
@@ -932,6 +933,17 @@ static int iris_hfi_gen1_set_num_bufs(struct iris_inst *inst, u32 plane)
 	return ret;
 }
 
+static int iris_hfi_gen1_set_seqchange_event(struct iris_inst *inst, u32 plane)
+{
+	u32 ptype = HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT;
+	u32 enable = 1;
+
+	if (!inst->core->needs_seqchange_event)
+		return 0;
+
+	return hfi_gen1_set_property(inst, ptype, &enable, sizeof(enable));
+}
+
 static int iris_hfi_gen1_set_multistream(struct iris_inst *inst, u32 plane)
 {
 	u32 ptype = HFI_PROPERTY_PARAM_VDEC_MULTI_STREAM;
@@ -1066,6 +1078,8 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 			iris_hfi_gen1_set_multistream},
 		{HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
 			iris_hfi_gen1_set_bufsize},
+		{HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT,
+			iris_hfi_gen1_set_seqchange_event},
 	};
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_out_arr[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 6981e6e84fd8..08f7ced8ca49 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -97,6 +97,7 @@
 #define HFI_PROPERTY_PARAM_VDEC_PIXEL_BITDEPTH		0x1003007
 #define HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT		0x1003009
 #define HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE		0x100300a
+#define HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT	0x100300b
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index b0e275125e3c..6df2ff305921 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -302,6 +302,7 @@ iris_hfi_gen1_sys_get_prop_image_version(struct iris_core *core,
 {
 	int req_bytes = pkt->hdr.size - sizeof(*pkt);
 	char fw_version[IRIS_FW_VERSION_LENGTH];
+	u32 major, minor, rev;
 	u8 *str_image_version;
 	u32 i;
 
@@ -324,6 +325,10 @@ iris_hfi_gen1_sys_get_prop_image_version(struct iris_core *core,
 	}
 	fw_version[i] = '\0';
 	dev_dbg(core->dev, "firmware version: %s\n", fw_version);
+
+	core->needs_seqchange_event =
+		sscanf(str_image_version, "14:VIDEO.VE.%u.%u-%u", &major, &minor, &rev) == 3 &&
+		major == 5 && minor == 4 && rev >= 51;
 }
 
 static void iris_hfi_gen1_sys_property_info(struct iris_core *core, void *packet)

-- 
2.47.3

