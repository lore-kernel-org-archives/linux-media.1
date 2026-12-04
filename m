Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408711;
	b=hv9IjVxH0bhoSnfeiv8bH0Bzj/VJRw+E/MHOX6eMje5r1O+1aFLhFeRPfK6rexRWDfXn
	 5/PwW5UUHjd9wjz3GGmQd+0mV7X56fY/6/5Pn9Dbi8O8qNEHYQvxTeXadwbgpjE9TVQl1
	 g1mx55NfTtmj7rtBpFiDHDZz0RUErTxPyT+tfL9hM63ecrhw+TfIMRVDnsB+5OPoEbRIl
	 M/1DqkjnN9Ou159p3tQS6Iln9qTujQhpMeip3m4w8aCAp9Bg3sqZoG7o3i4VK6UIT9lOk
	 Ci7KLZxcp4lNvkdMTt5sinT42ctMc+8gomsLHa5joUnlq4v7y4vABNde96eqNXxd0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
	b=QNYQOwuQNYNM8ib8CTKnSmZ2O3w7GeVSQkZImdGjOLp88Xd4qRWhi/suI9P8WLNNcZd8
	 77qbUYtihLEzpSMaEZ1zFSL4TJd3+e2IkbIwZ6Ju7q75RREGDA4OJRDsAxife07Akt5ef
	 r1z1B0/R3C97Lor753me/Qjhkh0y4PMWi/l/ln1OSn1e7CQ4iOFGRf841CLJWDmdoZxbj
	 ARA6UKDxSNlgA4T87iqehPKoDm6plQbgPhW4wKDBfXwd9I4wP8dd75NQiPzJIEePlhxa4
	 17TbHwOCgkEbtTD/9ofnPxBVuOWnjwQfSk4dYtazLLGngcsIfkRfxHo0fECcLNffspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcOOS2JJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DE3606A335
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34DE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcOOS2JJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6RTJ3640833
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=; b=OhdukjnwdTdehjiz
	yELHbwHygQzV/BwLPomqp7St1FpauG+YTlj468+fEr0aorPc0fyuu3tDZ6rCntXg
	kdIPzlyodGDx5sqWllmAXeVnnryM3mXQEuPReB43zWe7jVCi9D2QxznpO+wUWzKB
	2PxevDrcpqybh+h88pj5FN/8Vo/w+ctFBMdbOF0B4mWL/2J/+oHDAUaE2mb+D6ui
	RbUl8LH5QmnMwyKjBwonh3qzqFljY7+Dp9BdbVx93n/LFGN+m6FGifhl9PtOSjEt
	9RS3g7xKFrhPzN0xA+AGitR+OQBSAokwGCZkmtPDuEMR+f4qgv+9j2WjLCsflzsk
	ljkLtw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r2esk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so209100485a.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408710; x=1797013510; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=fcOOS2JJK13bmS/Eb+jBf1NHmJBUJ2xt25d2uOSZ1FAgG8r7/lHoL6TvoPkW1168Pw
         PfuqfbLcT+NFLoUT8m3upck/25CfoczxjzGdzZQUbKSCjrGJ6Z4mz6MRes43PsXYvgJ9
         0YXj/wQ4+JFzs46Vz4XG27p3uzueDt5VA7bV8gjZ/2ImXZZjK/xU4buXQmy+gP/xHNwW
         4wSooHS9GglwumyrKrla6xI6zIBBEeltq5Q6qHIrJV19JU43IIls0btxdP7ggYV1WkuU
         L4N9bgYxdm4Y2jatE3UjDUvBe/63wHXDJjkhmzM8HxkKrQs0Rn4fSqcmSH5Fj1/xHg7B
         c9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408710; x=1797013510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=cnCumXqoZbJUh+Qucaiw0dfLeH8mu+tOUllPqkf7xKYoQDyo3Sx+zScmrniOpSvQJK
         iO4L5l+96HrosGncYqSswWBxYVPeGinIQ5gcZpnwCF1j7tJ2YEbjQgyaTXlyxzfpIZkl
         7bV5SP+0BaWMe1kB+abGwGdCYIYxfaQohiQqnK2tBDzoUuwqg8mW4YddxHhqYOSup5kk
         /vclGCgXi741mICV/FFD9QVdw6lPrx+MTBeqdzERKLI/oJ2km9rPWcK5iy6jXT4MnY6U
         AreoZdo8nE1rQ0PXOAhx+a/AaDZu45n8hXq22t+vu+e25HXzbqCpU+OtFPdRX02LM9hj
         cjtA==
X-Gm-Message-State: APuU4Z87KCcflZNEEUhrg1Rz32bWr77ANd8TMazYn0ZckuZMdjJn5Icg
	A1pyPQlswvGFQjcfamy5SXtg9GQkUrjTIV9OgFcYp6DE5lSUepf8t2R6H2kIlUHcTSF/flJt7Xh
	+zzuSkRJFVvtXGVTet5neVIHPWhdQyPsins4RSnPhJVXddy1438JTlnFvxIVVxcde9w==
X-Gm-Gg: AZFdTZecu+YFt8vY2qS1iXcOSKppNR2BPDUIQMF3p/F12EBppn84zc2baIExtwquZrJ
	Xeoo3RPSz4jtfUQhhDPOOf64iFwU/86OukD6/jYh0Cofqug4snG3kFJ1RVD9y9FHUh3SDW2zm7I
	C18hh2uP51ZmZcDXKihq/VY9xYcpmCrd6G/KkDVVq1CgU+z2iUZylr/L/22UFRzxpeq8/kw8vk3
	o3QSz9sYj1N+2JUjGiRls/3MD3r0GvIqDnXFR6CvoNlUEjoENmh/X15taLu7bdyH9SeiDgIofau
	ZGdp9PQsymqUR0GdXVOk7IYkKTCJ3fed4+t13LVqvYTHISkAZC4Gw6+0Gvx0UISxtbunfVPOyRC
	AVVjp03zGfCrLKYQPGCaad8b6fxjFsSwQ1D7trv7sE93qdzzRbdPVBTqtcVI34ppLJo7c6eYjJc
	M5Q/98nRlrPaPcnH0Dcl6Szjv5N7ok/ifrZ7SH8JrB6fTr2h2GR5OedTnv8Gv6pw==
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443242885a.3.1796408709389;
        Fri, 04 Dec 2026 10:25:09 -0800 (PST)
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443237085a.3.1796408708797;
        Fri, 04 Dec 2026 10:25:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:45 +0200
Subject: [PATCH v2 04/13] media: iris: size QC08C buffers to fit
 field-coded pictures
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
Message-Id: <20261204-iris-vp8-v2-4-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EC0kaW6JE0iMzOclCl/BHr+BDyOyE8vGvXiUzZQGzYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwVzrb5ikx6FLJjCr49Qr6V3I7sZ+v6dKxGmf
 ll86LhxBcuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFcwAKCRCLPIo+Aiko
 1SuZB/0SMZuKGCgGydn/zvzooKd1vBq9nDol2JAdcRh3D4OZAtMfguS3rC8bY4a5sxxW3Q/msq8
 I9GC3e8R4B6SXgx45lkVPZs+uZsgw+isxNva+U2qQW+VCelxSomnN7paDICT1/QsdrwpqH0ZgvH
 ubnRLR6VACPKVL2G3dwFoW0OKza/+I1L8W/mJgDF+yBXYtnO28NxLDEiyfslWT7GXua2//TLOSA
 /J/vf04yAEXDGT5UVJnPwu90nU+Z1mVmjwDrQ4+9KMBBT+2rSuJnGRQPOsUOih2Jk7mguT1qlfj
 KOVkSzphHxgK7OPrJkYecAFxyXD56dlOdGycP/BJ1cHMkgsI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXxEp9I/dxLCZQ
 NwQbeOxoN+41G4QbtDKivNHmkBm5nfldmTpzvlyr8BHVwlPeguyg0JR7pE7iP8TA1plE7+AbYdh
 bvqwhRIVsX5k0BOqFKgYYWSMBG1woS5q+XdVdg8w0KdAsUkPXGMpcNYcswpAfHBRRnS8sI4+Prb
 K95jXSGDHRc7oYKqchEp8TsFLz+cqdHdKqGpCGvdSZ4amp626bHoEgXCuYwpYDtZB68MVbHDzAD
 U8fYvHdxByjHO3Yb78EcCamntcdBYT9nDHNgVRSkPDtciogN/Nixwh6taEKvN+PEpk6DcuS1NvL
 FuYxpZflyOv5SOb7GLQnQ2b5VcYGhMo6m7Yym8nmEOtp1nmCkhOYRMy8KajI2WAzCvvl4hG3gEu
 jnO4yXbvS1XAWpyWjktGDdx9l3Zq91rqABzQNK7WJq/M9NpMdG9j+JTJOyw3IbKLHR2YuxmUUi/
 K/hMHxu8FLfUsIRlDDQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b130586 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=_FsbzGpxyOgX6G1SCo4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: e9vUHalS9xU7OLz5ReoetigxafysNGy9
X-Proofpoint-GUID: e9vUHalS9xU7OLz5ReoetigxafysNGy9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX1PoBFA9jKlxB
 HWf34sNGdPU+A/5M6z6cl1Qu1ub0uG2IROiKVCfmB0qR1QqSLRK35kWSwhFtCB83Bfy5BMkBlpl
 UMiTV/uLijkNmGiutl4jm81eT4sjlW8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

Decoding interlaced content faults in the IOMMU: the firmware writes past
the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
lays a UBWC NV12 buffer out as one frame, but for field pictures the
hardware stores the two fields separately, each with its planes and
metadata aligned on its own, which takes more space at most sizes.

Size the buffer as the downstream driver does for both directions: up to
1920x1088, take the larger two-field layout, otherwise one frame.

Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..b5588fd8997e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
  *
  * Note: All the alignments are hardware requirements.
  */
-static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
 {
 	u32 y_plane, uv_plane, y_stride, uv_stride;
 	u32 uv_meta_stride, uv_meta_plane;
 	u32 y_meta_stride, y_meta_plane;
-	struct v4l2_format *f = NULL;
+	u32 uv_height = DIV_ROUND_UP(height, 2);
 
-	if (inst->domain == DECODER)
-		f = inst->fmt_dst;
-	else
-		f = inst->fmt_src;
-
-	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
+	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
 			      META_STRIDE_ALIGNED);
-	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
-							  META_SCANLINE_ALIGNED >> 1),
+	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
 					     META_SCANLINE_ALIGNED);
 	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
 
-	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
-	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
+	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
+	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
 
-	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
+	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
 			       META_STRIDE_ALIGNED);
-	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
-							    META_SCANLINE_ALIGNED >> 1),
+	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
 					       META_SCANLINE_ALIGNED);
 	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
 
-	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
-	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
-			 PIXELS_4K);
+	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
+	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
 
-	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
+	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
+}
+
+static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+{
+	struct v4l2_format *f;
+	u32 width, height;
+
+	if (inst->domain == DECODER)
+		f = inst->fmt_dst;
+	else
+		f = inst->fmt_src;
+
+	width = f->fmt.pix_mp.width;
+	height = f->fmt.pix_mp.height;
+
+	/*
+	 * Up to 1080p the buffer must also fit two separately aligned fields,
+	 * which is larger than one frame.
+	 */
+	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
+		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
+
+	return iris_yuv_planes_size_qc08c(width, height);
 }
 
 /*

-- 
2.47.3

