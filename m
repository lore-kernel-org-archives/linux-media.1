Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611186;
	b=ZI9b5n8MPseYBN9axcpFpHp0POzm2oDLKzjkypsuCPLGV4S9JUhsmIaXzDfBN+XhOaRB
	 QNSUHd+iLi0dDKuHUmFz41ydEZyaGd82Vgc09Q63UaHDx8mAHcjavAVC0+wTtKAm54klP
	 sQHnk0nusXKobhfLwhC2T0rYDL7BlvlHPpdWgLXmVQ4KADyqGNMXqI5qirJXheMcf7d/p
	 1FyS3gpuUagiYqHfgo0bKq3iOcn9iIM8bdEeN4Q2SGYqb5gMVwB/y/iGb7qcjNOhsG8/5
	 GULHo3TSaI9ygNnoTq/9x2jJUHw06ldEqbD9zmoRCWNS+gFEIiMY8LfXl2BJ60IlMVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=QnXVlDHrDihZis0uun9GjFstJgK433fj6Sh/x2o4/7eJAhXqm5vAvUeBlFJoXTW35o88
	 dNl7vJAO2e74ne35wD7/oVBnINSLTybgfhZw8GdJfE5miTMVx7Ggf7SFw5rLI+QBOogUq
	 9VcwuZW1+7m2BxVizVQ4Qe4obXM6D+YlIrSJJBMvyGaf1ydQa7bG5PID+NIInig7cASq3
	 FOKJdij075RTi7k8dpu7cFTPg7b4rmZaRLIRPv8yfP+o40uEi7bJvcHlYX9eTZXFx7AGq
	 Hs84JAW3Rmqeex8+/6eahAeDj/fXK09ZHgYFHMVHYlrRn7Qn3U5qhNUFgstttPZjGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAC2606A688
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCAC2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z63B926000
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so6083312a91.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=kQFtnY1ovylky1y+VOraBtLpwM0qaMMhwitpEMZvCu8OabTCzbdwIdFlsoEqcAscMe
         HDXIFIpWlY/InGY8uCiIJ0vfxExewMhhxeROff2PWOk2tKp20Skv/HgR0+a1rwUgdOYD
         egSmAd/XfauuBx8PYcMqKzDmcwJidYrhOkypSKlmkmE0aF1cx3C1rvUKaUO5Yq670YbP
         sQ159BJLreBtVTSy3Uvw8saq2POjEWWniJp/x5trwxt7L2ECVzgy6IvlELj8nZFXItQs
         Vz6Pwy7DcjHdQPKO45xjKN7VY1D5tqZqFBgyBTZ6toVZJgDq0p656BHnyVsohCWBF2ZJ
         Wgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611184; x=1799215984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=rTbYoGlwH15yv42i8rlaRPOqouZv1+18Z0o7MH+OmvgiuLT1VYCNpGvXsuFbppBHPw
         LFlYpck9ClEDuVul0crgWPXLEh9tZmQ8/87ifHpFziIunG5Kms78nmBhq+OgeN+RZx/l
         3pF4BQlYLowKoiEfbCHpcxhABFo6AdbkKgBF+mM4i2aU0+fSWMDIVq8hA2HrdXTogo2K
         pDz7G2o719s4pWJ/uWk7JmiQI6zSAx1fZukHOffqUzYGS+bd2tnr5OcwvMrB0klCRJjW
         k/cm5hwewfuhNETQ6s9eKdgvCRfk/e8E45EOzO3qx9GdGWy6NyB4k4kybxUXAncHUrT5
         tP8g==
X-Forwarded-Encrypted: i=1; AL+hErE6mH1yUcdyXaRRSEvqr29SNeAdsF9nsGvEPQW5Eu694mq07+5VbztxEkbuobE16UX9JSA9nqiMZ1PlpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gJ/KtkVsuqR9VlHZocYNoJGtYnrwPlSC3qx+GtZpeWWiasSB
	hSjRlbhoQ5K2nKHIkA29q5euFX8ivFl576gRE+7iic98wNMNiYi9yRYejQ4mQfcBBaDrfIakbOC
	9epLt50zp7krtFHRLhlahwVe4iNR/ysmy1DT3n3ewHMS0+X8B55hRTWIhrOTJ7MK4KQ==
X-Gm-Gg: AZFdTZdSufeL7Rp6dVAxNnb31E4jB54LAXzyDLOIOsAGaH1HO/b3cbTF6UNTY3xlSn6
	7xxVkTfIcDn8iMQzZxDQr6b5AzqX7BLHr9AMm0aid1zWYb/yja+YRetewcuvbDcr8Ja7O9VmMPl
	BAYPpUB5j4C6n46CaswtgzCwaJ+MV5tzgZNKWcF6YMgV8CWXilaccQ68mguldt13meae1ljpsGa
	tHNBQWWvqr809e4LeLOYiWcgwPzFixbJc80dogV1WOhpoau9FElD9CLKVV2XNUFgcqtGOUgNtK0
	0xfdW9ui/CxiZhozaavG83Dj6j2683d0XFSnzMbyyngJYJ+fPpqnauP1+9T7mggCTH7qJDQuvJv
	SV4p9cLWiibypxylDAUXHr9CUuEZwcem2FFKTWtccwINiZ84GjfyrghnUZXrhsEd0/b9RW+fpJ0
	nXLo95R/ZVK4DPId836gY=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315671a91.54.1798611183527;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXw551I13FezH2
 yVJkCXa+V1DLRr4DWzA93GfTkJAgycOwyXywoERS0N1MQPwMbRqPIyKDIdN64Ods5M/i03H3n3y
 CszzsvumG9e+icXYVvdefhJjU4cNtGGCEEoiT+pvm7BHFuDaBW796hTBlY63m0xJlF+g4lniuFD
 RGpFwRj343v95z9OX/eF9aRzNUSoNSVW/msIors7jjLglwnsCJeu6q17iKuB9K/CY3W+5c9uJRc
 w+dl4G57F9MRV9/Zbwi3XXbVrb0VuhWTUvLab8h4rPMM8df8jVP1T82tCMbPc+AyQY5HhfS+rkI
 FPlWgCohsInQfX8v9wbC0e37XVok+nOqjFTMEU6AnsTuah9HNoh1ztHRaV6EbpfcEZ1xRI1HRGO
 M8KyFcAqEpBV1txOv1px8OkPP1yj3v1j72FPK1BbTLGzlsNZYi3tgRdnV50uZn7m0MJkeqEeLf7
 Ohp/1CY7ZyArhKlPAXQ==
X-Proofpoint-ORIG-GUID: BkfOOdbinbwg6WOuf-GRrzecNXor766P
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/4hXPu7zTW8G
 RJ3vlluhXPXayPjwLZXeTyGJ6JN430AIOczn3mkpAzOxzdMus5PdTcKqIoNgWr2NvtGNNopbwz5
 Yx0hLaPhi/FzhFZw7an+HpwBRQ5C4lE=
X-Proofpoint-GUID: BkfOOdbinbwg6WOuf-GRrzecNXor766P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

