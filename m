Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611196;
	b=pX9JylV1zDdzn/QgYluraSEGTx0M9KYw8dgv0u5xzVoDSLVbUqyCAWt9MK+J9kEdW5ZE
	 tzm/22MZ/4/VlJZni3G1u/2oN/2cjwWWjZ4fJ7TmnAIOcwKZWmW6VnHXJa4DNvHMBLQaA
	 z+3krAdoYhxLuVxWDlhwIJJrKWMaVhX0eDt+YwHXHiiq/kzbWUErIB6sVk7RliRLK5pNl
	 BCl+0HfVthcCUIaXXaKVUntlcVQRfa7QfIVcA3ybntYash3pH9/IeqBu/9dMcbCUnigsM
	 M+/XXtIsi/t2HxMSBvLPbN7ZU8N+LCz7zAcqmLaZV4d/4B/SDllhyO8kdaEmxiMc24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=Gj3BNOIF/kdwNwdhbgJ+8kCfjE+aNtK23yc5sLOJ03kDJlIisfwDjNpQ5oKELDqr/V9W
	 /ZHtzwEb63G9Kgh2/hPELKb10+7r9mwVtWwNR1ePLmdhjCB3hxFXxshPmecAROMr/p32o
	 XhUBTMZjWcROwg0x3Hla70zo9UdK3QTJz4HhXB03eyTzPXS2yNJzFYBEaAts3UKZ+Cb8J
	 qQTMAt4Kx2GxTLAleht+klRjZDnb0xS3MshRHzKAQJstso3MOf71YNencYFgfHvUvPpWp
	 xOdMPOrU1/pKjs59D5aoLh3qEvO+DU18ryatF6yWu5SHdXQ/1vnTIWzKZQLWubRNJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5878B606A684
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5878B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbB3M1366541
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j8q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso8662285a91.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=M3qYBW1+e6LVQPuqvDUHbN0ECsUweO0G9bcYO92uys9uTLPzc8TvE/p/aj7LdzWS9N
         VANOw4zoPYljSASfUwDt7bzf4BMjTfPn4Q0sk0GsPIyUNazmULiVG2+KyqpcbmgprSn1
         rCFduaGLOLbuaF+cV6L0vqSebkQHO312e/WWfrV28ku72A5Ko9owKNL8d3mcz8pN067p
         zgTCk5bdGjpieTTy2nh26QvqFnaKjJKaLCRe3JACgLC/6J21KLpVLLTpjUb5JRxG1p+6
         +krHp/1fIIJddKUbmQCK7Ak7uJ+vYu6krwz84ipmq138ZVLYPboaI8bZL83VLQkp0SCy
         MVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=QDbLs2cEtqz8Gn2V1E7E3BqGO7m/A4L+SuHPj9qINhAPa/iDs5PzVIT0RWtLFzbJOF
         TUWTDqeu2i7Uaeiwp7KHjtRyCAi+ZMpnCyxGTRzeCC8XNBkX1s1bEIl3gB794MDYr5mj
         YX/MgtC9cOKqF+EsB5pA1/P2qaC4ScN0gVH9e3WEc0Nik1MANRNXp7BwEvFgNcduLXzb
         8WObNSsS5y9corLL6P8oqjAiiBcWs5OgxC20hZMamHmVMOHopu5K/T5Gs8l9NQahI/f3
         ffsQu81IEJVMhcZtzmv7oWC11LnscW/hF5t0Kw5sk3WRtex8rvOwJj7QghcrTahIeThe
         vH0w==
X-Forwarded-Encrypted: i=1; AL+hErEThvsfGQNIgFBps3wyHb+OWVK6YNJH3UIQvqomvpdes8ywb8P35moam9Msf/TG3OJyeg0kzMErF6R77w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyaC9FOIthqoctSqU8E1xHrZp7T3qcX/S+pMjnpjfh5RHhcPxe
	vgrjegWsJM/2VQqngAGjnjUDVEQAfQjZ/dpFgUp9WvLiUku5uPMVs03dUcAYt43Ygw7yh4z/Kd0
	mVPoBfZzxqMRX3I95h+dggv6oFIpAsgIuyirW11IVy5yZQkU0TRIXyVO4k55SurIfkA==
X-Gm-Gg: AZFdTZcHEkJrP45SV1oHzSZtAxoNeQ2oYGHwYxILT1nLTCeS4V37jvzZkB5f/85JK73
	01P+FOJSrlH+V6zrNBeWk6PGrxCIAtITwmYhLNnSOAT/Oa5F8CILu/T5RezjTFUct6qZEdwMHE7
	MfPRSixdjua2MSQWFapM4mR4eaTpDmuTpAXv1UavS1EWxxvzPiitn71iIVLp908tXDFhnKbQNrV
	PDQGMJjgeANwUxtW+wA3j+Yd7IrfTBMyOMuBqYtYCnJILQ4K3knkxcKB5drI24adfNdVZ+nf9Qn
	A3wDrBibYuf41DkJELO6PSC0rA4ozOYaJUJFJt1Dv3k+KFKz5ccs+EdUdJ6c2nTyj7Sx+aZtMDJ
	mz++jnkjw7yjd5D4puHFC2QNxRcY0Va40fq0rFbV1/bx1Kf5e0GGudZ4OwsDdwk3m6Dq/373hlr
	pah1ryTIOauNCCq3aXB0U=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075160a91.59.1798611194303;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7B+7HAfKhdZK
 MW9iFTMMHxCOeKXBjtlBZWx2dqOLujIZurV48pP14iTFQbT5TEIw/5C4Ku/RgFj6MHY70rXqY8P
 BFCAkV5CCWVtbdpgSGkBSWDCHaiOdaj7xBIyOTFTBVTKa9XW8nvizfQZtspmTy0riviYtGkKckY
 WD+BFMvAuxujQ8ID51p1M7GgsrROl2pkIfu6IELWsUN7BwEgnTH7vVTFtFw5tjy9hNE3GucaWm5
 yWRmkfpHedVVi4UKas7YgnGsG8T1S6uXvfUh4iBr/FwPiHVab3fTyhZUmQM9RAh9lYZnudA8TMs
 8k52vefmdUoe4Y7TRd/tkuRLI4SUxAw0UIgNhSQsz+0jvL1YO6ChgzzILyV45KnlnyuFdVmu509
 9yQIhaprLGscu9OOD6ntsGIc6nlMzmWuqIwNT/CKMcOEfF0AA/Pi3rum2FLIKi1zTN1c8K5SGK2
 EyxyHYtOCsNkyDfzcmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwKxlcH1NoaQ0
 qTb61dJJG2+9jvlZ1fHhfBC3XTyrcvldPTih2DvG6aWFRZuWgrG7u9DWTe2lA/700Mocq3EggTx
 Nf0uOjuzxA55YH58Aln3m16IOMJU/TU=
X-Proofpoint-GUID: xdLhKM2gSdPwF4jleoHRrrd1R70VqQAX
X-Proofpoint-ORIG-GUID: xdLhKM2gSdPwF4jleoHRrrd1R70VqQAX
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a0fb cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

