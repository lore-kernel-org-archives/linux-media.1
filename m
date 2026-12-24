Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112937;
	b=JPXou0DzB/x+qbMA/aKxmqGhwXN7OmyEkH8YnEy4u+wLF5w5ix4ThT7H7/0Un2xXJbB+
	 7p56IPzRfRIewK2QdUI1wVFmQnLyt+vDE2NIpg0E3ez6zPobURmPuP60oufMcRkOsjCtx
	 wDzsLcvUfr5jmSU4lJZtRp0OMBkShvdfyUjMpHE3evoa8RxKHYGuGMIFBfjMC/DGOF72/
	 SBsVmweu49dq5qmOF9cNAGhjmfhh9iOVoNR4l0ePEuZuLLjWZiaSWbon1h1QCesIrqk7h
	 KGGG2SwgmCNkiU68vrrxf4SSdu5qWKwHpUJrjnw2bAoMNtYaktqdwQHgR/fNrOIAO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=FgKnbn9Lv1uFDm/KPtCLQFziMHei1ksD9MvDgN0yNhfXn/kx9KDZJtmfpnH8aPVZFlZZ
	 I0yWt4tN2kyZD9TYhcIUVFzjDNszxRHD5ZIP0iaEbSGPleffy/AStY0/nJkB3kdCvNu3P
	 gMePso+7DqugRLjo/P1VsSjudewBPkfJhchQplsaXjDnrj6qngka/9ZZcFTcJP6BCBasn
	 RffYrpv/F/sROCWVE0TM+OF/gM2kWXNL5lSMxPJgJFTO7JmJa8yIG+h1sKzpXxg8KH/yl
	 OaHkRrLyhhdEBohVgbN3EY7v0f7HrYueBoKAnYHRebdc281pvIBUWekXlWCmqT8P4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0658606A320
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0658606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Scn1222478
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnkgm6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a9d455ee4so6143659eec.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112935; x=1798717735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=EJnVi1ieguxa0dfuefAYeSHUSQVySmQ4v8toSfsfEp1RzVdRYwUd6oWfw/fSWR68AM
         WBhjsvb4uO3k+sg3o/+OIfaChN7acyEFHGVHUgkb8zHZe+n3rozQkwG5VPGO0bHMN2rU
         I1H4vKLo1hv9HvLTp4I0VhIxE2uGu8bk3auPGU/MqVqm32dt6BJ0qJtYjbZjY5MwmowW
         T22RV+Fc3QbENKC8uhpK+6AIZLDMkr09YW9WQXoklYF5gYxVXfIcTR1GZY8OnxAdlAnz
         bxo4TttfZm4j7MOrQ7ddPzp/GAt7Eh/pNk5rR9ibwHFCR3gzHI5O1N9JeTmIE1i3Yq4D
         EeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112935; x=1798717735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=Ri20SoqiitT1vbOiMgQ4ICasxNLpve8G5di13P2Xu9GPt/jftN6Ep9xE9/7M5ui4FM
         iUkGA9hKWn2BtwTjl8zQJJtDaEJ+hMzinKLa7VVM4gQVouPRw2XqcqvJg6Cahjar77wb
         kdOksXIP4sOvnE3hCkKZQQrR42am6mGfwVsy4KrHMxLdoXSFdPrb3denE1DbSLfsYX+A
         wha39a7z00kPi47Yj69t+eWAy2X/LvOTT4O+D/FbhDlwHG/kaQT7XIhZreb2O9q6iDmH
         I8NUMrF8gOUhPD4mmUxjSeFHldVaQdBarRJaWAp24mNgeo9KHg/QlrySDeg6cBK3YyTU
         qetg==
X-Forwarded-Encrypted: i=1; AL+hErHrv7PbJ6r6hjnLVXb/fgl+5Mz4cZ60isnYCV8xznQaSokN2Mwd/Zh014VRVttPhU9pYNJ3TIYeJDXd4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyIfYj6ZUdBe3Xr/05WD8mw10ORuGztgJJm1gsFaTYhLC2lV0O
	wPyGjn58nE5nHSw96XNiNYze/e6iMkyPimou5acl3X+27UQdLzY6KrG12eP2loSI/julLZlp9VW
	XRHyLmOQtTqopiC2dQkvYGBLk59VJBJpZp6/GMROzmLDEI0n6y1i+8b3wM2Yzt/nHhA==
X-Gm-Gg: AZFdTZfPNPI/SI2saVBYJRDRqWuclh5d3PWciu9hyGooQjazFraTub/k4AQbnjcvLEP
	ldljTqpn19QWGxD44NSVY1a9s1Yf61MqCiUsZ9rbYshtrOX4pK6w2axtbpIwf7PFm+0z2VMFMUV
	TNnrk5GElffQ+dLaa1N2MrRKM5JE5sEpH97RZDbY3OVxkr4GnozviwNW5JhQ5XOU8VlTv4pUatE
	wdpxiS7SSI/2Dz+Lw/Rv3sfAXP13pUZSLQkZ4Yidn0eJNzbyrJiawTqysLEWj9D19XNm9lVNl0L
	FBax3lxXZT1Z4ksKUZfbKrH/neEZS0vTR0Ur5wWjFr8zniMzr2kjp5AyRDADxMhaUo/071qgUIj
	Eqa61Zin62Uif0VlgUmn+fJMtG4jvbC5HIhhk4jvy0TuNOLNxaUrZwWqoXEo4t7Yto+gwy++6aE
	WWM+UT8EPf6C7xHnG4+nU=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867569eec.9.1798112935345;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-GUID: 1ZKJSF0qcUVrPimOEsJNssE-u3fH_1Uz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX/mP8yNLsXXED
 U9hYuJBM+NkrL7VouycxjLpk8PvuOnRXpGuPb2Z1xPlowAYglcV1NdWKR7My9mFUteMXdapPPyQ
 fCHLTz9ypLenAIywfNTySU9L83PNomoJ5VeHjYmvsQT82jr37j414HA999TME5e1gL7rKRbGhMF
 OdwlKcvvW1QW4PlJRb0nXFZGQZ069pqUDsgPC04z/UF/rNOkFqynnsbDudrpFUCLowJ9m8mAsAw
 QcNkMzj10vScRzwIk0mPsgDZN+1IOmr1OCl0DmU/lMXF0GFiacCNBe804vVD61KlEdj9QKU2qjD
 yLrr9UNeSKWFYk/0SuLEWDJl0RsItNvAogjoYpkiCppUgILjum8wRe4xG3XnZi18ISzG7hQ4Zrg
 LdHSUCn+tgl89JR+cFDD9GGR8d2GUZqZywOXXpGFtQqUAHjrW1ityjHPv26We9xChIUXNnnojVM
 roc5KxOgGhE3p9psSng==
X-Proofpoint-ORIG-GUID: 1ZKJSF0qcUVrPimOEsJNssE-u3fH_1Uz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXxn1CEB0Ayu9T
 rlGJy80Nf30QMChW7HgYT7YDnojVrlHEQyYTC6PNBLt0usB5jFm5CdyK3hwlFQiiu9wpMD+tPu3
 9Iyb8djbFZuP24dSWBbbZ339ItuG/IM=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

