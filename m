Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112919;
	b=06jnm60wi+PiFujTD1ukSporHVPiybfN76FnJhh2JiUsKqVhh9RZ4JDs4pJZU3JHqJ3k
	 UUEP+IWHTz98MngPHh4HhC+5d9nea2hLIpWvgeNthPcfwTS8HH9YF8Hr4e0MkZLqqRk/5
	 GtKMB0Cf7BIEskkwEq97mmkMNEk1PYXlPn4o2yVAshWtAkzicsPStomZ3jaW491/PkcfW
	 ycl58Kp17QEVancFmxw7ssA1YZBqQyzwWOlJBRKqxNwBsSjvO4kFkb4/9HtA1C0bpfyUD
	 ihT5x2eUVrAZVUE6B/c73cqxvK76PQMiopTz9Hs00SevPE7AxuVXMDy/Dz4G6DNtGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
	b=RMe2vgePr7v2JTaumzSiyBpCvjRenfh1JfFCuXquM5dTE2gilEcDXyWT2GcbxNtnvUMU
	 m4kL6hQgVf6qo5+gbEXv4YIkN7ssu6/CcP5J5t5w2BP3uCSGC54KeXzw2dWOdvhlhmXGF
	 lCgGSlHEUxjynVERmy+N7jxX9yf1F8dcvaPOyWzeJDlGsuFVWsxGxNQER1xUpEXpQMj87
	 6z2pgjo8bSXRPYEtgogmjDAHy6IhoQkAiQoYomEy4fOdnKlYZwGvtaUo6017LAbf86yQq
	 SGCfVn7ncsr62k0AQM4RBm+1UYfXEeCnaIh1ro7mhiBO8/v+Qy0lqt/c7ISKliWW2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGyMem7u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBE8606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGyMem7u
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93n6G2756762
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=; b=AurH5SM+1lYf77sw
	gxJ6fgvlz3+alE2iKiXFNq2josRH88MVgH0ccuJLaMC2ilCR2MMlrv8SJSoCQZHa
	NjsrquwtfMSA0DrGQAce9aZqwpKhsMLZ7pjfrNtVUOEeRo+EtWiv09ycoWVeVNJv
	e+2EOuBHET6VQ0jReBuqkzEdWWWSo7JrmLP0ImLM6n/4eo0YKMwitKl3TjLqAZn8
	aAUUiMnd1NFPmWUYS+WrZvmWvIBQEBwR62ifPCPIco8l6NnYvMGHChL4sFbuXTvg
	YDRA8EGKcbLI4qyUBb63LjdZR+5WLwXpa3uq2DeXaoJbxn/bUuCAhHnkd+UiwHb+
	nFy4nA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72bd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so4579655eec.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112916; x=1798717716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=jGyMem7uVllKDFCYvTtuEUiBMXcFGSh+MFqqLq+eoF3dn01ZtZSiW9g43AJrFjLCwE
         53zXUU230Ra7JXrERyROMZ5fNCZ+GwzMMrMyYzHyQ3jx8d51HkYPMsWTiiAPa1ubVcRJ
         p9zzfB/4/V3oVF9yS5T8ZASgo9kFyoubL/zA/+12WscXzBzl7lXr8dk8OeHyCrz5DDgT
         YvlP9taSMjRZWdbJssBn//rb34D5svJriws74vfJICQ/L9SImDA7xV/jy7N3eZMA2KPr
         7dZJog3seMNGJsSdnBK+w5H92Pkt27kkbfLkg8ff34ue+PPbscg9nyUvTZevAcN9I54L
         QOwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112916; x=1798717716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=cbMit2OuyGEiECPmpJaKJZuvUUYS84SsY97LDjtI22aX3vK8QGRZq2qE+cET+HASXT
         gnws+7PEaLNEHt7Kh31uhrPgrdhNyZuYUCtep2ZvxGyjDwOGDPupvZe8OGfVXTgI9Rls
         BEBVtXA0V9aE1ySxNBBsAVKchj06DQXyJNEBxgYTuVqKmiwBSQ5arn3u4SRBXG2V70dm
         VWg1PgRrXB044K+HWr36oS2JWrbQDJD1DWjrg168Q7Zniafv1TIW/H15PQFqWzbBT7tX
         XRcN0gUnAByVf8sZHXIbxRyje3J/AIotvQK9FjWpI6HEkypDBTJItwKMobpMrJWhfn76
         zFnA==
X-Forwarded-Encrypted: i=1; AL+hErHcs5ruGEDGHSfYo3bfP22cKjLdG/s6DzEUiekcRg85JTNwyjT1rYXi289IzhB4kIr6t0LRJUjFNaJvrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGT8N4oZAmetygaUVEWrY/NW+0SRLzJ78mZhK0/PydOdsNdvcDo
	VNDCPyllFD9cmCQCG4b5dJONCkgNGarb7OcBypmem+liY70AAmDFyze/ZgrxpZhHoO5n3+j3YaC
	p0A18GpCrFKBjSxPqOtCew/6nOOi0n/eRhkGSH6RccY+sGFflTVvZIbd8aMCCrVDn/Q==
X-Gm-Gg: AZFdTZc0hqPC0sOzGH+mMM3g3Hf2Wea3Zm4u8q2c3T7UX+p7ZcdM1O3AlhBkLcXTj12
	XdyzbMWIM3piN89eOzHO7obO4QTXlixY5ZjwNa8weT/eLRPYzbhe7vPOoJv4Tw/WHGy6YWEvHMG
	WVAfYaJHSqFMZtKjicC/u+1BNi/BtzzIndmLGj2E2Jvl1/hpMwrBTW6Q7DueMPqFEeQ/DURDdQd
	7DdJi3KX4CC7c1+SkndtgtIKphFdaFRnrUvfwvM/+yHpW3kqIjZqcC2vTVAtW9Q75Q19BBGjyVS
	T8aLbxRNdxiUasMYUbqfg3PhRJhxc+JG7viE3oG0DqFgavPqnWDtjtDHeYPztxfIPZVLhAt7SL4
	9foDKsKQjLU9AoKtPjbQmvsQNgoxt8d46Ac3cT7+i/0qEGV2FSnf0ENIEbDhsgqDIVlf/pisULF
	EdXTmmhyoBPZH7faIfrfs=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761346eec.31.1798112915795;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761298eec.31.1798112915233;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:34 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:38 +0530
Subject: [PATCH v9 1/4] iommu/dma: Keep reserved regions below the IOVA
 rbtree anchor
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
Message-Id: <20261224-add_iommu_ranges-v9-1-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=4349;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=fPfIj4uAAYnEws+j9Uf20yZB2gU6UzDLWgITNvi9rgY=;
 b=t3uHYzggHulXBjWriGG7UezRfovyBnuFqykdKj8jHyK8ZbDit8AamnFx8iPpDWG931a6eJVE8
 bqmLdfupGWjANFCY8K0rS6LJSiH56ob+Wst7H3ANuRv9Ivw4KY+qrX3
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-GUID: De8Z1lg6CegyUf1Q4iNgBZXq__vuriDI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX61GISkfl1KuT
 B5q2u5aEYngDHNTH/k+SIec6TUtCPi2iDVm9C0NTsXkIDRSqwk1HIsCMzLyRFsJqUeuaY3nfhba
 uel4MsQ1m3uyk0oc86L74lVlzHdY91dgD4hhW6V9pPEBitLH5Jl8GXF+jT6A++ZpgXT3nnapZ8F
 cbA6+W0OQ/DhlXoYUQatoO2r9LBeagw50ry0AefCEyesTa2BDM+G1uwSHINR9cwd3AG4IfuYGbC
 hmMBnL3eAgOhinmYytSx+jKvuQ9YHobRhz4tiFOGlAQohHp5PAvV1Pv60kuIaRJIBMPu4fVxXiU
 FAD8au7vnidWBneO9xrSgM8odpmFgVQlQ/yRd6LICfHJB62KLUYfq5nizaGlpvMLovweOfn+PXA
 eAtJtF1x3PDPY7HEJWEil1QzFMHmRLNRBIZ7EvGZEJbRIAzlKBQ2a9lz8oLm+yD42B8yCJolQQ3
 iPFuMY2LcWHmN4VAPEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX1jf3EjNuQmsJ
 jenwtfO6z2kwCi1T9E7XoREAkYLK99U0s7AuY7EMR7d6TNOYXdvTq9nFDBRWO7pBWjSzG94CmR8
 yZ4/rKwnSZvjT7X3GY1Q0kDegNK4gFk=
X-Proofpoint-ORIG-GUID: De8Z1lg6CegyUf1Q4iNgBZXq__vuriDI
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d0694 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=eIp4npGfK-wtcHCMcLwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

The IOVA allocator tracks address ranges by page frame number (PFN).
The highest node in its rbtree is a fixed anchor at PFN ~0UL, which is
embedded in the DMA cookie. dma-iommu converts reserved regions to PFNs
with iova_pfn(), which returns unsigned long. On x86-32 with PAE,
addresses are 64-bit but unsigned long is 32-bit, so the upper bits of
the PFN are lost.
A reserved region that ends at the top of the address space then gets
the anchor's PFN. reserve_iova() merges it into the anchor and lowers
the anchor's pfn_lo. At teardown, free_iova_mem() no longer recognises
the anchor and frees it to iova_cache, which corrupts the slab. PCI host
bridge windows above 16TiB and the reservation after the last PCI DMA
window hit the same problem.
Compute the PFNs in u64. Skip ranges that start above the PFN space and
clamp the end one PFN below the anchor. The allocator never hands out
those IOVAs, so nothing is lost. On 64-bit, PFNs never reach ~0UL, so
nothing changes there.

Fixes: fade1ec055dc ("iommu/dma: Avoid PCI host bridge windows")
Fixes: 7c1b058c8b5a ("iommu/dma: Handle IOMMU API reserved regions")
Fixes: aadad097cd46 ("iommu/dma: Reserve IOVA for PCIe inaccessible DMA address")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-195658@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/dma-iommu.c | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af53712023623b21c0bff359b18a74c42db6082..3a1c46110a252db1154201ae1c18d773d17b9a28 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -505,12 +505,27 @@ static int iommu_dma_ranges_sort(void *priv, const struct list_head *a,
 	return res_a->res->start > res_b->res->start;
 }
 
+/*
+ * IOVA PFNs are unsigned long, and ~0UL is the rbtree anchor. On 32-bit
+ * with a 64-bit dma_addr_t, iova_pfn() would truncate the range. Compute
+ * the PFNs in u64 instead, skip a range that starts beyond the PFN space
+ * and clamp its end below the anchor. Such IOVAs cannot be allocated.
+ */
+static void iova_reserve_range(struct iova_domain *iovad, u64 start, u64 end)
+{
+	u64 lo = start >> iova_shift(iovad);
+	u64 hi = end >> iova_shift(iovad);
+
+	if (lo < ULONG_MAX)
+		reserve_iova(iovad, lo, min(hi, ULONG_MAX - 1));
+}
+
 static int iova_reserve_pci_window_fn(phys_addr_t start, phys_addr_t end,
 				      void *data)
 {
 	struct iova_domain *iovad = data;
 
-	reserve_iova(iovad, iova_pfn(iovad, start), iova_pfn(iovad, end));
+	iova_reserve_range(iovad, start, end);
 	return 0;
 }
 
@@ -519,7 +534,6 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 {
 	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
 	struct resource_entry *window;
-	unsigned long lo, hi;
 	phys_addr_t start = 0, end;
 	int ret;
 
@@ -534,9 +548,7 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 		end = window->res->start - window->offset;
 resv_iova:
 		if (end > start) {
-			lo = iova_pfn(iovad, start);
-			hi = iova_pfn(iovad, end);
-			reserve_iova(iovad, lo, hi);
+			iova_reserve_range(iovad, start, end);
 		} else if (end < start) {
 			/* DMA ranges should be non-overlapping */
 			dev_err(&dev->dev,
@@ -574,15 +586,12 @@ static int iova_reserve_iommu_regions(struct device *dev,
 
 	iommu_get_resv_regions(dev, &resv_regions);
 	list_for_each_entry(region, &resv_regions, list) {
-		unsigned long lo, hi;
-
 		/* We ARE the software that manages these! */
 		if (region->type == IOMMU_RESV_SW_MSI)
 			continue;
 
-		lo = iova_pfn(iovad, region->start);
-		hi = iova_pfn(iovad, region->start + region->length - 1);
-		reserve_iova(iovad, lo, hi);
+		iova_reserve_range(iovad, region->start,
+				   region->start + region->length - 1);
 
 		if (region->type == IOMMU_RESV_MSI)
 			ret = cookie_init_hw_msi_region(cookie, region->start,

-- 
2.34.1

