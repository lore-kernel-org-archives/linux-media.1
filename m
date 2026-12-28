Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436378;
	b=O/TJoNtFKgcEEY/cLmTY6CHDzSd/VMDZo7kYv7b8yvxUlBG3nC7+XX2MW+EB4Mk7ixpr
	 AQ3fyZ9iDnHJSC4Ep02UbJZbeBhQbg2vRzdYWNbkhOhMJjbPbl7UgzAiuv/mVZvb4vgrn
	 QlU/ifDCp8QVg0nB1vSMEG46IHXxZgyfRl6eRZUO+0HJ/FSBI0TH9sr4Eza12y1ynArTO
	 VJeI9Im1YzTKyx8MOzhaFXL3nNpUVV8Qff6usW/J9OwBMfSBqfN6MFOFqHkB8Kz5RM4Mg
	 1JCSX3nBaz4/D1tydJQxB6UhFN8Y9l9f//4vjL3RtOtR8eod8SKmpW46Ih6CdsxkBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
	b=WXSWDeLINq5EPHMdACufvDqvbrIxKQzDXbOEicXujcYcQ4aaPhzP8ACkNVE1Z8AQCz4V
	 NfwUokSioXW3BJHZNzFlx/5kDB0Zj52OiRYwvXkqRpEEZnvGdxwrYghQgJjwjlVnkPGXb
	 GEbSm2dDk6Am7BhFW0CUGSiMbaQ2hY6UpvdPQEBDIaa1VahDZxnNxd0coojYMMrSyUjdH
	 XF+kexV2i+wUL7AJd3qVxllJb2TiISsIv8riEuOjoXheR6l91xW5Dhjcf1GVvYGpBIIgu
	 0t1BnZ3+t9kZGGm+IHOVSwlEfyVqPodwbBNfLmpq/592PhPJACdyeuxaWaUdqA49+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrzvQp5u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C81A606A68B
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C81A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrzvQp5u
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pm9S3224572
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=; b=YZ29Yl3QC8DqfWmV
	gMPSuA0VeUQSGQeeRMjppl9O7Fgu66LurI73fWr8PBOjRxkeWhfZXECeFyZXLGov
	WzxzGXa5U4J9f0C3yu1KmeM+LMxtvT2BexzCRqcphtMmGXioYCiioR/LUCiLFLtq
	fPT/A7G9XhLE85zjVzhNxWuI8H1P1ItTeu9JYUpN1Y5ofjxduXCGrPpS7RmxicWU
	uiBSoBMwHQTp8J6ctWVC9V1EX2vyxdrQi3Zc5tX4p6JeGVuXWPWOuc9YHP7Kw8am
	8yCMxLH8IcQgKWfTrl5xH5prOw5Gr24qfJk46TaqpUsOhK+zrjKEHx2LDB3YM3BQ
	oLGUVQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh42e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso949680a91.2
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436376; x=1799041176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=IrzvQp5utG/wlwZR6+cB84f9Hnu/oR6HJxC2lD9CYb1hL+BU6+0bbrh/W7Cq89MWU1
         V7UuzMO/6/TBnENRyciO5d1j4y7BCyi6r9k+ATcJCY4zUwm/8kCZHxa2r6Z+GxpEeWZJ
         TPsjsV86hjdV1UdDyjZ2YRBpacG4cO9Yc3jFuQYyG5oQAcPiGT0+iOwiOKBu5Pvgay5s
         ncta5nL4zdsPqvjF+SgwXo1twkXSKJG1mIKJMFStTkIWf3AGvsTS9kFPY0gkpzNT23DV
         23zy4+43GGFIc/R4MPlvOZslfCcPCT2/RL4YJcLHY6byIBl1gOAjgkOUQbdvrfPwHSCf
         o0nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436376; x=1799041176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=z6JT/5Kie5XUAT8Q+PJbjkDS8FwZwlVj1E+YIgHF1KhDB6QLYqBo9YCgwG/dg3qzWG
         Yuu3qcdw2xaitmc1ncd7geBobMsSP4Bb0gJwNjA1eLvwwRyb/nv/iUu9wellTCIixtGt
         NVauKtmqPi6OiWhrp2SI6o1Ppm9d7aQ80ei40RyjxPmucnCb6FduahuVY+TO9mJ5eMkp
         PA1Ic0FzpGHL67LQ6twLieRwb4hF/hRb9Q711WOtaNbM+qg8XjdoUKUm0gwbmiC62XrS
         PrjFiSFCd7KZKS++md/6xgnsBU+S55UxTdUY3SxAsTRyHwtRW2ElhJgrPVY6u9thf3dg
         dztg==
X-Forwarded-Encrypted: i=1; AL+hErHqNcz32+oUMp9GmUte8EAdRBK50PRG+46A2FV/HL/5F+caVJdszcYXJcwEkRdwtOsBeiV3nvnKqiICLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMWNsb7bOs+/XhAVMLHA00hk7p9LKijV4yjsTRFtA+BHuTnvq4
	76rqsbTSsZ9ECB70BhgKetK+k91bqGue01V8Bml2XaPRHrW1vgWTZ9t5YbloghJDjN3MFiqSXFt
	TXrX4S0o5sMUHH0usqEXJTfn88uq4HFQbS1kzwcvBGvI28syToOkiLt/j/Va9mySXSA==
X-Gm-Gg: AZFdTZfpvTRaIIk3Zpls7yZYa/6FNOdoM0InuTMYynB3f7u6Wk4IvV8GGQtPrF76db3
	2yuh1NqhnfXtGAiimiaMD8pD4qtFyezUlKZcwegoVufqFI/JFzRWAHc27HuD9M6vacdPufP4uF3
	JdNHa8TITw5dO/G0fhlpKagvOWZp60XO1OE/teGogYirc7tnkDJmitk8Z0Ca+WzV+ur0yJDte2j
	HqxGv6yDhCSP/mBzVQJEM5jmTkEXWBIPWvS9CPcB6qD8Adx7ON5HH2OZ8TAi5UzpsaBtPdKK6si
	fUTFxD1Q9oq9aw3yUis7dO/8gmvRs7KEyBruv+zdxb6h2n/qW40uMUxkM54zbaCRRwHmdcXBH4P
	5JuQFQK38f9eP048bCHiO9DejPJroNWCLADFc+Zy3VuLFiKLjdXpSTTT+hkZvzq6Z0nd3IfbSqt
	Z/V3B8BUqlWJ7hvrY=
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190501a91.20.1798436375393;
        Sun, 27 Dec 2026 21:39:35 -0800 (PST)
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190465a91.20.1798436374783;
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:55 +0530
Subject: [PATCH v5 24/26] accel/qda: Add legacy shim support for DSP
 capability query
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
Message-Id: <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=4483;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=UxFM9bZhoRpf44xSdHRlnsEy7C7mErND8gmQe07zzBg=;
 b=qlDarN4BChmPLzA50hoWukLw/iBEUNJGYyboAax4EUiNM8uam9QDM3Daps+SJS93NVB3xUl1j
 iCVxmNdxuJOATTWt2Ft9P0wii3Wx0ZKPx2KdXJClBFk+QgeN3jPzIGX
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5+ZqA6CUR21/
 +OukRBEjDdbWsE5z6eMSvIpZakHJ6kb6F3N8CPzQ9Fo6BxNULmiVYBKzMKDHg+7HNVueeLd8hJh
 kbYVZsHK3bVXuUWT0lUrD5beAubJsKMgBFaaBu4z2CoBlQ98j9osW/VoOL2AZCoZzUc3o/dCKX/
 yZDBcERu+VfTsBjVgckLKKB/xsJWf5GKJcQe1cgw5o8XWa+RiTNqtNd/J7GwcsqLX6OmwI8P76j
 6zytmdVaxt/njb0+1JQuOfgrzmGbBMZa50Pn18RgTUjh22os3cHaI0U740/QKRQgODqA6DjRgZK
 oA526BNYhk5l+gkH+QtVEQAWlLugja/ZWen7c1AFusts9jDLlR4D8P6ZhiU1buwAgEMJ9LAUVtm
 ag+dJcfQ7dO4mdN7OPH13m3s8gdWSwlf96Z2qrcMkD9FPh6N+EqzV0f7wxylAVhk18d+WXhnh1j
 CZEv52VXGlNjNEhC45A==
X-Proofpoint-ORIG-GUID: qIaOR5j3WBu0MibkabAxia16l9CUlh19
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31f619 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=U4yWcFW1HpRfxSaVVWsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2zcYsOOugWri
 wCtiwxtebOnWzNxCJ1Bvt7wwsCp25WE9jJUDrYurHeOAUdU9+kq+OmrkEG/JViqOMyRCeCh0VCi
 avMeO3H/Z3x6YJ3JPK5jE1TSp7rzQoQ=
X-Proofpoint-GUID: qIaOR5j3WBu0MibkabAxia16l9CUlh19
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Wire FASTRPC_IOCTL_GET_DSP_INFO into the legacy FastRPC compatibility
shim on top of qda_get_dsp_capability(), so existing user space can
query DSP capabilities through the /dev/fastrpc-* interface exactly as
it could with the driver this one replaces.

The shim does not query the DSP itself. It calls the same core helper
the native DRM_IOCTL_QDA_QUERY path uses, so both interfaces share one
device-wide cache, one bound on the attribute index and one translation
of the DSP's "unsupported" status: a capability fetched through either
interface answers the other without a second round trip to the DSP. The
shim's only work is translating between the legacy
fastrpc_ioctl_capability layout and that call.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc_shim.c | 27 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.c   |  6 ++++++
 drivers/accel/qda/qda_legacy_ops.h   |  6 ++++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 9c2fd9722fa9..23587fc9cc8a 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -515,6 +515,31 @@ static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * args.unused named a domain in the driver this replaces, which stopped
+ * checking it once the field was deprecated. It is ignored here too: a node
+ * serves one DSP, so the field cannot select anything, and callers that still
+ * fill it in must keep working. attribute_id is left to the driver, which owns
+ * the range.
+ */
+static long qda_shim_get_dsp_info(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_ioctl_capability args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	err = qda_legacy_ops_table.get_dsp_info(sf->session, args.attribute_id, &args.capability);
+	if (err)
+		return err;
+
+	if (copy_to_user(argp, &args, sizeof(args)))
+		return -EFAULT;
+
+	return 0;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -602,6 +627,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_mem_unmap(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
+	case FASTRPC_IOCTL_GET_DSP_INFO:
+		return qda_shim_get_dsp_info(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 7865f16dfc50..f4b68e0954c9 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -192,6 +192,11 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc, args);
 }
 
+static int legacy_get_dsp_info(struct qda_session *session, u32 attribute_id, u32 *capability)
+{
+	return qda_get_dsp_capability(session->qda_dev, session, attribute_id, capability);
+}
+
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
@@ -205,5 +210,6 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
+	.get_dsp_info = legacy_get_dsp_info,
 };
 EXPORT_SYMBOL_FOR_MODULES(qda_legacy_ops_table, "qda_fastrpc_shim");
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 8235944dd35b..468d827e452b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -69,6 +69,12 @@ struct qda_legacy_ops {
 	/** @invoke: Run a method on the DSP; takes ownership of each @args[i].obj */
 	int (*invoke)(struct qda_session *session, u32 handle, u32 sc,
 		      struct qda_legacy_invoke_arg *args);
+	/**
+	 * @get_dsp_info: Read one DSP capability attribute. The driver bounds
+	 * @attribute_id, so the caller does not. @session only names the DSP:
+	 * the attributes describe the device, not the session.
+	 */
+	int (*get_dsp_info)(struct qda_session *session, u32 attribute_id, u32 *capability);
 };
 
 extern const struct qda_legacy_ops qda_legacy_ops_table;

-- 
2.34.1

