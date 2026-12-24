Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091853;
	b=YmschBqeKpHj1ewVo3qHE3OcnhvPUuTptesU9gGQn2oK7yA4qXMXPRRe2QsFy+Tu+bof
	 jqRCdeJGl+5Ju9cimPKARJrPaUTa5CKyeC2UyQEYsJ3VQ4ThQv9MQImxMb40Yul8BCHF1
	 C9mwdyb8Vhn2WtM5OUzKnYzzdrMWIBAmd0w3jolXyghVTlUvUt6p6GPlWzZfPCs9uR7s1
	 V5f88r5E/HR59nGoHsAQsAD3KsxrKOdFK/2xBfvfP+cTxjQeiEoqWjkxGGIOw9hKOzPDb
	 MrzJxy1WauJYzW3YUmn749I3Sreq5CLKo/xdlXctxr2ybcb0TPMdfOSvq4dIfXeuzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=1xOc6WlIyHdvSxhWRbQ9x3ZDQDcHBsTxutWrh6f3eTF4U7di8mZhpHU9mAVkch+dhbET
	 r/+SOKKo2+a2xs3XtvRq2vZBN9FwR9VSSW7tVVae9j0c6eHOgy0c0JoCjV+4IwjZnVUG6
	 FZBNHdMqnorb7Knc5cDppnhmCihySRd7eMhtqIfOJqVp00/dhLq55wOCYbxEyxwr4NVOB
	 NuR830xRxHOEd9452mUPgWt1f+wACBmFNji30qVFvkzchJFmvFG7XkCXKz0l/tiHhno7M
	 YenY8u3O5NJBG8G8T21ZbYkxsI0ict1+E6vLbsMTcDid1OGULBVRujMg2zdkZQIvyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA3C606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SJkJ2769484
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=f8naPzHt5idwRPmw
	U4ZBZNAATvKRYQvJHruDGHE4nEMS5RqtCRTpQ38bRn0QUDmrekGwDTZWczsuNfcK
	CpQbBeOHwpko6S57zbqBpHObjioQXRhbVPX4KUBbep1Ohow6NbAw/mMgunTN5AvN
	7BmyweFWav5tYd+pY12N86pYhVS6sLl7sE8IgBBLlVA5xWupxvRAg0jAPqVUgJQ1
	GQV+bdgAPaXfqtJbKaDvYUYydhZEkxuAlwPgV7Vg0G/8kl/yZP5qHuMvVcr3BLcD
	DFoKmtngCLnwJn5E8RsboBhf04v5j8yMLQQ2kHHSexbn/P6ryG6NLbk0yzEcTSXD
	Njk8Yw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bu0px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso1499827b3a.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091852; x=1798696652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=XNgtiq4GrxHJ7Bkwmpmk6rBqZp8etyPbNtoHvm0fTfRxLPWehtZQ+iCwji5K+hYbPr
         8WZmsOkjHERGDdxPS+6OieQZ8H78MsfU9Q3cfQdzVqlGN2/0e3B9EaG/TK9RczqR2KMp
         Kml10GAozITHwjo1CdaI+RNJIH0Wr2SqHxS9Aw3rIc8e6SGkGeVQLB3v2H5PGisL2dOT
         okawwsA+xHvmb3U/6RQ8t/L+IUorxwg+0drSW1CC8z75lry0+z6I4d9pNIpBxUOl0DVd
         cqH1HZw3u3y3Y/XSY+T36/A/qx/0oWksRS7RvlewoSzlOtSt5LgImDPDspvIOuzkaTCg
         fG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091852; x=1798696652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=l3I74MTjgO2MIcrwJCJ2CnnYVcdpDd7YO+pCW24oHHhI/hf8AmCJD83Ju7tDUYBvhF
         AvtfZw0e5v2iD0mTcaq89irDoGnk7C6oAz+1oL8/ybESzB49y2FO98bLpUbi4H26rtI0
         WsCB+hox37XXqJFmwNGDkI5uTK0bFoKCsV70GY9ISuExllZgWphSJjgp/Xj4RAzwKJmX
         ofiY2LPBeB1Wt4vmwSXi+Af0ha49achfEJroRunj1jV55MaUHqqf3ygGOtiioALC/rX7
         HAc7tDM39LI0fhvutd2ci0iSOWBC9/ixHsu2f2SkdGGbPpuqYmSD8Sf1oQAWH8iII5c6
         OlQw==
X-Forwarded-Encrypted: i=1; AL+hErHQsPB6Lt/UpHpmryOp9QfztyPFO709rRGHYZDRzoJiJNV/l/vQEtYr8wHc+XhdIDweP5PW6Gs+17jjeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyQznTIgsUM680LDc6C4N4r29zL+rCMhiamihNAdLqdHogkUeL
	ho/KH7DrZIM8PERypsDOk3Km+PUX+/d+CTuwIR7SktHtIjdnqsm3M+GeQrRfJyXa+5ng3pRQeJi
	+45qe1OV2ibfn9+RJVtLrk21K4Cj+hIKpw3v893VhONIVWhGzcLYPMH7R6dWPIjsSlA==
X-Gm-Gg: AZFdTZfHaXyweMxTeXqfp3hS8a3Rzgv2nty8kmnklbNSxgKKtYuoD4VWxlWn4mvNM9e
	HHs5WtJ6Xsf5FPetWYzIo5Tn2+jiwAc71uaBGdCchhfHrUL0yYA3GQFvSH4CUP8xIIwqrg91LAX
	n86hG7byWATII2tsTZGgQmjQaQlB464+03GyHkZ6w9Xc0X7SAhDhSAZ7FF+Fp7v88fiyjcvOlWk
	zbHZcFLkMKjOo2hyTfgLqCaeC0NZoQ21J2yH/RVKzSjWZA8vVcbI0/6KzBtVUKyIJ/8KFfsSgdF
	cSLUPDMCzE9Y9vHQiqonmPHzd+zG6pxqCYzUQDem1DZaM9NyO0oY2gv24KZbzJlRudCbG0Xk+dJ
	NJ77LyfNubR/c7O8nqXItx+NttH8UnYm3vQoBME+xuzLU6Z2Gx9kFE0rTAlXhbg+eLKsM8FsPbv
	Y6WGc8u141JS1GP+j4A08=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193870b3a.47.1798091851731;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193843b3a.47.1798091851227;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:30 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:01 +0530
Subject: [PATCH v4 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=mjuTU8sOv7RxsoIPJv8wpKpTuPIOWobERPQEeiyXFB1hZL+Kjx3s1jMSaCH64qzBd2N15Y5dO
 X7QihErcitCDO0RToAs+lm2qHRD28YKx1DtOnOhgNE0YvI2Ng/Y+dfk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-ORIG-GUID: 9v2-7XUmjm2uhlQvpAmqddRpkNSlolsL
X-Proofpoint-GUID: 9v2-7XUmjm2uhlQvpAmqddRpkNSlolsL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9l2i51p3tK0X
 cZ6bdE/sHVOwFLgu3lAFN6DPV7Mm2OBbLAOHfL7I6LDNlacen6OrVrM9XOKpvaTJkMFOECHvy09
 6fkihn0C00UM7LjPx2dlKGM21eawotI=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cb44c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXyw2M4pl1VUVx
 LgmjhhM0vYCn/5QIEJAIpSzzqMt9Dr/lgYiDKxe2PeKbzRzPAgpPdPSSACGLqBwujEVbhqw3xU5
 qUZ3yDQ4OPBUueUYQYVOl8lUDyHTng+BC0+F/2QivEOrRFY05futTeqJt2boFPz2V4erqqk/BWE
 F57Bk7Tv8CyD4LNtG6QjUQwyBzZdA0g5F59L7dAL8+3zLVG7S9HJ91SEqwWzS1YvHiOz2aj0tp4
 bcyV20zVPxE3Dz5SRXNpAmKrl7wURuLQ3JZYgxtcmv6jE+IybDGE2wLClBRH3LaiD5OK07VNvJa
 6Z+2zg5qnpgmk9+v6Tq6hcojWbYEOOxNSscFzqNKFzQmTmTovAP4ByeA8D3CnVfWJXwc6R0CKar
 FgRE5KTOFvQtRuw0pHRZ93fAl49l1ETV1Hrlg9sK68LS+mj+QgEn0z87HQJyjepeCQrIRAVHRF0
 jm6N1QTTjgErst+CqQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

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

