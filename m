Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091865;
	b=k5dWt+mPpAcwpAXZ05YV0DCVfZnns7RXOcnUVpyyUduduBWsTPJO/X6mPSuLMDHA+TK3
	 zfAPYc5wp+l4rMD5EwUHHTTPd2z6jUkoQ0TrgNGpRFfNZvT++U4s+Fp5P6wlsiEnSI7CJ
	 w0A1PeG+TngXlcaq9YirQ3G8pqOp3olDHq1ksZP4y7Lyz4BXIcTncpptGX0jOiWJDXEK4
	 PZXz7WJzwNzdx7dd1klWvRpf7I2if0xa79TRWywP9qsr0yFa79BNfgvKgR+ptySRjbNiE
	 yWSMpmCp8of/w73ARp/cyTET7a7bem5rwr3FMWk9djA6l8kQ7eoETAJQ09SubUsrz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=4ia0lfFky5xIS67YxD6oy26OKvFAApA91RjFsyJkF+g7GaxyDLg83bCMaFPSaXoUdaxt
	 4UR5yRbBG9s7Ick8yfRXG0jlvpb8lFIwmEfDmbLRgBGCzBmIe+qDfpceaytbaCO6C7thf
	 vRCuEQtGsITPYvz1wmkqqABmnqgKsbYYQY4unf1AoDYXDQ1z6NGxk9YzUfRseONYRv01r
	 wwO7Mb94YGiGxSwd9JzTAqeQuVqdyxY99Hhoj2wS6gVAS0uVzWJqnlTpC1q5m5aUy/5dz
	 9EPAujUz6kyl8X64PHtr9z+hMvyDjUkIEoa2l8i+/ZgZiyuCLlRL9nVtDtoF89J5YaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCgMeLK0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1B6606A337
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1B6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCgMeLK0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOTK3860140
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hf40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so2019741b3a.2
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091863; x=1798696663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=YCgMeLK03n/YfXwRtZf3QpHpVVVNwmqMvY57Hb+IaiUisWVZ6jef4iS5Jy2mrrcxUK
         dVZh0oHyv0z9R+R5m7cn80AX9TbnfnR+OWji1IB8SLOqXNeNgO13ARq2Sz5GgzMsYCNN
         pzZJfrEnTilrb6hAfkblC7GqarsK9oE96CWkOfXw1cX7/DNfoOa/hMjxq1YrnSLaDKup
         MSbnLGh6Q8oil83viuEoe29kmTSwpNyt8QLp9glU/PMnNXyB+3nfSo0oGYPrwrYIUDQe
         AMxii/Ea1z7Wr0WEoj/vZnevoz8DKWb+3PjHIEXqzoxH09poWYe/+akrYl/GvGDPTIRg
         ZNgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091863; x=1798696663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=tnMFc1BmEO9I1D2Lr1T/37Wrp/bOiQjTmWyBaUykN7yMclRfdvCJiQqmJn3Tbna5uB
         OMZ3h3W0lpz5frVDojA2jSf739Cxu7P82QXQPV/Y4CENo3J/AEIyuxdG1tDJN6jCvsMV
         Z9XamFjNikJqDwtBk1g54LxV9isCjOdxJif81AYs9zQuUSdf3mZd8GlnyU39yiEkyFIu
         Z3Y6+nPn3Xb0TQSaYeNkOT3F4xlTrlS/YDjWRmqn9TJndjEXv1NwZDN0tANKn0QsFnQE
         B6bW75IN/Q84lrGZftEMlyvPBxF+qN1FiBnZ2+NGMmUU6MZ0NeFzIG/Ags9boaHTTk4b
         TEdQ==
X-Forwarded-Encrypted: i=1; AL+hErGoV939bGJ0Sv542kPsgx0TyDt020mNQYTVRO/5hl3BIDRwR6h67W1ZEkyQjxNEw7CV34w2Oxap929twg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE36HpQKODBcMiUFR4P3PqaX3MnG+Q3rkm1C/VmbZLEW5SbKLk7
	V75momoYGS8kth7czizhSALTY0fQq7NX92R0tkGTLFf37xRHMBRSzukuxAApV2Q9+E3evShOAeJ
	4TRWEW4gw29ttkxRhAK0ZfDutw+UALJDDe9YayPmvcbQVD3fgpU4Y/XK+MAXPpvqrkw==
X-Gm-Gg: AZFdTZdRG1y15wcI2vg3ATvpOSnvIBB3yz27tiSGh/kyBaYUCSoLQ5sjQ+7lozciZqL
	Z0sMurD2YGcgQATnHwz7Yu4r3Dpr5H+U21t8E/l40Oeo1H0TGBr7xQHtvMot3gW5F++Yyv2cOhY
	B/ZJ4seRDiUodLIX7tkhhTYqH3e1uGBIgMwzwcVWDSkgNSNmaC9kftVNH79TcqjylnZGG8EeIHn
	5wtSRAY+rEnoGLltMp1YgLPSxA52+gRxfE0VSvDqj9PhNph6I8c1C0YwY7oR5+9iZrruoxRREYU
	M8Nsq/NcwVEA0LaU/57PoASnc2UMHE9VXr/lFpcECfAsXPJ6A3MZOLsyTsdKNXMyUU3li5hraFT
	Y64+rIsGRHi7bjWQiEowdMa/j2Gvk0N/OObJcWgLjnQf4WBXLlHJzWN8cO5IXHtSPzM/JdJc39Y
	v45hjqCx+NziuqyZdg2aM=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286424b3a.33.1798091862476;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2qDPMPYZrhmP
 WszOG3Z34B6YNOFw/FewiYCtTEN2qceNAdg6dC5LGDu61mEIPVH92lglXltbodlMrqbjcBZ0Fsg
 R2vEsLgN1NXxmxXcQ4xVZJYhP2mVKfD7jPBjaiWe+PYlT6ncniU6eN9NlJDsWgWD89nE6oNXnPB
 NQGqow+tsJs13YwzEGpTg2gA0iutzjM94OFP8EGsYkWtl/Ex2I+30VZ5cHlEuY3k19sgr0yxew5
 WV37eY/dEa/JmDBl9YBJG0BjwtXrEv/vF68F94pW0x/91S51OXRX64dc9IGnVvQeI4dZ5ohZPCm
 YWmqH12wTglYTGez7mp2yUT6/VUf4M0OcQD+avFumRJmmS1boxlWfUw04Wxnf+ay8BlAYabMMDd
 RO+Fo2YJLcyqEJmltSejSu3gZ8+lJikkSZkFja8M7GleQOirsEDSnwhR3Y7Xv7cTIBXIfqZfg/7
 GEOey5303dPPNhTpyOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX76ZUkS5le5OC
 xC4925C7McmAMSMKOiJ4U8/fjKj+70IgNU1xhjDyGkQN7VG6EIMdNujlNhP0roaa0mFeMi18pAt
 G2gp7Zfi66Lp+ADEmkzTLdatxb9mdvY=
X-Proofpoint-GUID: _eN0pxFMJu4sIykwAbVdRV1sN7gdW9kN
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: _eN0pxFMJu4sIykwAbVdRV1sN7gdW9kN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

