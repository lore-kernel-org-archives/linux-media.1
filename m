Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954515;
	b=Zpadnds15pc3cmiynX92BllemGo3ss0/pwzwbhtzD3i3duedDou6E70LWmpAVmHZjCYr
	 flIVhJltEsILzx34UQc/1Dr3oG3Nkl6eJJrVWqMfbD3P7ijh3ejMRrLa/6Y+uAxSymuv0
	 Yclt0/azZ1JbqwcoyflKi4ANLhi4wQo06R+G8BZWZ0zfz2jeLr7DaLahSHFXpBEav2iLl
	 /0auEUWOkrgZUz5QfFVvxn4GsoCzlhSMpwPdyYx78J4X6K3URKT+QzesBKfMc/Sa5O8hP
	 sVEGvI0zmRgRIfnoDPTSRbxhI8e7o+3rifohoo8xt5PeFKKPKlyi9wT2E4+fTRXUpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a7/S8L90pqxSD2YufsWq667Y1+6mz+Eo103bwp3ScG0=;
	b=Og7jnO4Jcs01XzVGYXvSnzmBZjV0RQjDAx+J9sO9f9gE6EXQ91/r6uDdnFUmGmx/2VCl
	 zg/ZwZ7h69elZBEZaGeZ/FDxgjZu/scNnHIhOPqi45js/xJJS4fID7MySK92HmkSbz1+h
	 uscR6tGEzxjp0QBEs4jWeZIEm7IcemujIxygKDUqGvdt/aInuAkdW1p+l3Sn7UEBMqNpW
	 X4NsWikEOG5uTD59v1ffUbmvIQq05TD7zQlZmq8QKmGLTLeF1tPFR9oLE7Z7O6818zAn4
	 oFm+SXdEk1YOx2jaWUzuU+NtfgoR0z2xRtLXZyXP5Cfezs/QxQaU0x7bVYRw4uzi2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijiIwukV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCb1RgAd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B817606A680
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B817606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijiIwukV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCb1RgAd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELahI2876210
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a7/S8L90pqxSD2YufsWq667Y1+6mz+Eo103bwp3ScG0=; b=ijiIwukVfI9stBxo
	2Nrwqj2c3chkl9H1tpcez4BlLMyvdm0TwVRpR7OJRG5h/IiSZFuBfW5Fm2PZ4K+T
	LY7jSHVztprBdbAW4PocK8AKtfJbxzmtmc6nMqQaBZ9lHFpQ5FfgEN8AVw5xRdNu
	O+aZ1MSshsGj0ZYjCtiWq19dYSCZgPfqesxIDkeH44QAgHWw30HousYOwpkb/yC0
	Y2ayoJTkAclEZ6R49WS/EKEVsoPAcwo2Uw8UABcMX2iv6vkZjTg9XJD/7vzvjlQM
	CIGHAfwgnKWma5YaJuvsOreWmY0OpamLwW/itrDrexGyBGNuvtSPu4b9MQnFreb/
	upIyrw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc418ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so197991785a.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 07:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954513; x=1798559313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7/S8L90pqxSD2YufsWq667Y1+6mz+Eo103bwp3ScG0=;
        b=QCb1RgAdSPtGkf88548yh0G/hu+UbLjBMwKCo4jqY5EQgG6q3DwlDeVymOAruS6673
         5e44fxMAIybDSH/k49aFGmYeB2pwDqe6LHChtE1nTFklDm7mJ0jkMlhSF6bdMzHwfNOF
         k/zKp+fjIaVWa9MxPOwjR4mIY2TWfvurRePLVIyuk3PQaHSWp5Lmr9nFjiOYewJYdGTL
         RUY7J37/J1O1gEpCC0VvBnluriD77L0mKtZ2PkatRje2f61L1Fc9lhEy71WWy5uuQILU
         CgZamtIJoHwbOSZLZsR8ePuEzwW0PWNJPD0tSu9B0c4yHtypSfUpOcCtT3qmskHosEDI
         Q6iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954513; x=1798559313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7/S8L90pqxSD2YufsWq667Y1+6mz+Eo103bwp3ScG0=;
        b=MX+Zcx28pifE/b/RdzzPFQ2G08ijIG4lzvGVJFksOYp7tcwA79JX9NsDaSyWWq1jcg
         3N36cCp1cgy7ESmtegSFr8w7RaenXE4IBquxT7ICRy0pn/weSAL1Ixg+zMF1OA0wjeXf
         4GsruUSgZIMFU2aQJyQbC/fBp4ipFCeXCWuecRgv+h0njN8PkL/r+kWizc9bMOzY8rEL
         uMF1ODxSyo4aOvnGNIdYoTjLz96nglK5wLx7HGvN7gNpc1Zbu4ivf0LhOD8PHmhz8+jg
         pFQgskNONhzi1OcCoImLcbIM/lEEc8GXACsyRgVrE8b/YRCgAKD6Nqind/VrzUdBetIp
         6wZQ==
X-Gm-Message-State: AB4q+uH5SIeZybL11uiAKVkTDSmDwvNO+ioDekfRfsb7+vCLfLi2zY+j
	KDEj6yvq17CR8obxt+xzaqrwUatImqJeEm3+sEWgcQwV448Srk3no0xKw7cnq5pC/VMd+Ht25lG
	nknwpOJZxuGNeKToSQTd5feOqhKgctZbJygb2z4bn3aKwFWNO1HkdAvdpB94dTKtGjg==
X-Gm-Gg: AZFdTZcpPr0y5i6wy2UhWPFhXeJP/2UZCJX3J+s3v2JJLVn38eD9FglWuayLcRuVtNY
	vU/TmvGFL2SdDsjTOXMUajydFMTjbQiPovmsMhZTf4NTKmygqf/UxeMppIf8Lc8YCZbk4uw+zzC
	oSSDDPaZ2DePmNq7rWft4zYl9X4iDo4QBhF/jOtTfC8cNmJ4r401maZy+0RRmHNNyIH0X7KJRjL
	ddcVW6zWfmFVQBSyMHcgCiZic1i4cqfOntE3EMtob43mTHqKaB2ncjpKXprJTRyamGL6h6OysmD
	DjDO51PPjvsQco8qlw3kxs1pfhYZjCKol++1hxIIP5XxBRgezQzWktov/R/YAhF06eyCG0PRbkn
	VduuTy/SViipM5OJOlGtXU+a16JNJqlCbTZXyj8ynqwJO7ZiEYpuhs1LG6QfBkLm/HXNWUqrs7d
	f9L5LbMsfbFW0Y+3UhyD6lCsIOntQ5UMdJBlBcmMUpq3eJetrA4rKixVJisGm4LkQc4lGJcvesd
	vUzEA64z/NvRQ==
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr405222385a.78.1797954512494;
        Tue, 22 Dec 2026 07:48:32 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr405216085a.78.1797954511919;
        Tue, 22 Dec 2026 07:48:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:30 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:24 +0100
Subject: [PATCH v15 4/8] media: Documentation: uapi: Add qcom-camss ISP
 params documentation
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
Message-Id: <20261222-camss-isp-ope-v15-4-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 7Wrn8uOsmU-H6D1eZjtWgCHq5alaPq17
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX0y0+dtp0G2hM
 UhsrmkhcKETcUrtmpGkea41ZCuGAK0iUf3+qLMcI7bm4pApdLxipc/i0J2Q4jDWEoA7IdiOhSpX
 CS5A5uKw7MZQCsd+/gcxNnE/KBHornfopjN5qLrvI3/eD/VgUZCcZwpg7c4YiEIeJRYbNLbtMey
 virIe2DNIW75ZU3aB0ah0+l46TOKe3xHRLXbox4QzBy/rB5yfUolGw09dbvpSTLEON/D8V5HT6H
 lhjAaT6lfM/53ngrxctRC1uK4bc9zd3lOE3mJ6WdenPPHMJKMvtX9mo4u937tHs6EO8zMRxwpnS
 1ixtxDJ/S5erde5LoUBGu0sjqvWsrg47vl5ZLHlheblVOgK+TpkIQ1qLBXwauEvoWC45g8r3iWE
 d5kuaPuIv4CYQ4BxpP17GmOeq5nGeVOPmZAJndb9TE6OBjAM1/pV+UJz5aR8OVuTk9W18Xze2KQ
 XxlyRiCd5botcw6w+ng==
X-Proofpoint-ORIG-GUID: 7Wrn8uOsmU-H6D1eZjtWgCHq5alaPq17
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a9bd1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=Nff7jVtaK1xTle8F27sA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1iHl1qP2Jlmx
 lUoeT/uwCiFHLWKxOUQCtjnc7vQaBwJ9x2JW4J9TrO+QZeQzoh06sxsJLjG4H7Ex0zqm5jDZSlY
 F+zChGP/bcbsLkqLVFwL4QEKObVcuTc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add documentation for the Qualcomm CAMSS ISP parameters metadata format
(V4L2_META_FMT_QCOM_ISP_PARAMS). The format is built on the V4L2
extensible ISP parameters system, with per-block structs defined in the
qcom-camss-config.h uAPI header, and is designed to be shared by any
CAMSS ISP engine exposing a parameters metadata output video node. The
Offline Processing Engine (OPE) ope_params node is the first consumer,
with additional engines expected to add their own parameter blocks in
the future.

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../userspace-api/media/v4l/meta-formats.rst       |   1 +
 .../userspace-api/media/v4l/metafmt-qcom-isp.rst   | 154 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 3 files changed, 156 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/meta-formats.rst b/Documentation/userspace-api/media/v4l/meta-formats.rst
index b5455229837e..25b46af4d9f7 100644
--- a/Documentation/userspace-api/media/v4l/meta-formats.rst
+++ b/Documentation/userspace-api/media/v4l/meta-formats.rst
@@ -20,6 +20,7 @@ These formats are used for the :ref:`metadata` interface only.
     metafmt-intel-ipu3
     metafmt-pisp-be
     metafmt-pisp-fe
+    metafmt-qcom-isp
     metafmt-rkisp1
     metafmt-rppx1
     metafmt-uvc
diff --git a/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst b/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
new file mode 100644
index 000000000000..3f893617fdbc
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
@@ -0,0 +1,154 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. c:namespace:: V4L
+
+.. _v4l2-meta-fmt-qcom-isp-params:
+
+**************************************
+V4L2_META_FMT_QCOM_ISP_PARAMS ('QCIP')
+**************************************
+
+Configuration Parameters
+========================
+
+The ``V4L2_META_FMT_QCOM_ISP_PARAMS`` format carries image processing
+configuration for the ISP engines found in the Qualcomm Camera Subsystem
+(CAMSS). It is passed to a metadata output video node using the
+:c:type:`v4l2_meta_format` interface.
+
+Rather than a single struct containing sub-structs for each configurable area
+of the ISP, parameters use the :ref:`v4l2-isp` parameters system, through which
+groups of parameters are defined as distinct structs or "blocks" which may be
+added to the data member of :c:type:`v4l2_isp_buffer`. Userspace is
+responsible for populating the data member with the blocks that need to be
+configured by the driver. Each block-specific struct embeds
+:c:type:`v4l2_isp_block_header` as its first member and userspace must
+populate the type member with a value from :c:type:`camss_params_block_type`.
+Populated blocks must be placed consecutively in the data member, and the
+combined size of all populated blocks must be set in the data_size member of
+:c:type:`v4l2_isp_buffer`.
+
+The set of supported blocks depends on the CAMSS engine consuming the buffer.
+The block definitions themselves are shared across CAMSS ISPs: a block is named
+``v<generation>_<revision>`` after the hardware IQ module it configures, not
+after the engine embedding that module, and every engine carrying the same
+module revision accepts the same block. Step revisions of a module are not
+named, as they only change how many bits a field consumes; blocks express such
+fields as a normalised value that the driver scales to the module it drives. A
+module revision with a different layout is a distinct block, with its own
+struct and its own :c:type:`camss_params_block_type` value. Currently the
+Offline Processing Engine (OPE) is the only engine consuming these blocks,
+through its ``ope_params`` metadata output video node. Additional engines and
+blocks may be added to this format in the future.
+
+A block carrying ``V4L2_ISP_PARAMS_FL_BLOCK_DISABLE`` bypasses the
+corresponding hardware module. Any other block updates the module's
+configuration and leaves it enabled. Blocks omitted from a buffer keep their
+previously programmed configuration and enable state; until userspace submits
+a block for a given module, the driver's default configuration applies.
+
+OPE processing pipeline
+=======================
+
+The OPE is a memory-to-memory engine that reads a Bayer RAW frame from its
+``ope_input`` node and writes a YUV frame to its ``ope_disp_output`` node. The
+parameter blocks configure fixed-function hardware modules that the frame data
+passes through, in the following order:
+
+.. code-block:: none
+
+	 Bayer RAW in            RGB domain                      YUV domain      YUV out
+	 (8/10-bit)   +------+   +------+   +------+   +------+   +------+   +------+   (NV12/NV16/
+	  ----------> |  WB  |-->| DEMO |-->|  CC  |-->| GLUT |-->|CHROMA|-->| DSC  |----------->
+	              +------+   +------+   +------+   +------+   |ENHAN |   +------+    NV24/GREY)
+	                                                         +------+
+
+The stages, and the parameter block that configures each one, are:
+
+.. flat-table:: OPE pipeline stages
+    :header-rows: 1
+    :stub-columns: 0
+
+    * - Stage
+      - Module
+      - Parameter block
+      - Function
+    * - WB
+      - CLC_WB 1.4
+      - :c:type:`camss_params_wb_gain_v1_4`
+      - Per-channel white balance gains and black-level / pedestal offsets,
+        applied to the raw Bayer data.
+    * - DEMO
+      - CLC_DEMO
+      - *(none)*
+      - Demosaic: reconstructs a full-resolution RGB image from the Bayer
+        mosaic. Always enabled; not configurable through this format.
+    * - CC
+      - CLC_CC 1.3
+      - :c:type:`camss_params_color_correct_v1_3`
+      - Color correction matrix applied in the RGB domain.
+    * - GLUT
+      - CLC_GLUT 1.5
+      - :c:type:`camss_params_glut_v1_5`
+      - Per-channel gamma correction curves (256-entry LUTs).
+    * - CHROMA_ENHAN
+      - CLC_CHROMA_ENHAN 1.2
+      - :c:type:`camss_params_chroma_enhan_v1_2`
+      - RGB to YUV color transfer matrix.
+    * - DSC
+      - Downscaler
+      - *(none)*
+      - Chroma (and, when required, luma) downscaling to produce the requested
+        YUV subsampling, e.g. YUV 4:4:4 to 4:2:2 (NV16) or 4:2:0 (NV12).
+
+The input node accepts 8-bit and 10-bit packed Bayer RAW formats (for example
+``V4L2_PIX_FMT_SRGGB8`` and ``V4L2_PIX_FMT_SRGGB10P``). The output node
+produces semi-planar YUV (``V4L2_PIX_FMT_NV12`` / ``NV21`` / ``NV16`` /
+``NV61`` / ``NV24`` / ``NV42``) or luma-only ``V4L2_PIX_FMT_GREY``. A
+configurable stage is bypassed while its block carries
+``V4L2_ISP_PARAMS_FL_BLOCK_DISABLE``.
+
+The following example populates an OPE parameters buffer with a white balance
+and a gamma correction block:
+
+.. code-block:: c
+
+	struct v4l2_isp_buffer *params =
+		(struct v4l2_isp_buffer *)buffer;
+
+	params->version = V4L2_ISP_VERSION_V1;
+	params->data_size = sizeof(struct camss_params_wb_gain_v1_4) +
+			    sizeof(struct camss_params_glut_v1_5);
+
+	__u8 *data = params->data;
+
+	struct camss_params_wb_gain_v1_4 *wb =
+		(struct camss_params_wb_gain_v1_4 *)data;
+
+	memset(wb, 0, sizeof(*wb));
+	wb->header.type = CAMSS_PARAMS_WB_GAIN_V1_4;
+	wb->header.flags = V4L2_ISP_PARAMS_FL_BLOCK_ENABLE;
+	wb->header.size = sizeof(struct camss_params_wb_gain_v1_4);
+
+	/* Unity gain on all three channels (15uQ10, 1024 = 1.0) */
+	wb->g_gain = 1024;
+	wb->b_gain = 1024;
+	wb->r_gain = 1024;
+
+	data += sizeof(struct camss_params_wb_gain_v1_4);
+
+	struct camss_params_glut_v1_5 *lut =
+		(struct camss_params_glut_v1_5 *)data;
+
+	memset(lut, 0, sizeof(*lut));
+	lut->header.type = CAMSS_PARAMS_GLUT_V1_5;
+	lut->header.flags = V4L2_ISP_PARAMS_FL_BLOCK_ENABLE;
+	lut->header.size = sizeof(struct camss_params_glut_v1_5);
+
+	/* Identity curve (pass-through, gamma 1.0) */
+	for (unsigned int i = 0; i < CAMSS_GLUT_SIZE_V1_5; i++)
+		lut->glut[i] = lut->blut[i] = lut->rlut[i] = i;
+
+Qualcomm CAMSS ISP uAPI data types
+==================================
+
+.. kernel-doc:: include/uapi/linux/media/qcom/camss-config.h
diff --git a/MAINTAINERS b/MAINTAINERS
index 3166920e959c..b1e4af5c32ea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23377,6 +23377,7 @@ L:	linux-media@vger.kernel.org
 S:	Maintained
 F:	Documentation/admin-guide/media/qcom_camss.rst
 F:	Documentation/devicetree/bindings/media/qcom,*camss*
+F:	Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
 F:	drivers/media/platform/qcom/camss/
 
 QUALCOMM CLOCK DRIVERS

-- 
2.53.0

