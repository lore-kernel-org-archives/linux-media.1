Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330328;
	b=K86/jzYklJZrnZN8sA9BR6OQ4foO2qolklCU76ny9dziX0gdsMUxL7lK/OGN7wHGDzZ2
	 /zvYJJOZRRp/LLsVdjK7HoogYgwXJ8QBkP84SO0ivC1CoBefSMRbF1HTG5b38SrzVQc7V
	 yct01g7yYyNJRWSUKhUbGO3ODH/Z6JMLnJokCFSL4/sGkd67PUDGz9Sp3FTA1HkcgH4RY
	 dHCQbYK9dV2U/ubff0GAN7fORM2Xw0V3R7UIjCnbaloGHRWMpZGIUxk3VdhN7Z05GLNvB
	 BZlnnKSdRuabKFwPiYlU3HKe37KCWv58gPmURmWeFcroW3JMlNpxCGgX52ShXa7sCkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
	b=Qq9Iok3qugDBt180GpFzHHqTsz++CPBkNXuPz/nPZPfM/bwjdizpIQ+e0cMFCil66yqI
	 rtTbLrD9K4swQXFxi3LThfHwwaMjHmIIpzsFI6yy0mHCKmzJpxrUe5YwjNRn0Fft3YCgI
	 Kp3Q+14HjZXH32MUIg8WLdgI9NW5oBxV9OSqMyoAWZhIvgny0BFRDeyZcuNJpiEcvDp64
	 t1XHdMKrTttGRobz8VUPjwJbvW/pbaLvafLRULr8/d3eAdPtjaNB4me/T7nITa56R/XIV
	 G34VsUyhL6jf46PlQKu93QRnYY+lNSAy5daDONwo2gBWbL6oUN7jBw/Cfu/lkqD6q7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CE260A2620
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CE260A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98EhV2170529
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=; b=WA9XP3Vwzrg/lmPJ
	KEAmvo3yFp3F9Hyb/Iryrgi+7sylmEHP454IQAqSEAP1/PVNjSh2U5eV3QONh2YT
	AbKrA4wo3d5X/Tz9JTiL88u42fPVHV6Vy5yCD5jkZSuVAmz0ndgqQZFNZguByFlX
	PhPI+SxQLMijQfzeRvqOFrOMWzrVqSTZyCl4IeLnH/RLyqrk64Gp2skMweMNCE3q
	gHqAM6eUQb0anwncr07k/1c4Fyb0GZqZcjWYcABpd1NYmUb52E/ZvsPGnTm1Pf1E
	Alha3EGcwgGTWY7deo1MHyCeUPl+ViGdxdtqwgD8lyzjVJUeweN3EEfHptTcjMxg
	aBXvwQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9t6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7878161cf.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330327; x=1797935127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=E833P90tkrAOZwqYzDMnKQ6vDij3xlcD7vXntOWpPIV3uHYUWDuCvnyy1Da8ZnzdOT
         q7zFDivcghxYZVYXpdvb7Ep1P24IdMBRxvTg57IKxne9uNWkZ8w2NwVDqhlEhY0lF3wO
         zThGZ0EjEHZPfF+QWviVFfYV+4IV8mAZCUrOV5WIeZC/7RitBAP6PW3aTKL6HmIbLoMS
         MOU1irrGmUyEpb84tzPdZwHr+0uze9wDvWRfLivxt5Qo0Rzv62/hluC8pxQCZWm3bjTe
         LVl51CLLeaxsPYwhTUjboq+sPWH6XT/0GIDxk4QrgMdBKgDHXeyMGT/6mVWjALH+CXWl
         nbxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330327; x=1797935127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=FITyY5fYIUqCyLEzLeUrYr1tPEMGeOTa/lSOEq0/bgkhzZrnNNzmH/wU0VcSuVb2vN
         FqG19HXAow/SR+g8EtW1Gcd559Ggjc07uQdz3Hx+iU9SxTMrqxp3bESEyrQ5u/3Q5D4G
         O+bYuk803WFuYwzC5HU5dZWHe/yuOUfeJrFRtsPuaSbWf2Cu3TwsizNyoCguVYTYLxzf
         /ABr649yabiwFVHADvQocXKby2W+depba4btlSmckFSmngsUIKPj/zMTPBqW9LFKgno9
         /je4gfL3hd6RqRPNdOCKlLhfgz6zTT4NutcuZZA5nD0Zedh9QxWoI4d3PGOvjHowt1WR
         gWgw==
X-Gm-Message-State: AB4q+uFhIvHT2gjyZnZaNwk7ax1lS8rgooV9AccEeAesIhw3OGeYwle0
	ut9oa/leG1N6586ul7Rzhw7VPYtxyKKK5tQHMQsT3HatG6kJ/8Ez5LyJWMeQ9cj11lQ+dOLO4HJ
	D9Ds7dUK6ekCa1OR3R2zI6rbQm3+Amy7Acn5gSC8khCh/0zTI8qXw7WTk8iaJQxIgzw==
X-Gm-Gg: AZFdTZc2N1LFrKei0WO33JQ0E0qbg1GzypQFbAZOp0zqgWRK6SkufjGEQgugIBvh0M0
	PQ8w7mpOePxlND02d1BTYjsa3jX/4fXRWZJ1e9KxIiO79u8VG92RwZ20Vm+zaHsBvBvtWU/e94s
	qTnfi0aetSmqkJ9w0ibXJvs2V+qnJVqGUgmwIADJmMBsGOjWI6ISRwoKrPqz3y6NH5pvThFvq7m
	6D9j+XcBj0ZXVuRgGgDFllcD6VgJXKXvQ3ntlGgYGiIet6laxYzsE6UR/Q6l2zgP5u1JQ2f4VuL
	W+QKbFjudRRRCrO+pZ1LOSqlaDdiN3duRCJJJPYo+5arCTuhopjUkCTRO3YunXp0PdlwhWQNJY8
	9hXV0ydMICsfjpKP8Ei+LH9EVXC53bQB5udMetk41q+uPAgmFNRZ+wQvvT39jh0fYEOj5moZG78
	+KPusPA2TQe6b3cqwEJHPI0u9snhz/xD0+VXElV0LnHnSoMuXqhvMyy0H/+g+kG94UDyZx/dh/y
	RRXgqAvRiXqoHuc48GwlYZNIJgS93KzT2NYcPQ=
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344671cf.31.1797330326695;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344411cf.31.1797330326182;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:24 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:06 +0100
Subject: [PATCH v5 15/15] media: qcom: camss: vfe-1080: Report the address
 of the current frame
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
Message-Id: <20261215-camss-hw-ts-v5-15-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxCSDwaJ9HSlQ
 Lfwh6Zp1XFkpcUOcwImOqpGRQMW+/JgQREZ/qiEc74jdw/sm/PvWWciLrBxSmr59GuDRet5H88z
 G4tZ046MOPkpHBwjZmEGBNpXKh5jExk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211597 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=uexMIrN4u8wg6xRLgp0A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: tZdYgJaGq6Hqd6hsLRKOUz-09SRBShBH
X-Proofpoint-GUID: tZdYgJaGq6Hqd6hsLRKOUz-09SRBShBH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX6bJ10DVwi09q
 A7/Y370JIfKpIPf5R9tMe8V31PbldVgO3qDuvIF/xNRvpfROE89kFIwo6ACcUIpLuaNy7wUCouQ
 yTYFj/spuZnwp+o0AyNIFH6gxdRwo/sUuGXFZUn2BGaMeCFl+G0WM7HRed9MpnDOiwXvze9INkM
 p3oqNtdkeTFPKr9zA+CuzsRzWGFNF29Mf1WJ4G84v3C6BflmEtuN/UBplycx4eaUzg1oB6DIZ7c
 AF4/GZt24FjlTxpzoKLIMuw/VT8QNcB8k5kITxZbIbSPYfOOoJG6X7Qx9v7UxSkxrMNMnZV1FEO
 F+qC5GI714oJhj0nSKZ6fIbkGkNC3TMHhNof7ja9s/s01yWes7jSxz6Z5XAkSfAZ3kdq0gVIfAP
 J6O0cCwMdQAMTvGsyTY6YQD+CCGe5fkb7yrCIrlj02mARDBkZ0cKRPmsyZgDgq0j38i8OPGJyLy
 RGpFavrRlpI2AOZA6/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

IFE write clients report the start address of the frame they are filling
in their address status block. Implement the operation reading it.

The bus holds addresses in 256 byte units on this generation, as the
VFE_BUS_WM_IMAGE_ADDR programming already shows, so shift the value back
before handing it out.

Not tested on hardware, no Kaanapali board available to me.

Suggested-by: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-1080.c b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
index 68798f13fbea892d1e37f396a57c7b7f5f8d22a2..4460af03d3b55f4f035eafae1a9091087d61caa2 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-1080.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
@@ -43,6 +43,10 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x560 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x564 + (n) * 0x100)
 
+#define VFE_BUS_WM_ADDR_STATUS(n, k)		(BUS_REG_BASE + 0x590 + (k) * 4 + \
+						 (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME			3
+
 /*
  * IFE write master client IDs
  *
@@ -127,6 +131,19 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+	u32 addr;
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* The bus holds addresses shifted, like VFE_BUS_WM_IMAGE_ADDR */
+	return addr << 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
@@ -209,5 +226,6 @@ const struct vfe_hw_ops vfe_ops_1080 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

