Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593233;
	b=WIHA0DP5OFvbUKNKFvkrpUUA02tJ+ydUjd9qoehdVvyhd5aoWQITu3ADFbsK18pSBW6+
	 z/AT/43zkVJXzZd4k9GngtEAZwqwzc76noYgMmXTjdEOeOZCQIZ6IX97Gwo0+ZMVev2bl
	 9aV5GvUVYdtzsJRbR/qSmS/X0qtVxVg+Age5ySxJYkgO/axiiG7zjHJ+q4Qehq5Mj0i54
	 Ersr7V9fEJoUivpNnPGF/RAJlcb/LFmEhV3GELzdWyYWqaMopbhfFsRXUFJb4i5ElynGd
	 aWlTtRwo8vP/kzuEYxIQmSNMNO/4PNeVknUvTXvYI/tAy8WiQeF/7rtk08hVv1443IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
	b=dCIH+fWOyaaujHfh/jcTSnys3JWDqzg0gQyPy9ErOy1OsUnvIeStdRmD8F2R9oqeYaVO
	 XKIUHMEUQzkpiiqDCFkYe7y+PxZjGTuw/aD2kZ6tgNSuLw+guCnDO2OXzSW+g4h4xuvGf
	 jKGMiifw3XnJjeF6BIH6YkguWF/5BeAR+M18aPCk9mPAkVLHmnTVCbydMHRa5ZN1GFJrT
	 60iphm3VuSRamqG7SzVBDbIsz866d0AbAucX/GURVZWme4IJ2eSD68mk1jYZf3kLhnYzW
	 lCvEruOEGNovQ0bKWk2sFCNd6ZlQLYAaPV6d7k87tTmBoQo/joCwPudxO/LjXwTlOEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDsIoE1w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki0azt4U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8F606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E8F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDsIoE1w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki0azt4U
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8m11844802
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=; b=XDsIoE1wf75xh/fd
	CFtX4+U/N8PIrc3n6O0WJSwmWlJhfEslKkMdlX4Wb6kUkvDQaMMbfz3tLLGo3ntZ
	B3j2glzVNdQ6v44vpn5u9jhvkKPGuuft0OrqKH9k5NHQeXYsHZ6m2jvnn4aSEI4b
	sK+b4uyajcBfcAmr7LgZAV0ApZRhuF86aOPS8D6FyNQxRDgn8a86EEH9pv6WjacS
	PRXX7+slPIxWYkCZfEXYWVPWxA/aYrqd5hKENmb6FpJzKwVzJvPjInxco80sev00
	KgKBV5MnpTGd/yeTq3s3ztn2RvhlWnGEJ6jJxDQtoAuD/uzdftErLAGqUOEvdDZc
	zl1KTw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp17a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so336911585a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593232; x=1798198032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
        b=ki0azt4UVpsfd89vJr94yAuQDgwZNZhdzcjPQt5YzOuABetOjReg2yjfPQIVv1g4lx
         nLgU5USHDrGB0F2X1Q339pNrlWl1U/gjGjdjTV+mNm1luI5y9/xYPR4nonb7HAYcGUmw
         NoiWBKDVALi+9HRKmcs9af6aWgR/sABAkpDeXm80eA7aKlj+Xp9ESXIYn4uakAUWWZwm
         /uYnLlOTVbcMd0q/0qtnBpbvgw84Ai4RylOBcJ+megzqMLdFQlfHUdQYH0AYSviVXQZv
         H2qQqmjKKTik1nFo7fMTB3am0FquyENfR7BuLq5sPRroZJhJpwkzZdo5F4GbQCYeXqHx
         Xqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593232; x=1798198032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
        b=f6ZP2yuN/Mh+g8fxiK5TXcyjCW3RaU7MPlAjoiEho9Tz/uwicXHvJ4d4VRJ/GItirX
         J6EY8QEklC9ZibjGC3yFa0baXTTDebbc+caPwTtkYH0tJNrnKmc9WPlE3ex8VXAocJVb
         1JTriCGBgcXP53P3pZU4cRwz/fsiuW2es7Aantuysyghl0sRIXjajHPuWu05e18Ei/jW
         hNXiCiSEquA7hO+d+in+e0DxuZ6EI+3+ZraNhvuAaWo1MuzZRG59Vv4C3z++THzvDjLy
         KFS4VZoXSdd+e2bzHb6XSyvA45jmG1YceXoYQ6bGT8V+AUS6kUOWxVkfE+HGW0kOvgOg
         a75A==
X-Gm-Message-State: AB4q+uGqfi8bSbW8G08cvzgBTxoasYOg0Qq8cRtYQwNO0C1O1wwYUULM
	YMCizSQR7fQfOUIEXRa634f58sibEq0yOor8JIN5+NNFR2FlZiUPI+1qZpYRBEmMzV6/rVWvoPr
	vkDWmq9J+0/H1yZc71HcO1Ie14hV1ij25WmP9jlJBkb5FqvmZvoxrDlUbPn1eM1AxbA==
X-Gm-Gg: AZFdTZd/TkNyqgCM4O5t68DioxRu1GfbNws9/cRjaQsvkt24U/Gv9ms+c/tPyc3g965
	by2hQrJIqCu2LjpguW3/XSje1Xk69yS+IbBJ4cJnVy21glIqHwcCTI6cgCzUz4k6YGgo45LXXFy
	mU3kfrcl5BDYROuivfuvMPPyPYfxTU4JCXPrvagKzd09GDMmcus/2UIen7gFdbqPu5WiYJQOajE
	t2gjhmSBmL4ZmDRAyjaLkdYWb518+i2oO2l7xHZKDsOmR1Ko/TPGhqTZV0CMoeIGKkalRnfbtaq
	NZaUTuyx6vGBmGIpgf28di3hj+ngMKDPBZqdiAxaiffmlv+FWhExMXguF1njnHA8+airboMJceS
	cDtIc+/P6JPX7AwO2fXRxzFNm8zKoPyjgGbyYfM5ejeqdlRgjWGySoln/ISprrmeBZUuSyikjOL
	Yn8plVAUiwNEGYOxq+vESinclSoeQAWyiaFV9Zu0sPwtLgOuM1nMebiEdIUu5Kz4Mh/qkLvA09
X-Received: by 2002:a05:620a:44d3:b0:93e:920c:c00e with SMTP id af79cd13be357-94f10f57628mr897918485a.21.1797593231674;
        Fri, 18 Dec 2026 03:27:11 -0800 (PST)
X-Received: by 2002:a05:620a:44d3:b0:93e:920c:c00e with SMTP id af79cd13be357-94f10f57628mr897914985a.21.1797593231184;
        Fri, 18 Dec 2026 03:27:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:46 +0200
Subject: [PATCH 05/11] media: iris: refresh firmware buffer requirements
 before allocating buffers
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
Message-Id: <20261218-iris-sc7180-v1-5-2600d5dd35b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3669;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mq6DDw0qEbaQaK4lltkxFjuNuxNyyx1VchCwYSdC3tU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRiAv51x6mSTJcrZpFYssFhAPluISusYBRlqL
 QVHuP0bQNOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYgAAKCRCLPIo+Aiko
 1TV3CACeni1nAreVWYo4KjGpJ8gDDv7ARociBLe1W31CQX0h0a9hMDW2G1HJTHAXEdG6km37Usu
 7Cp7hJEeputz8H9eDNkQXIS7it6LpAAkPf+FW21KokNJQDKpF8gmIXYCgkm9FuFMAO/6RscOwc9
 3uVLkrHIKKC3QCgIHaKCDqmw5ZsinJzpXJh08JJA820FoINDNaynrT2H42So9g4f39EX9KXQVfZ
 4AcQ037kfHcuMdDtlfIsrUnjMnfBbNWPQUj6yrAvwZ2E1IyozocTFnSdfC7UYaPOdAIZlrcNjOr
 2Ij04fpjugN10Mns505BK9g+ARhE8r/v93+GoLbq1COgGQFH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: rIHlDIOwI9zvlK1ySZ1kMzEjz7tM2mew
X-Proofpoint-ORIG-GUID: rIHlDIOwI9zvlK1ySZ1kMzEjz7tM2mew
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX024EXw/Lqb48
 cjMfub1XoYV453MO5SIfTisGgba8UKL06Nhhvzdb2+FT/pwp1uCvGFZczEJ0YYYWzxawwC3thgM
 JJQQn3dEpmiut9R6Nyk0XG7f15pJRayiJbjkyRfkUzwxLNEdHLFS7zgxpAilEyT5iqwC7gfCW10
 WBeUkMHrFPWGRfa3xraiXq6PkRtx/3vk0numVqGIzDZLYyVDA2Xbh8OMKEQKFCRb2C4PNYaVSEb
 ByS0hJJL5XTWI2kjliDjSPZZsxycLPAEejzs3uUYZCQoxk06YvN+vgJWx+FXhZ01GpdFvAGctOb
 MW2zC1uvCVfvytzCAaqmpQsSI+eu53m1ITVUJ176bPPDODPumo67OSEilBt90ICLEdkSWC6vMci
 08T/Opk8nqxP7LNK8ezXmpbZUiGNRsMP+frk9OW+xsRjrwQZj+y0wmn1IsWyUrd4ldwHDieKs4r
 dTP77Lm/bGuz/7H2zwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXzVRcws/WHHks
 sk6Ao/QH6E1UCqnTqpcIQsY0wz6f4zAc3QTAkKXebTpiTUNx/U7Xvz5JbQdLyOcQ/exmSdhDUM4
 Dol3xsFz9EgIqkq5EBfhJxvSaDWZ7Ls=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251890 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=4Id_DhCTrBUtCc9sxsoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On platforms where the firmware provides the internal buffer sizes, they
are queried while the configuration parameters are set, before the
instance capabilities such as the work mode are programmed. The SDM845
encoder only asks for the SCRATCH (bin) buffer once the two-stage mode
is set, so the driver never allocates it and the firmware runs without
it.

Query the requirements again right before sizing the internal buffers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c           | 4 ++++
 drivers/media/platform/qcom/iris/iris_hfi_common.h       | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 9 +++++++++
 3 files changed, 14 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..bcc4c5feb4a0 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -518,9 +518,13 @@ static void iris_get_int_buf_tbl(struct iris_inst *inst, u32 plane,
 
 void iris_get_internal_buffers(struct iris_inst *inst, u32 plane)
 {
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	const u32 *internal_buf_type;
 	u32 internal_buffer_count, i;
 
+	if (hfi_ops->session_update_buffer_requirements)
+		hfi_ops->session_update_buffer_requirements(inst);
+
 	iris_get_int_buf_tbl(inst, plane, &internal_buf_type, &internal_buffer_count);
 
 	for (i = 0; i < internal_buffer_count; i++)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 9bc5221bd0a9..71cd5edeaeed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -122,6 +122,7 @@ struct iris_hfi_session_ops {
 				    u32 packet_type, u32 flag, u32 plane, u32 payload_type,
 				    void *payload, u32 payload_size);
 	int (*session_get_property)(struct iris_inst *inst, u32 packet_type);
+	int (*session_update_buffer_requirements)(struct iris_inst *inst);
 	int (*session_open)(struct iris_inst *inst);
 	int (*session_start)(struct iris_inst *inst, u32 plane);
 	int (*session_queue_buf)(struct iris_inst *inst, struct iris_buffer *buffer);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 54abd4550117..08eda68b8a99 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1151,11 +1151,20 @@ static int iris_hfi_gen1_session_get_property(struct iris_inst *inst, u32 packet
 	return iris_wait_for_session_response(inst, false);
 }
 
+static int iris_hfi_gen1_session_update_buffer_requirements(struct iris_inst *inst)
+{
+	if (!inst->core->iris_firmware_data->query_buffer_requirements)
+		return 0;
+
+	return iris_hfi_gen1_session_get_property(inst, HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS);
+}
+
 static const struct iris_hfi_session_ops iris_hfi_gen1_session_ops = {
 	.session_open = iris_hfi_gen1_session_open,
 	.session_set_config_params = iris_hfi_gen1_session_set_config_params,
 	.session_set_property = iris_hfi_gen1_session_set_property,
 	.session_get_property = iris_hfi_gen1_session_get_property,
+	.session_update_buffer_requirements = iris_hfi_gen1_session_update_buffer_requirements,
 	.session_start = iris_hfi_gen1_session_start,
 	.session_queue_buf = iris_hfi_gen1_session_queue_buffer,
 	.session_release_buf = iris_hfi_gen1_session_unset_buffers,

-- 
2.47.3

