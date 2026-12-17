Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514564;
	b=RvE6FZyEejfQskycWPsobroQnzBoc2zY70Lktpp2gDzp2G6kumFhp6NrjpbPkkwGliWp
	 u7PAtI+yV7y1rpG2kLXlpapzI8jQOb6YxHjmmIu2xeH/Cd/8Fj5TZ4IR0uQ6nTn/xaALQ
	 cP4udXGpG7fOIM4L9cQs18ETV8d7LeeQIzkGvJQUKqHbDgCrBzadgY0adrsYgE4dGb8/1
	 XLXk1INNXWgPScRBRiUYCD7T9yY3eGBu3BFVqyTPZhv15yJtoo3wxffOoxG89BNUN5pnW
	 wDkKRl2Y21tyHdFRlD3TgYM/yN3CuU5nEHpuKsdlJy+PNrvnH7/M9TwNYi1JPl9evig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
	b=oXsnyMh3vmWs9gNpDTmM9U7VaumO6x2Z17MBcsZjKVAHPVNrBw6WzyivSwsgtpcqZw1P
	 AEkYZUmmoSH/srADWGKwmc3DNz33RCnbO4DSGMx8RmytYgNBt91cSSJkMed7Js2240xK+
	 GD3wt3c4nTQVazrx40Mr3m6GirU/s26Lok7kfJmHIZMVbJPlXdtDbKNGrRu47a3j5Scxl
	 8YOmeUaBU2l+iPYA2cvFLqUwFBLxa8/m18KDv8uPDZblavMf0AHWmotm1n0MiOVkMg1GP
	 MTDUXI4yUg1r9mAOjBIB+KuOdFd3C7bDKVCK1BXsiDpGQSt06jfvkPbrs4Vz08Ew8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTg8RPat;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YprC3NQ4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19389606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTg8RPat;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YprC3NQ4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOX33289012
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=; b=JTg8RPatpMwk2T8h
	kw++KOznjvqAoeVEurtwgcYZ22uz922a5K0ROqRH8HTV4dtN4xFipbIi8VZkKbOg
	G4zmHAM+5OM4/NpEW35lc4DX8WWMaw7roWeJJiQXxFXV5Bklw/Vm6tzmW21BG0lu
	CGcI0z81DNpO3wba9Iiel/UZGgvzXojJ8zCdQOzRAy9aeParESleQsl0wbRSURQO
	zJ7oss82fiuHm6KFVkhBXrjzL58IdugSWhQpoymOSaAvww7vWbe3T30fNRIEw0y4
	GPOgLh3dY+wTlJJMrI+c1zJev5plBMVlQSY2VBJprMZXced035ztbyEZFAf6F0vt
	uHrykg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhdn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so150472885a.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514562; x=1798119362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
        b=YprC3NQ4hxLm9jaciujXGrfYVZuwwzLcM5fN5olCDzCFQ3+l4k5ZvYZjA1qGNawUvU
         FU+GhHvpIq/rX4l+cOl4lrkSjqFL3hw8eW9qr+GJW6faJQYIEjVp/YRFhY+iXfdsm4q2
         q2Oh3j0eWm0hizBQt3gbjB2E8I84zVGyNHoD0LnVtGUnsuWh4Az5UxW+kCnZcvoXyfsW
         CitoHkeIeGaUE42Az45EkTClRO0EhTTDMqurftG8bHTNcNoYrbMK6TxTdc5uyXnJj5Ea
         vRcKstd1Ho3npZFJM15O1rPPoLXGHjYbQlUton+Z6jJlaJVQ0QraBCPkWoFo6oA1Ykbf
         6YhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514562; x=1798119362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
        b=HK9cEKbNeshHOYLzqO/+dIJQVyScdlbzW5CfzeJ0fgjFZpSngaeCCQGBHvZMODokwv
         6i1lHJIsdCNrwNT1Loi+yvJyzuxNgxeJy6Xj7/o+nLmfc34GMHYN/oS/qD/tvk3mOxlC
         K7ixWtqZR7juwyIQxkzFCnw/XAwZHOMoh8K8H3qmfmJcPagVr8zhbT2aS8sor0l9c0EF
         Y3pBp3JaFmI6pwHCFTLO7dUm3Nz3IUCCp1rePti30O5gfU7vcTtk4Pf7HZpgFzEK0M7M
         NyDEzXDiq1ia/aXvMrjS0pQeQO5gIAY+tphWQxqf6mf5CUqwW7cq73RSmdhIVK7L/fvb
         oZ+w==
X-Forwarded-Encrypted: i=1; AL+hErFypkKJO3we8erkRUgDN9rPG/w7bGeKW5SlmxFdOMHV7R2FL6rUOjpjwlBVI6ywy3WQfm1R/vBVTWHePQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEd5YXiyf6RlfoUolWWfiU3nm2N5ZVN3oKFKucgsz2mgMAoXcrj
	Fx+n1uoErYQiB2xBRslz+XEIidUOtqs4uJCRtyyeDtWbVeDJ+oKt7VIVvfww1Hf5NurGsxJ2cib
	ZoytUASXgAq6hLxUjAyCKoKAeT8FDXIH7n03AS0pKnd1AKmEsltMzwc+I3YfLpCWTog==
X-Gm-Gg: AZFdTZdtI3n5n01IjJZggFZQDZ98DD8AMBBq5fT/EBfPTjsdlqavWQx+TbjdNztJwSh
	9QpuCVyQ+ycfkNMzkyzMCYKAe/vJ7Eoyc32a3+HNQcQlJJc0GC6ba74K9FCZaksAUHeMN6intPK
	vDnfhku9m1Jy7k6Av6t+3jCDGLO6Lt0jzTVUiplR5Bt6Yu0YCRSCAxFttsrwD6GSzHSfOoawtgs
	IBRmIX4wgUCje6zJI+tMbT9F6gFzENqeXF1NNhabGq17CPLlwt2SxTxDrQm66XJ/q228pQVzfsN
	OZ+Syr7cQHV0bbIQVd2P5vRQJIdsHqdd7AIeVQr+GOPVXtoTw+IlpY8ucpCdR3gzw+rZ0ShIWPh
	GGGAf+yyk6aGa/c0GrlCSE7ETH+kP0r2E4lit8GXqEMrNO2FnnE9AOIIuMgkvuFnK82U2yo/4IS
	fgUtpe5Ptqe/4sPZPaARJB2OkUDIrnNeFwz/YEdXPjLuNhx7Sl4rVOpPaaH0o9mSamWUgcu6cu
X-Received: by 2002:a05:620a:440d:b0:94c:96de:9e5a with SMTP id af79cd13be357-94f0e884d40mr275539585a.6.1797514562341;
        Thu, 17 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:620a:440d:b0:94c:96de:9e5a with SMTP id af79cd13be357-94f0e884d40mr275533085a.6.1797514561790;
        Thu, 17 Dec 2026 05:36:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:28 +0200
Subject: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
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
Message-Id: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kEhsMtu8zttbHFUP5y3YCSXqeAVHyjuytnDByqIMo2Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uwt4APP5zWGIThh6Htkne0/W/cfLJryULqy
 oJC4XfFdZaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlMAAKCRCLPIo+Aiko
 1ZP9B/9EXdBlvYCosqcjPfiTzSOjwLcgV2VRl7nH7td6RBiuHmhv19DQacB5onh4bKiZX3PIXnf
 OsowrVUn/NBOxDg0EKyvWna8cUMjqdYfT8M+NjNTRAsj78MDHAoJOJVpFv+FVJ8gErsijQOnngt
 gVFxllUkYLCJRJ/Ku6/lp8HuMey29VlQL/c1Uk2HTA2PBvI2l/oIKpesOzozHQh4Ukka/4YiDpZ
 RX5wGGPkpAc0Hf8x6mgMdwrAgxtRYijZzGUgXkQc96WDedtmBI9SAPwaHCLHSl64cIUCQ8m53hM
 0VTBWvHwh6va0MMSq+mNEvaU9AcopKfdshHY/Ky9PDWZRA+n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e543 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7KlaJU8cUhLX92bxisUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX8wesMA2HFG0U
 7BFuRlhewBVHC8+UcfUvKFlSvYeBfRzybyDOHjZ5VG4XZ5cy2670itcuuDzBQl/fT1QYmSmp9Ko
 ODao8Cbd68YS7CzRjCLkLtCzDZszw6s=
X-Proofpoint-ORIG-GUID: iQL2rLeTBFYZgGCppqie0YCqH7974jfE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3feElSUAGpIJ
 2I7Ys2nH33XPyuMt6ZRtqAy/32R9CsG6sYdBPX4TObykhaMldI5TdLrF1epSrfdB/brGKLoABRv
 CLoHLbQ3w9m+Rtt6Nqkm1btQpqhgSHPCu/RfEPbNXBGDvpLORk9bYCygLh7SJ5CtsPXcqRjrgZg
 VxEgIKvs9YwZumQPlGj/I6+3Sb+kKIx0YkDW3g6q1WHEyYypYJhqq9vTWo+gwajapxplnSOKhik
 vojraFVFztbJa6KnsSGR+53qf+gkdty5K59fv/1XBCXKif5k4cEu4xm8HyC+0PsnB+pBo0BTTU1
 0cq8NCkdzPeywaZOtJmN0wuRgMPSJzCu1/NmH0dPPzWAttwS+Cr0GoW8UaFXzPxNjrU+1DVUEBY
 XuZhzrYsMNQSLQa+wP4ThCDPSQ9qLPLIOxh9rm8ZAnqn1jhV44hYzcs0dXRbIl/P3NJ/vGDoAnD
 vjp70RnYYjgA0U9Qm4g==
X-Proofpoint-GUID: iQL2rLeTBFYZgGCppqie0YCqH7974jfE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The video core clock tops out at 490 MHz instead of 520 MHz while
decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
used on early (v2) MSM8996 silicon which was never used in the
commercial products. Both the video clock frequency table of the MMCC
driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
MMPLL3 divided by 2 and 3, so both come out lower than the rates the
voltage corners are voted for.

Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
subcore clocks.

Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index f1050d528957..6c5acce82a7b 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
 					  <&mmcc MMPLL5_PLL>;
 			assigned-clock-rates = <624000000>,
 					       <810000000>,
-					       <980000000>,
+					       <1040000000>,
 					       <960000000>,
 					       <825000000>;
 		};

-- 
2.47.3

