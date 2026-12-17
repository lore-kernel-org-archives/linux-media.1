Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514551;
	b=zAvte+cNiagGvYlDvjHzZZGHiqF+VEO7cERpdMHSMXGtHYn/yoG3mQSK8Yk27sM2g+ti
	 w4dj0IezRiYgtlQbmSwrP03VqQNhbN2dWlJehQ0Oeu+J/rWCtZwUTO8RgIAwRvUpk6k+j
	 /4QXqY+efbRmaXbBy/cj7Zjmb1tCliB+qO1KWQjmUyQcjmN3KbVI1FijPwPA6hXqg8+im
	 U9fqv/Po7CUjcCgr2SvAVFbP2y2NNi57g5ej0Y7jXD3gdqwuCkB7gcDBfnZR/aiGxNy8k
	 UQbxZnm/8TJjIFhaZBCkQxAhgo1jBF/K2dPe+qWRYHYGIRUkTa92AGDYYeGbkgpT6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=cqv7bxuVOA5qq3nTw+BHIrnbidu6UWnvx6bsByBDUekTKFJ81MhGq51wzZCakxiuMi/7
	 UuOh19F4XJXxm7BJDf4CsTxxlSPiz1c2T7a97+3tVqoWEMD/t9cZ6/78zVvnyBdmlCoFa
	 fDhoMQwgrf96AoMF0jkk+bsy5du2sTf5bb8fLLE9VwESUmWXnrQPG+d6MymTV56MKbG+y
	 BLcsbarX7JRbT10LA2K8OshwMfoAiBBaayFcDZVzVGryDs5M3LXTIAyJkiylpE48xOG5O
	 iR9m5LuhQ8T/brn8sQmN3cbQC5afMgEvr+bRbZtLs1DvBms+Xzj7nnxwbvUEBtgqTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD64606A683
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQe9C3295516
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=mFGNzFFlkLz5Fupv
	JGYyXhNzRANyXAQFs6diYNggtwyl+A8cHjmJ+FGQk/Prxw8ka/mJZdKmPkDSaoaI
	yPhLrhoqy7XwU909H6ebTv3djK6fBLpf7gREMP1N7uEvUVbQZ+vdD9KDqzj10f+I
	Ag2M93OLLpKM2Yj+idQ+9igm4XXGTN/dg2GCTtHTIiCSOhPgry2VsSma4+JHmIZ/
	NamGfV+LSLndnWSmU4rh9aFv9zdyRNHDbEfh6lv0UgdC4Vr74gymuAEfnZQ76sCb
	jrf46x8zbg32c60xbcrEyLVpFsephOQtqJ9N+rX7BvdQ7vvuXrvxXDdV/cVzCMnI
	A5AEDg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso202237285a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=Hq80Z4zI6NCeeSjaojwDCVsU4Luo+k0cosNKvboz850ZzgozQbhFIQw/uh8RA5E+m3
         ppiZ7h8UIN6/n+vq2Ldx+FbsuygkXTY5mTo9UAtej4Xex6N9Y2RWbXkM4ilyYrtSyQdQ
         SA9rP4mO3c25dWEXhysYnHjwGetkm6KfMM2ZuytweWMjIT83TQQn8Z6ovsij2+XXT3rh
         GB5j2iDM9hhXyD2+6LHWeSB0ZH+8VIfLloBPM47VT6fqa2ARS6Ew8SRXdMXvHTp2GF4E
         e4U7zmzdpg8mfOpHQAIS7bCiWTkTMlKkq5HWzqSS3bzT5VFcooVjfytcB5sacb+AhuPL
         p08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=zXy1WDkbR32wB98RxF8wWhJpLGEkS7wAU+xgoPsW3wLzL2SoPyJ0ysPKIbqKGatgXt
         ZQnJirDIUyMhxkAVPA9RoH9liCciUP87SQLpIgLIhMcsq+xAZKYCVzVriRKoq6/ze9bQ
         oAcSYXq+kDim0tX+SMCggjYdlEXxsbdWLZWzgnoWpoXBpHPJ+B9TLnh2jMJv2QH5t3pr
         M2yR5Lfx+dP5YJHx4DzVluLPnyj4EPpRBmV4ts8CJAfuia/hdxqat8vpR5QDDceSZOiR
         zqxf9Ie+T7Bx2OpMFHh3VlPcl/OD9RstSIQCjtjF2WLf+E3tjgM8/MDmXpk7lVSQqs87
         ZUrw==
X-Forwarded-Encrypted: i=1; AL+hErHVQ9ZXyilRFi8sm+fje0b1JGilEpQVYnNANPL3Fkuvd4qbmGXQPhY/X1Hzx5npKuVKnuhmIFkA95lPmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdPDInM1kKXXNwpiIKIJ75LEh/e+69Y+UAt1tHenTGKfTLQ729
	YCKsoGdkGCgtIxBjNgJmpb9hD1WdgMnBV8AzC+NGfPDn48ygdl+Vae/pwbZiYua6cLN2lzA3XXv
	PTG7IohZFiTUEAlKtk4mXnCqGlDZuDBhVGWTSo5a5LtFNmgDMZfo2nlFRPTQ3PZ5mpg==
X-Gm-Gg: AZFdTZdZSyyo3oq+yM3n0x6OW3Phq+cnIaQp4bdp/XUPju5H0kXXOW+Vqmjnbk0Ka4M
	0Q/493bTQMC+Sm7pWfnGvSq9krBT6rbXdOu72q4nyIOOikLSTvVqU90W6xbnHEB+Ly35U6EFegI
	etL93Elcx3jXt9ukE0v1N8CNOgJzCX1d+D02qBmLmeLQOpZDdoNEdAw8WVc8XMS2xMBF3s7r/+2
	eyFkSOWwI8QHPcAYGWCpoZBDZUPnqC6K/r149s6l41T3WZTEkVdfL/xHG6aH3E6yf6ufnAtiHdC
	Rm1mSPVFW0tIcpLjp84Xfq2wpj8qjLMTkYt6jCCTTOb6gd+fuMlJ4Vw9AQJ4mShpCUust05qMM/
	c7Q0Xk5+udRloZevhXOaxZl7qcskK9gdOqbZjrrKwCKbPiwjfOM28RT8RU7nHvrqZXSLXxq8MuI
	FQarbJRnWH/OcPhwyScPyqcNpGsZhWDr04KTjzBgAUdfhf1h1mdcZOnafKNT8e9KQgwA2YZwEk
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570614485a.33.1797514548786;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570608685a.33.1797514548195;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:22 +0200
Subject: [PATCH 1/7] media: dt-bindings: qcom,msm8996-venus: allow an OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-1-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UtrfSKhMEUsyv4BufdCRP1pqtR0JnVHl3mY
 JiDdFkcgt+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLQAKCRCLPIo+Aiko
 1SZyCACp52BAF961Ey/RSkTlvq+MrZAL6V77ojwb3MpvQN8/vnicp+DTwdQTScxnjvG1nY7rDKK
 8WEDOx4kIYSN0W6Lww1LjQyJxLZ16sdCxRZsVduinJ40fhUqFKqjzlOFq136bv49w50wmn/ZBXM
 Giep4UQUIAKY7ijIsZxRIE5pvk3a0+ZSUpR8FL8wcyAOzi5xK4YRy9qVrT/d2oDK6gVpeOyqXwx
 rnFNy/duOVycrVLrVxGbL/Ymao6wbxObknW8jtI8O3VB2o4iGdyo6+kT1YuJR5zQpabRuMsUnfZ
 Hq+Fvz0mLHuoBk//eVjHboeLw/xvWB837oDxfoETJ6Vh7/cC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e535 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 7A04610sgFzDE0ddJGGyw8bNd86gImZc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/1H8Ev5lDVn4
 0Ty1D0Wy9L5aNNMV3gf+VM6KaAb7gRnKJbp0HjL0XlIV8YeHYVvkt74eSWzOYSjYncfBUL3A/AD
 GKHhA3YlTP5+9w8b2WDR0AAQ31zS5fY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7WjHhl2Tiecu
 SUf72G0S8AYJPrDzd+otUxtY0MRAsPmMKmxfbWnPn20WUTJrkC9YPXQZ6jk3n5Pl4ZxKtXIZYBB
 eBVmsq74Smt0befoHJCv4jntOr64tc6DtKk84ye0BrF7Ojb09OOZ+YaTo3CchS0m3BmhY4H3mqo
 zMvDnZl0fW2at1JptVbAqg1wCMVrtzEMSKp3qqZWm/gjeqHhsCrVI093DpqRkQoUobrugXDxkYN
 VY9aUVbRB58yxi8RFyBzSIeyEmdCvw0xz6yePt0zwNqfka1djzXOnmwNoN5zUciOhnon0lIrfpl
 5cFKQTMX+OciZe0uqVnlDf6TXBdVQTeezb6j8q+hLY7QyzJxP9P+Cbk0xveamGAOw/4HocX6CP7
 A25W1MKMAL5xkPo0kMMWTxRDusXlyalgquYQjcwEOcz3JCCkB6qtgAECnQs4K+UfdkbH5e4lmDC
 ZkOGfjI/J1MU/FMoh/g==
X-Proofpoint-ORIG-GUID: 7A04610sgFzDE0ddJGGyw8bNd86gImZc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

