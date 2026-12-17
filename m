Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533356;
	b=lqtYXh/UrY5p97OGRROkgYIuTFi1A6TCj5iCsuwbwM/8CnF9jZwIIjAVSMS9s+CxKxAy
	 1NilauomNeAacagR/jJtPz80Khx5M9tCkGncrshLl8HV+CxbK06fROEYEnhefQemGKZRI
	 IW515kW1CRTyeZz8z5Au4MwDMv+pszxfD5YlVvEhaCZPYWi4hk39pZl2IEd8jBXKReSa+
	 /Px1h7gcyyLYx1C2mR71+MZJdovdCT5bB+8MI66AjtuCHWcvwCtExKBvnN63azchgRC9e
	 NKLhbn+08GmmvieMrN0ZvGfgtsz3iqMHgrhoroCCo9VlsCjwrN8Kaxf6mVMLmn1TOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vt7PADDHW8nXtp6hjxkeigNOK/wgUEh8Jepapu/zZeA=;
	b=gvnMwbbKt2MEXGwVjHuOJ7f8pIKkVtfdJZESxo1gpYZ2PhGF7ciuO+dXhrZj1azAEZ3c
	 0ogNbHExmyrUQIa4j2MPB/vrc+Y1Dh8wXohzKq+O+bArVmWNTz/bGsGodaxYbrslF902a
	 n2kdwzA8yqFhUdImkYQvBxIaYOJvo9Ov5KqS5wqZSRTQtWT3LL6ws66kwnFAPpPc7P5qR
	 cP5FyVwXDzGzj6Un267i0gR6D5zIVVsTOYqv2vxOcToFkX3POiyjPp08evab9bZpALc6L
	 rSIwx+zE6drDlN4mUyVtMVLayrAWrqvgDz310BN65mFE8jZsIEmKcI7ze3sP5OcxC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eL2+cfsx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GPpVYR9J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D115C606A68C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D115C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eL2+cfsx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GPpVYR9J
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMFWH1264288
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vt7PADDHW8n
	Xtp6hjxkeigNOK/wgUEh8Jepapu/zZeA=; b=eL2+cfsxjoTkpefyUsSBPcf+KK0
	L/FqZ0g09nnMqypGnF+MpXHgzrf8Q/k+GrFAwdp3f553anlNChq5f9RYUBAvjUU6
	xUzZYutOHbH4AJKj11QUm7LqLEush/7mt7VLF+TWuwUN7dBfaJgSoc1lrndx6S+l
	im/OCDxBykJH32686mwgU/VVyNJievyJF9Wp2t/WdL5wIBhjBNcMsvdXYVAupVIr
	CWY95qTEOdA9IQ0WI3M3skWK0CJwUFIs8hB7TMw04LuQl911kHj2wjcEk5Zp+562
	uwq4r5ijVD6cQ/K/kJZGi22d8a2X01aDI8eWgv456QhG8spNv/6pVNT/8tg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310cm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:14 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso792902b3a.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533354; x=1798138154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vt7PADDHW8nXtp6hjxkeigNOK/wgUEh8Jepapu/zZeA=;
        b=GPpVYR9Jr9xkaJBk3jmrtbJx4lsP74G4GrV2sSFvDT+KGq4sT4u62VEp1p7jwUgaji
         BDCxatAJ8AIX8EUS8gmFf2jm3iho7s4FuUHiaWjF40SRNG+JCWwGXL20Qiz/YzHhNIhq
         bFx/azap6qbQk1SybdNWw0DiA6NOLLhiSDYq/zTExqiuR2ndozmZiJZXGhMgtRYdDPE7
         P1DFh4KlQ4oAJrK85OSwwOsN0JdJ4Wdn7C+/Wg+ezi1LZBglVRfNHh02oHhRCR3kJrys
         i1h+zvjsSpNZiLQSaoUbVc99N7BDJvH6PjieCZc4YdYW1RFl3waDIo8bgw9eCKVJBw80
         382g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533354; x=1798138154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vt7PADDHW8nXtp6hjxkeigNOK/wgUEh8Jepapu/zZeA=;
        b=zxljGRBobuAVgiCV6Im4JZtjmoLmlbaL5XDrsnTE65wYNGFIy/AvkZ0QSjvKDkbtai
         CVRnoc4acazaO1y975oBWfyo3DM37NvZC6q+rmAdrVebPTgS0/z4KNu1qAmU3XraX+V6
         xqobO9JMOMJovVTCzK8kLO9M+0Su5MSJtcxEyoGbfyLHTF05j1rAgvGf4t0oRBr9DINB
         H4TO/1WfpyynzV379O8fqIndATmvvgeSmwNHhwfnVKZr6LXgSrrHKgQEWK87Ws5/eI+t
         s+M4xIwfoFVO+QZJxUNKZRjRG5UFM2xtrvLx6xQrQmk0Y8j0M741pbITtTpLFHZZwEZG
         7o1g==
X-Forwarded-Encrypted: i=1; AL+hErHSh+C6MMMS7R8HzuhxIKBvlcGsht0JxyUzQA8hK6i4cMTqHtYT4IQNW85h04HFfyYXm33Mhk5kKabYzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFReW8DylRxZiGcmRY2c/EA+z9lMeAKJGiUJY0TatmNS0PpHJ5Z
	t1IG4BQRDiX4TC8xr19cQX8bEM1dYa8uLdopNijhUQHsC7tvD/JidmtMB++dGcp7FybJlfKtYj+
	aKfI3BJpnMFT8940GruUN5dNcMxrLO+tkjBPIgMqnwmnsXbZc7tDLe2DBGTgb7M8ENg==
X-Gm-Gg: AZFdTZdjejK48+WTLusTDJsVO1QFLpfv8UcViDtcbXOqLtwxHqpT7otQpuwTqZn5ZBh
	hGoROH+e37jtnKOG4j55sPHSECXji19TN9XXb0Z4+TF6rl8W6KlEMhRDBoNsRh9DBloWAV1tj0W
	BjRmWadD5zbzstjDPiNVrZNT6P5gbITuS0igHMRvrPgJM1AymHZMOxDtbTfGbIw/vILTb3COxqr
	tGC8K2g0xMMPgG/sWeBBbNyvtbHLZjXeaEQTPdJSBvKIaGNh1gbFiwj9eeQbtFPU3whlovW5tm/
	cO8i/zBiAbiF52axaztutBZEI02OMbIp6heu61PhI4zEE3WNyJpHmWAzwcFyN3J1Iz5EXApijWJ
	Pr0xF9gFrNPmKNO8Xqmj9vPRaHkUHarePfjfxhR04RbKMipHJ9wVPeDiJyeIF3wqoD3bffJF3hv
	bLppyUsvNoe4LP
X-Received: by 2002:a17:902:ce84:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f548cac094mr23195605ad.64.1797533353642;
        Thu, 17 Dec 2026 10:49:13 -0800 (PST)
X-Received: by 2002:a17:902:ce84:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f548cac094mr23195395ad.64.1797533353110;
        Thu, 17 Dec 2026 10:49:13 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:12 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 21/36] media: qcom: av1e: Encode frames and drain the session
Date: Fri, 18 Dec 2026 00:16:09 +0530
Message-ID: <20261217184700.2460913-22-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXxwOieBfmqsXH
 c4i6kLpcVmr0WPxZA/B7MLVI+xCOZ+9T7zlSr0FtgecV+rpJTR4Y7O225AQMjpopNnw4aT06frC
 WNz+Scly6u46tC3T7NVfzyHH2v18lnY=
X-Proofpoint-GUID: AkN_k1STUOIeyg7VImC89j0tu9ARakHr
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242eaa cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=NkmnZJfH-xX0FnWUDfIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX8sYVuxB2XfbL
 zNP1nEwaCx/x0ylSEmqxqL0uWgxhZLLNsWg1dOn27DfC74fMwA3/a7GPW3TKYMaY0fxH5m2KKA8
 woIjzdk26QSZWiK+w31X3wxcFqH97Tsq+gtgoH8hbvUxNDIArR+HdVsBICzrgTtepeBPsP/F3fT
 /dyNIxjtf2h/0wI+1wh7bfdLM9wWm8MmUUFRqaCB+qs2etlaBu5fuhY5CW38tGcNWRW9AjzP6hF
 1UES71qG7SiYmK77r8CdwuZg1/F5g5Lr3GzNPF4aK5iT0qFOWh1xn+GpQ00RvmLZtEJVqdh/cPJ
 NuZm0YPEUGqi9DR/p3jgXWhZlaBG0ROYEZiK9XG0la8W/mkOIwqZpAYxrDLXlZjw8np3VaY+qAC
 oC3W8skvwsQcSJCd2q/uyBuLZP1mideuvXbSEPQTeYnOgolbgeXOxgGQYFS7hXQHRMqURk4r3XY
 mYFG8pHX4CNFNcm5XCg==
X-Proofpoint-ORIG-GUID: AkN_k1STUOIeyg7VImC89j0tu9ARakHr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

A started session encodes one frame per HFI_CMD_SESSION_ENC_FRAME: the
input planes, the output buffer and a tag. The firmware answers each
frame on the MsgQ with the bitstream length, the picture type and the
tag, and the input buffers it is done with. A DRAIN is answered after
the frames submitted before it have been returned.

Add av1e_session_process_frame(), which also sends the frame rate,
bitrate and key frame changes made while streaming, and
av1e_session_drain(). Forward the frame and drain responses through
av1e_session_ops.

The V4L2 mem2mem instance that feeds frames is added in the next patch.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  44 +++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      |  23 +++
 .../media/platform/qcom/av1e/av1e_session.c   | 166 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_session.h   |  38 ++++
 4 files changed, 271 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index 14c3b5748f2a..8ddc98d0a7ae 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -166,6 +166,7 @@
 #define HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE		15
 
 #define HFI_CMD_SESSION_GET_SEQ_HEADER			0x02000001
+#define HFI_CMD_SESSION_ENC_FRAME			0x02000002
 #define HFI_CMD_START_ACTIVE_FENCE			0x02000010
 #define HFI_CMD_CLOSE_ACTIVE_FENCE			0x02000011
 #define HFI_MSG_EVENT_NOTIFY_2				0x02000020
@@ -251,6 +252,47 @@ struct av1e_hfi_cmd_get_seq_header_done {
 	u32 reserved[6];
 };
 
+/* HFI_CMD_SESSION_ENCODE_FRAME_PACKET (HFI_DX_ARCH_VERSION_DX11 layout) */
+struct av1e_hfi_cmd_encode_frame {
+	u32 size;
+	u32 pts_hi;
+	u32 pts_lo;
+	u32 input[4];
+	u32 input_offset[4];
+	u32 output_len;
+	u32 output;
+	u32 output_offset;
+	u32 tag;
+	u32 eos;
+	u32 qp_packed[4];
+	u32 reserved1;
+	u32 encode_done_data_size;
+	u32 encode_done_data;
+	u32 reserved[9];
+};
+
+/* HFI_CMD_SESSION_ENCODE_FRAME_DONE_PACKET (HFI_DX_ARCH_VERSION_DX11 layout) */
+struct av1e_hfi_cmd_encode_frame_done {
+	u32 size;
+	u32 packet_type;
+	u32 session_id;
+	u32 error_type;
+	u32 picture_type;
+	u32 output_len;
+	u32 output_buffer;
+	u32 start_offset;
+	u32 dts_hi;
+	u32 dts_lo;
+	u32 pts_hi;
+	u32 pts_lo;
+	u32 tag;
+	u32 skip_frame;
+	u32 ltr_frame_info;
+	u32 obu_size[42];
+	u32 input_released[4];
+	u32 reserved[3];
+};
+
 /* HFI_EVENT_NOTIFY_DATA */
 struct av1e_hfi_event_notify {
 	u32 size;
@@ -270,8 +312,10 @@ struct av1e_hfi_pkt {
 		u32 payload[16];
 		struct av1e_hfi_cmd_start_active_fence start_fence;
 		struct av1e_hfi_cmd_close_active_fence close_fence;
+		struct av1e_hfi_cmd_encode_frame enc_frame;
 		struct av1e_hfi_buffer buffer;
 		struct av1e_hfi_cmd_get_seq_header seq_header;
+		struct av1e_hfi_cmd_encode_frame_done enc_frame_done;
 		struct av1e_hfi_cmd_get_seq_header_done seq_hdr_done;
 		struct av1e_hfi_event_notify event_notify;
 	};
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index 8c3ecdb9db22..01827b97ec06 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -258,6 +258,7 @@ int av1e_hfi_build_cmd_buffer(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratc
  *
  *   HFI_PROP_LINEAR_STRIDE_SCANLINE	struct av1e_res_reqs
  *   HFI_CMD_SESSION_GET_SEQ_HEADER	struct av1e_seq_hdr
+ *   HFI_CMD_SESSION_ENC_FRAME		struct av1e_enc_frame
  */
 int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
 				 u32 cmd_prop, const void *payload, u32 sess_id)
@@ -266,6 +267,7 @@ int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scr
 	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE;
 	u32 host_flags = HFI_HOST_FLAGS_NONE;
 	const struct av1e_res_reqs *res_req;
+	const struct av1e_enc_frame *frame;
 	const struct av1e_seq_hdr *seq_hdr;
 	u32 payload_info;
 	int ret;
@@ -293,6 +295,27 @@ int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scr
 		pkt->seq_header.seq_header_done = seq_hdr->done_buff;
 		pkt->seq_header.seq_header_done_size = seq_hdr->done_buff_size;
 		break;
+	case HFI_CMD_SESSION_ENC_FRAME:
+		frame = payload;
+		pkt_size += sizeof(pkt->enc_frame);
+		payload_info = HFI_PAYLOAD_STRUCTURE;
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
+		memset(&pkt->enc_frame, 0, sizeof(pkt->enc_frame));
+		pkt->enc_frame.size = sizeof(pkt->enc_frame);
+		pkt->enc_frame.pts_hi = upper_32_bits(frame->timestamp);
+		pkt->enc_frame.pts_lo = lower_32_bits(frame->timestamp);
+		memcpy(pkt->enc_frame.input, frame->input, sizeof(frame->input));
+		memcpy(pkt->enc_frame.input_offset, frame->input_offset,
+		       sizeof(frame->input_offset));
+		pkt->enc_frame.output_len = frame->output_len;
+		pkt->enc_frame.output = frame->output;
+		pkt->enc_frame.output_offset = frame->output_offset;
+		pkt->enc_frame.tag = frame->tag;
+		pkt->enc_frame.eos = frame->eos;
+		memcpy(pkt->enc_frame.qp_packed, frame->qp_packed, sizeof(frame->qp_packed));
+		pkt->enc_frame.encode_done_data_size = frame->done_buff_size;
+		pkt->enc_frame.encode_done_data = frame->done_buff;
+		break;
 	default:
 		return -EOPNOTSUPP;
 	}
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index 8962ea74a46e..2fcd626aabbc 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -304,6 +304,8 @@ static int av1e_session_send_rc_prop(struct av1e_session *sess)
 	if (ret)
 		return ret;
 
+	/* The peak the FW has, a dynamic bitrate is checked against it */
+	p->peak_bitrate = peak;
 	if (peak) {
 		ret = av1e_sess_send(sess, HFI_PROP_TOTAL_PEAK_BITRATE, peak);
 		if (ret)
@@ -417,6 +419,87 @@ static int av1e_session_cmd_stop(struct av1e_session *sess, const void *arg)
 	return av1e_sess_send(sess, HFI_CMD_CLOSE, 0);
 }
 
+static int av1e_session_cmd_drain(struct av1e_session *sess, const void *arg)
+{
+	/* Under core->lock: a STOP submitted before this one wins */
+	if (av1e_session_get_state(sess) != AV1E_SESS_DRAINING)
+		return -EINVAL;
+
+	return av1e_sess_send(sess, HFI_CMD_DRAIN, 0);
+}
+
+struct av1e_session_frame_args {
+	const struct av1e_enc_frame *frame;
+	struct av1e_dyn_props *dyn;
+};
+
+/* Dynamic properties, the subset V4L2 can change while streaming */
+static int av1e_session_send_dyn_props(struct av1e_session *sess, struct av1e_dyn_props *dyn)
+{
+	struct av1e_session_prop *p = &sess->prop;
+	int ret;
+
+	if (dyn->frame_rate_chng) {
+		ret = av1e_sess_send(sess, HFI_PROP_FRAME_RATE, dyn->frame_rate);
+		if (ret)
+			return ret;
+		p->frame_rate = dyn->frame_rate;
+		dyn->frame_rate_chng = false;
+	}
+
+	if (dyn->bitrate_chng && p->rc_mode != AV1E_RC_QUALITY) {
+		/* Raised first, the FW never has a bitrate above the peak */
+		if (dyn->bitrate > p->peak_bitrate) {
+			ret = av1e_sess_send(sess, HFI_PROP_TOTAL_PEAK_BITRATE, dyn->bitrate);
+			if (ret)
+				return ret;
+			p->peak_bitrate = dyn->bitrate;
+		}
+
+		ret = av1e_sess_send(sess, HFI_PROP_TOTAL_BITRATE, dyn->bitrate);
+		if (ret)
+			return ret;
+		p->bitrate = dyn->bitrate;
+	}
+	dyn->bitrate_chng = false;
+
+	if (dyn->inject_key_frame) {
+		ret = av1e_sess_send(sess, HFI_PROP_REQUEST_SYNC_FRAME,
+				     HFI_SYNC_FRAME_REQUEST_WITH_PREFIX_SEQ_HDR);
+		if (ret)
+			return ret;
+		dyn->inject_key_frame = false;
+	}
+
+	return 0;
+}
+
+/* Frames and drains are accepted from STARTED until the session stops or fails */
+static bool av1e_session_can_encode(enum av1e_session_state state)
+{
+	return state == AV1E_SESS_STARTED || state == AV1E_SESS_ACTIVE ||
+	       state == AV1E_SESS_DRAINED;
+}
+
+static int av1e_session_cmd_frame(struct av1e_session *sess, const void *arg)
+{
+	const struct av1e_session_frame_args *args = arg;
+	int ret;
+
+	/* Under core->lock: a STOP submitted before this one wins */
+	if (!av1e_session_can_encode(av1e_session_get_state(sess)))
+		return -EINVAL;
+
+	if (args->dyn) {
+		ret = av1e_session_send_dyn_props(sess, args->dyn);
+		if (ret)
+			return ret;
+	}
+
+	return av1e_hfi_send_multi_payload(sess->core, HFI_CMD_SESSION_ENC_FRAME, args->frame,
+					   sess->id);
+}
+
 /*
  * Linear NV12 only. Fills @r (input layout) and @bits_size, with no session
  * so that the format ioctls can use it.
@@ -755,6 +838,56 @@ int av1e_session_stop(struct av1e_session *sess)
 	return ret;
 }
 
+int av1e_session_process_frame(struct av1e_session *sess, const struct av1e_enc_frame *frame,
+			       struct av1e_dyn_props *dyn)
+{
+	struct av1e_session_frame_args args = { .frame = frame, .dyn = dyn };
+	int ret;
+
+	if (!av1e_session_can_encode(av1e_session_get_state(sess)))
+		return -EINVAL;
+
+	ret = av1e_session_submit(sess, av1e_session_cmd_frame, &args);
+	if (ret)
+		return ret;
+
+	spin_lock(&sess->core->sess_lock);
+	if (sess->state == AV1E_SESS_STARTED || sess->state == AV1E_SESS_DRAINED)
+		sess->state = AV1E_SESS_ACTIVE;
+	spin_unlock(&sess->core->sess_lock);
+
+	return 0;
+}
+
+int av1e_session_drain(struct av1e_session *sess)
+{
+	enum av1e_session_state prev;
+	bool can_drain;
+	int ret;
+
+	spin_lock(&sess->core->sess_lock);
+	prev = sess->state;
+	can_drain = av1e_session_can_encode(prev);
+	if (can_drain)
+		sess->state = AV1E_SESS_DRAINING;
+	spin_unlock(&sess->core->sess_lock);
+
+	if (!can_drain)
+		return -EINVAL;
+
+	ret = av1e_session_submit(sess, av1e_session_cmd_drain, NULL);
+
+	/* A stop, an error or the DRAIN response since then keeps its state */
+	spin_lock(&sess->core->sess_lock);
+	if (ret && sess->state == AV1E_SESS_DRAINING)
+		sess->state = prev;
+	spin_unlock(&sess->core->sess_lock);
+	if (ret)
+		wake_up_all(&sess->state_wq);
+
+	return ret;
+}
+
 /* Fence completion: wake the submitters that wait for space or for a fence */
 void av1e_session_process_fence(struct av1e_core *core)
 {
@@ -862,6 +995,24 @@ void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *p
 	dev_dbg(core->dev, "MsgQ: session %u type 0x%08x flags 0x%x\n", sess_id, type, flags);
 
 	switch (type) {
+	case HFI_CMD_SESSION_ENC_FRAME:
+		if (!av1e_session_pkt_has(pkt, offsetof(struct av1e_hfi_cmd_encode_frame_done,
+							reserved))) {
+			dev_err(core->dev, "session %u: short ENC_FRAME done %u\n", sess_id,
+				pkt->header.size);
+			av1e_session_error(sess);
+			break;
+		}
+		if (!ok)
+			dev_err(core->dev, "session %u: encode error 0x%x flags 0x%x tag %u\n",
+				sess_id, pkt->enc_frame_done.error_type, flags,
+				pkt->enc_frame_done.tag);
+		if (sess->ops && sess->ops->frame_done)
+			sess->ops->frame_done(sess, &pkt->enc_frame_done, !ok);
+		/* The buffer is returned first, then a broken session fails */
+		if (flags & (HFI_FW_FLAGS_SESSION_ERROR | HFI_FW_FLAGS_SYSTEM_ERROR))
+			av1e_session_error(sess);
+		break;
 	case HFI_CMD_SESSION_GET_SEQ_HEADER:
 		if (!av1e_session_pkt_has(pkt, sizeof(pkt->seq_hdr_done))) {
 			dev_err(core->dev, "session %u: short seq header reply, flags 0x%x\n",
@@ -878,6 +1029,21 @@ void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *p
 		dev_dbg(core->dev, "session %u: seq header %u bytes\n", sess_id,
 			sess->seq_hdr.len);
 		break;
+	case HFI_CMD_DRAIN:
+		if (!ok) {
+			av1e_session_error(sess);
+			break;
+		}
+		if (!av1e_session_transition(sess, AV1E_SESS_DRAINING, AV1E_SESS_DRAINED)) {
+			/* A stop ends the drain, the FW still answers it */
+			enum av1e_session_state state = av1e_session_get_state(sess);
+
+			if (state != AV1E_SESS_STOPPING && state != AV1E_SESS_STOPPED)
+				dev_warn(core->dev, "session %u: unexpected drain done\n", sess_id);
+		}
+		if (sess->ops && sess->ops->drain_done)
+			sess->ops->drain_done(sess);
+		break;
 	case HFI_CMD_OPEN:
 		if (!ok)
 			av1e_session_error(sess);
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index 9b3f5a197e70..d5bcf770f737 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -11,6 +11,7 @@
 #include <linux/wait.h>
 
 struct av1e_core;
+struct av1e_hfi_cmd_encode_frame_done;
 struct av1e_hfi_pkt;
 struct av1e_session;
 
@@ -24,6 +25,9 @@ enum av1e_session_state {
 	AV1E_SESS_CREATED,
 	AV1E_SESS_STARTING,
 	AV1E_SESS_STARTED,
+	AV1E_SESS_ACTIVE,
+	AV1E_SESS_DRAINING,
+	AV1E_SESS_DRAINED,
 	AV1E_SESS_STOPPING,
 	AV1E_SESS_STOPPED,
 	AV1E_SESS_ERROR,
@@ -62,6 +66,21 @@ struct av1e_seq_hdr {
 	u32 len;
 };
 
+/* Frame encode request (HFI_CMD_SESSION_ENC_FRAME) */
+struct av1e_enc_frame {
+	u64 timestamp;
+	u32 input[4];
+	u32 input_offset[4];
+	u32 output_len;
+	u32 output;
+	u32 output_offset;
+	u32 tag;
+	u32 eos;
+	u32 qp_packed[4];
+	u32 done_buff;
+	u32 done_buff_size;
+};
+
 struct av1e_session_prop {
 	u32 input_width;
 	u32 input_height;
@@ -86,13 +105,29 @@ struct av1e_session_prop {
 	u32 max_qp;
 };
 
+/* Per frame changes */
+struct av1e_dyn_props {
+	bool frame_rate_chng;
+	u32 frame_rate;			/* Q16 */
+	bool bitrate_chng;
+	u32 bitrate;
+	bool inject_key_frame;
+};
+
 /*
  * struct av1e_session_ops - MsgQ events forwarded to the V4L2 instance
  *
+ * @frame_done: HFI_CMD_SESSION_ENC_FRAME done, @error set unless the FW
+ *	reported success. Runs in the IRQ thread.
+ * @drain_done: HFI_CMD_DRAIN done, all frames before it have been returned.
+ *	Runs in the IRQ thread.
  * @error: session or core error. Runs in the IRQ thread with
  *	core->sess_lock held, must not sleep.
  */
 struct av1e_session_ops {
+	void (*frame_done)(struct av1e_session *sess,
+			   const struct av1e_hfi_cmd_encode_frame_done *done, bool error);
+	void (*drain_done)(struct av1e_session *sess);
 	void (*error)(struct av1e_session *sess);
 };
 
@@ -134,6 +169,9 @@ int av1e_session_create(struct av1e_session *sess);
 void av1e_session_destroy(struct av1e_session *sess);
 int av1e_session_start(struct av1e_session *sess);
 int av1e_session_stop(struct av1e_session *sess);
+int av1e_session_process_frame(struct av1e_session *sess, const struct av1e_enc_frame *frame,
+			       struct av1e_dyn_props *dyn);
+int av1e_session_drain(struct av1e_session *sess);
 
 void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt);
 void av1e_session_process_fence(struct av1e_core *core);
-- 
2.43.0

