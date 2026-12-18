Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593230;
	b=obKESMvEkrVSKH7K9cgg0DC+ValKVHAQbp9SLJwktheuP12pZ0DUDOtuIXXmTJCxdter
	 H54SkMsthrz7XuO50Xjz1wtEmYF9htmEk78tlpxvF99pq4MxAa3cU67PHwobmiiAlPkXC
	 gufXC9NPSCdD3S3zUkgKpmjRxSyOea6kDJ8toi3BgNth27xFNBIkcF7bRxfuRbe8k/h5u
	 1f/hAJOj41ng5opc20LCbzdCgiFWu6PNXF90iRp5veilMOoHmXxo8/qPqYd/lIpvaKOtU
	 wBJwo0JefwVmpq8e6Jl8j7w86eA9AN++zlifLxNnW3Qtqr83ebouA92w4fd92rvtzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
	b=tfd7GaCxYUoFf/BrvTiLQiGFjT8BMMi4cwx8bri0w0JBqg60kJpUGZJFlOgMvzOGz6tj
	 bictQ0K9ghyrPSR9LPlHTUZyZ8ED9tUzRuPRS/fm9n8iK/BLLK2p4vHSo2thMy3WkWDtP
	 NwlPoE+3aIia2z3QLGtUmGHThH1fMsXPWohf3Ljf/DaOzz/M9leasGFL0bRg7h2+IwOZB
	 Bol9vxeluofLBOTMrrshCo+vxK/S4BjvhZwPnBhA0Q2cb1ZwVfVeiKlkdJUBFn6woxX/X
	 gLS1UodS2LVyE/P6eySKvFrf6iC7lFFPPmTPIQOjH85Kca05bN1JCeNr6EWishyEb/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAB7606A6AF
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAB7606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7QF479559
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=; b=h6kIt+rXKo5zOTXg
	lJnR48jzvMMYo0S11ASrueGBOLNl0GWqycFfb5b5kWRVED9Qfyyb0Ks7Ay8VBCOL
	NZXpGQlewMpWrD0hgI7ZYdg4T91iSIpjN87ozloNW8tfhJyaE+JUrOBc7eua8vOj
	2/S7sDb1Z9MuQq/lIJ5qGac+ThDeKaMu7bS6UT6y1fifNTn+xctqDI9l8mzmluos
	6tUTkIYctna24HJUseGJidNvfwkFcfzcCoY81COMwZqFxH/oG55pV8dncpJ1Xl3S
	DPqN1hksmCIl9L0HObxomJfrEZY87vZEkjjXmrgbVErnqIu9NM4zWD6AilC0wMbt
	hlxqTg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbdgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso117170585a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593228; x=1798198028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=TjgBqDBcTH1nIhWdE+z73W7I6Toge8FziFUhPm/vGF0dMWeT5Wj5gef7XvFFUcJD+3
         a7gyI6lFUcTvzWlzVW7q+Ljmzawyw43UA05ZMu56gMMa+q74NmFkI9C+Usb+FKrxRb2B
         POrKSOH6JE8L9boDj0k10fxYkQ/mPL9du5dXry9IQprGD9xmh/uAA3BDNNeZjFoB4o2H
         Ytsxbcu+SIdeCWox/E35PbYunIt15zOwvLK1Bd9QlQGlSg9pIhwO5JmOxgbzpqX8t4wE
         G+sFyZDznC7KIjZe5sO6O7dzz7/WbY7C3i/d+793BIKMe6ETNMMSw0r6iUdKvJ7ZYnAm
         3zFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593228; x=1798198028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=Owe31I4ZO8Ku87wBBvr/PtOMNBFy7NG151Tmpq70OhWLxxpIlTm2VKB5F5bOGPvXum
         6CRgj9rE+IF8hW67icO1cgpAgWgRG7lw7nVqPdG7iMffSnJxn50r8pAdhg/JTUQF1Qcz
         YATgY+moutIopzSC7+xnVvbjD5T2KFJV+ywdX66GS7zqA27LVyZYs9k/vusrA4suZTZs
         mfq1VAl56TatxJ1TS1Og4s1gBZRsShO/3g8gV0qAM1AZiLsRErd7SkO1FdLofIhavOkK
         rp4hW/LMaeBqnMehoDYM94o2p+lJvo7jdBR99HNTzW+MIWAkOICB7eRsRfmzLUw8XivU
         vHhA==
X-Gm-Message-State: AB4q+uGz+3JoSkkYOdAOKRcJu4a/gwoMI1+axwOPpcG9Crj3446P5Zuc
	S9Jqj1OjoGu8OeR88yhJ0CV5Szie1TCTHIzCuWdqUVm/AJvDHqr6CFwZPJ7lAAmHxe55MhA+fc2
	1cHwu3W70BMekklHeP6Gpff+Y1LL+7t9PG3m7QvjV7qOfYDN6b3MwOGC/rJH3w7LuGQ==
X-Gm-Gg: AZFdTZcpGYU5DextUCGo+qGI/5JpwQj7EVmC1JkXHpaNiBMb3VZzYWqWKrZcmVuCG+l
	iAnOjp9bkf2bIvUD6stgLMyUOnmg0COUpNkp4DZ7+DbqMkr0mmZdzRF+gOx0WZfa0TLKiUG5wj5
	eep3pYh9gxuXHxOHv2y1znPkaJ95RWOEZh47MDS274DCz1iNYcYuyboYcZGts0LwkWY6BiLEiGO
	IyXs8njKyJ/a9YZ67JFWQ5Ar3wTtagUHn2hl8xGR4gGmY+WxbMPW1beJtelBKoOdW49yQWHMeXs
	EItZDSPAcAJM43397zgvoZBzH9kos376KxjiHRWTgJeYHZSMH1QzaBqXyz0lmnatDG/VmrKLCqh
	SErpiHEEc9tQ7ULltdYJGsp4i6QSLyn+Zm7teKRn8JwdKTe4debH30RUgSLCHJkkrj2B/BgC3lS
	1e0dWHe+QzilsX+FfMWXWkLLLB/TANmWKnuQXvilweDbei6kNc85YKbrOdDzD2IO0F+84QQYmE
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198596785a.4.1797593228260;
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198593885a.4.1797593227707;
        Fri, 18 Dec 2026 03:27:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:44 +0200
Subject: [PATCH 03/11] media: iris: use the HFI 4xx minimum buffer count
 after a sequence change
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
Message-Id: <20261218-iris-sc7180-v1-3-2600d5dd35b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2674;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pucer/1CLM6/5xEJmMKG6FrWHYs4vmCsgCdnBlHc5+I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh/IugvmjijX1fwGoMriCg9SbuZ6A651J9ou
 Acw4/ecTy6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYfwAKCRCLPIo+Aiko
 1U57B/0QAVF8rTacR7hTjgeka0p1fq7OkTpS9Qps7Un2Uan3sL0+OXtLlzNEhEE9sUSzDdaajjO
 yV4X3oX+EuCr1w7dnR6Ndp3dMtEDri4CKkzMff4U8kM5Iw0oV+MB+Q6erdVkJIczSMVGgTJa6Td
 tG8t57SvK/zdzAGCckrKteID87Nx0JkIOGm2pGUa01mPq7lxc/cnuGkYvRH0yZVrf+gTeRMVb6b
 aQ8UFpFv8zbESHDM3oRxX6aBnOGYwcHKeN0IWGSOjhATYXwdNB4yUNUTBzy0gfG6ZcVsJ4Vzhub
 bjS5y1jXtvF7k4+YfJlBNjgP85ewG5hfNRczIv44yjI0Uy6y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXz+EvPW+BgO9w
 WzmtTcu0w+qmSJn383Xv5A/PFu5rXp1xwvLTtqRZAsfjS3AFzoT7rmYtHtoAr3F/RdpjnO4Vk/y
 XifOdrX3okHXXiJRSA9rg/SdD6T5jd31s/M8Z3AMQpk0H8rPElT4/f0k/kS2DOcRWPS5/34HIWp
 jCRbK/rb1eTEXT1nST/cmn/heKS+1N5PPMpcFdm4kz3TfJixOGAtFMfCW55Meg4dWZa17cQIJvs
 Agn+pUBO5yXYxC2TG8BJT4TKfK4iZancU4CN3UACZRRk8Pj21zcWlCd+bKnz9+6hj0kn4+PVRKN
 SW5gUFmu8oqLAoWE6DvQkoHO/qHwr+YmC8RLa/P8XGjFHkNc3YreLIDuWpZmpVfF9WyQgQ0n4Xx
 xwFCDS0WWqnvgr8sLGNuRAILpJbI/crAl4XmXjJptdPHmmRvDFvfgIWMpmEVGvdnwzPzwXj/YW7
 AjtxUvG+bdb+YVma82A==
X-Proofpoint-ORIG-GUID: Sqxs6gilzgxdoAOv1-NDyRic1-kFskaF
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25188c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=7rZOKkeLVQi7lGMphp8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX0Mu+grle+gE+
 ezIcRd2FOsb4YA9W49v7tCVwJXxB/lzOOVQncW2zroEu3vXjLx2qsPzUjc7GMX6QY/AmqFtFZZE
 QtmrKprfX6yaZilwRe9v1NGcTgMIg/A=
X-Proofpoint-GUID: Sqxs6gilzgxdoAOv1-NDyRic1-kFskaF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

HFI 4xx firmware (AR50, Iris 1) reports the minimum buffer count in the
hold_count field of HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS, count_min
holds the host minimum and is zero in the sequence change event. The
event parser also always reads HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS as five
words, but the SDM845 firmware sends four, so fw_min_count is read from
past the end of the packet. The driver then programs too few OUTPUT2
buffers (4 instead of the 18 the firmware asks for on SDM845), and the
firmware crashes as soon as the decoder output port is configured.

Use hold_count on firmware which reports its buffer requirements, as
the Venus driver does for HFI 4xx, and ignore a DPB_COUNTS entry which
does not fit into the packet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..b0e275125e3c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -19,6 +19,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct v4l2_pix_format_mplane *pixmp_op = &inst->fmt_dst->fmt.pix_mp;
 	u32 num_properties_changed = pkt->event_data2;
 	u8 *data_ptr = (u8 *)&pkt->ext_event_data[0];
+	u8 *pkt_end = (u8 *)pkt + pkt->shdr.hdr.size;
 	u32 primaries, matrix_coeff, transfer_char;
 	struct hfi_dpb_counts *iris_vpu_dpb_count;
 	struct hfi_profile_level *profile_level;
@@ -79,7 +80,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS:
 			data_ptr += sizeof(u32);
 			bufreq = (struct hfi_buffer_requirements *)data_ptr;
-			event.buf_count = bufreq->count_min;
+			/* HFI 4xx firmware reports the minimum count in hold_count */
+			event.buf_count = core->iris_firmware_data->query_buffer_requirements ?
+					  bufreq->hold_count : bufreq->count_min;
 			data_ptr += sizeof(*bufreq);
 			break;
 		case HFI_INDEX_EXTRADATA_INPUT_CROP:
@@ -94,6 +97,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS:
 			data_ptr += sizeof(u32);
 			iris_vpu_dpb_count = (struct hfi_dpb_counts *)data_ptr;
+			if (data_ptr + sizeof(*iris_vpu_dpb_count) > pkt_end)
+				break;
 			event.buf_count = iris_vpu_dpb_count->fw_min_count;
 			data_ptr += sizeof(*iris_vpu_dpb_count);
 			break;

-- 
2.47.3

