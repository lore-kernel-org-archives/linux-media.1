Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678846;
	b=A4rFvEYmPM0Vf+GizQxx9lI3DINmB87IZHqJVXZMR5i1FQG/PJ8vfwxFXtovox4gJkuI
	 xZdNOJ3ePDIlDRcRv+E3QeFsFVXVNnz9wCJX/YpDPKp0hcYZzu6AdOb1UpjFKMpu+/kJz
	 SEKe71SaIGNv8DvhuPYOeNDQZ1C8+IiaCFezLjq8keLBDYtvhHiidvvUfRIiL0sX4IBip
	 MpC9mos2dJSLppWnb5nZmpZglOwdoiWQWUKRINv+vcbagwgDqc/vAJT6cPURN0oua7nAq
	 cD0Tc9fx6a6j0T1nSL/F4vz8oHtqrGwNIr67yySon7zLQeGQrjUpxMBVFOCqYs8eHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
	b=c6CsCNh3gzUBqHXxrPWk+HEkJ1b7ax7ibxRQevPo0vNCJHM0pod/iwG6eqFG6U51iSJv
	 v/VOzH8an7OlvZOmgJLsrx0gULx16RWdGaaTDVuh1a9k5fyMF1nkh4RDa8PpEprejxcSJ
	 0ABHeS4fMg9cqhpPKgR5HUsx+DK6D+cWKCd2G3Kc+lKlCUZTIcN0bMIlOowa2VYbS8YYf
	 ENZfc/NEBYmZBrcnB4nAG6yp6eT5oSGCw3NI5WBNx792j2jOT2/3cvB9oy4TVtpOhCJzD
	 881cy5XPkp8uLP53SxR1aZj4ewltpYHa9uCkAL8aYi/u7c3GhhFuVDk8xbsC2rMyxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwVqs9Fj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1bJHyZX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2225A606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2225A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwVqs9Fj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1bJHyZX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uB9o802488
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1JgXjblcDKd9CyJO9Oyhn1
	Gi8VgCG32+PsjPFGEDR94=; b=ZwVqs9FjEoJfQTzTQ3w42WEDfvMEH/h0UTLr3t
	6G6Pdji4/ooxdUJ8BSqG5gwlWXX2CE5ucOaQ0OOA7lRFeel4+fZ44CFFFJKd7Uh6
	3UakUlfbM3m3HASZZS1fzWg7AQD3yL9IgPiqATgzhSkBxfOuLfxaQKqYV0UZTbEd
	C+TikRP+Mvs9OkboJn+dvWBwOYjXpu+oui77yQFRcwDKbD6VoFdLSDnwXr0Gu0sz
	/6yA4/AcN2N8oHTxzK1ZWF65BOxajoRzRZoGUo5L4Cb9hD7VPhu5TO9WnQ8Uc5mX
	UygVrzftn6hkmWJh2TLlo44GYocoygqhm+AK6pxMp9M3fxRg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so532600285a.3
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678844; x=1798283644; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
        b=Y1bJHyZX4yZ0IJfmY7EqzTjR0JmUz5sQufsPImtHlHUCoyZbc1JVWM72se64iic11P
         Br02tdIpnrOn29LafMHKBrH39f1wdG5qlKw8f5Ts4nTgcCfEid6Y45k9c22S4mdJTSL+
         yVMZlUbCv8T/2TBgyvQ8RQMkncINJpwm0BQcCakJ8W6C4TgSq2AZ0ii1LRwQECRynw3T
         VQUEya4Q5r5az/0ILAy5A/gcgjYggYUgUj4rGCEz+X6VOPV/H3DIfz1kZ7J0Rwe4iU7c
         Raoe8A1FI4pA5rqvkiDJ8WsbuGpxeE03X3wcPjhDTDwn4oKiY8X8p78y9ZmzwC5JZ6XM
         B54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678844; x=1798283644;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
        b=UkBZHBoHl45FvqB7gIRqbkQKL3F+iQRLI1M4FaSWMfwP7MS5rYMFtTYo4bzpf+DZUj
         YR4EIYXcVjYDvOU+t7jmj3PYgIrixq5TpeJbvWFHXBsUhWyfSulQlVGE9Xvu99WO8Ujy
         w5m+5QqBHCjI4QDHD0Jr0e73WmydO4qZPjkaPCGv0xZp3+sRofK8NsgbRSS9KEaKUnXX
         MHv2tabeMiFLYr7Hz/kaaCjN8oVmZ4oZJ+EggwtpEiK9PdIF467eO9LhfmOaGs91aeM5
         r/ed7ISBEXmihJ0RzbtDr+oQHwX/pblTCLKXyMb5ajx31mEi+4NMaLEy+fVOapyK/cMy
         Azyw==
X-Forwarded-Encrypted: i=1; AL+hErEzSJ8WN/2brNtj+vUVBfftPdlA+07S0OX9NWsyOm3AjK0Zun7zyDHXE7V44q2b54w/ro2oZxC/2G+N7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ+0a78rghcss96giZIi8BmuoLVnSboe/nwDDJJEwGXgYcFr4Y
	fpFMN8myfR1eFWSqnk1URCj6ymr9//KOz/lvPsnSBXcsaLFI6fwXlMODZQNaVveDz+OTL9XQrBe
	HzCGV6b22NTHPLdqnS92JhFV3spndg0VU/EJ/2CWRBTXtvcAU7bMhfVecRv7gxglTxg==
X-Gm-Gg: AZFdTZfk+XAdOD7obxbfYoMuBV73wsGmtYUH1tJ9sp8SXNoa1x1kk6xovnIg55BkXHP
	sDFzqd1L8Qchmyd0yJ2EkrX5iKMrx+8K8wA5nWOghHPrnjxtPX/hj+l+DN2xtoJY4OS4e+PYETB
	PvmY9nB4M99Cw0P/26cMtmNbPpfOUKCkxXj+DCnLT5HcLXwZ7sGyIxr+JoiwFH58wPfE8X2cuQi
	Jk7xPuIqiGVSIWZ1gnOEWzp+vFtZEm90IxZzKyYA4HH9tr/mDnm9Us60LcoxW5u5J0b2OVGr4rW
	w3p314X4L8hV4c4f5bVoQwNnvaQlmtGDGYIBcBO27OKOY3j3iTiuzamqQb3pDnsgBUgGfiAI95o
	uOfLXb/pD3UKIDdb04YzSk0OM4muiy+rMeKo3+9IX0t6bxaE4aQRSEqW117h2KbHimB1MInezSE
	3e2gOY5f3113MTQvBP9Iu7wafCiLhGZKfaPbXNFsmvAp62+YFSxEgHAi80ku0mm3iAWihP5595
X-Received: by 2002:a05:620a:410e:b0:94d:9818:fbeb with SMTP id af79cd13be357-951def4f76cmr251196785a.79.1797678844259;
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:94d:9818:fbeb with SMTP id af79cd13be357-951def4f76cmr251194385a.79.1797678843800;
        Sat, 19 Dec 2026 03:14:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/9] arm64: qcom: msm8996: vote CX for the video codec
Date: Sat, 19 Dec 2026 13:13:55 +0200
Message-Id: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPNmJmsC/3WNQQ6CMBBFr0K6dgitgpSV9zAsYJhKjVDtQKMh3
 N2CazeTvOT9N4tg8pZYVMkiPAXL1o0R1CER2DfjjcB2kYXKVCGVPIOxbyi1LiDQODMcUbeGdJu
 hyUUcPT1FYw9e6x/z3N4Jp62yGb3lyfnP/jHIzfsbDxIyMOWpQ11i0+X64pjT19w80A1DGo+o1
 3X9Av7Eff/FAAAA
X-Change-ID: 20261217-fix-8996-venus-3c9bfe9b0cf5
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3384;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=v/zvHb9nEDYeQM03Pns9S08lf29kCIgyVWq5dI1xk+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb1aYL+mXLudvOwAA4Yad5TeYxlI3Bin1kEL
 E+YSirVABiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1e5fB/9TOKkTuokg/OvIGbuRBT1L9aMZ6OAmOUJa+/vq80KV8iK57KJyIqNyoX9Tag//lA1dBfT
 HGLWhKXABJ7b92PXW4paWo/LPjF6FH3AQBV5uYIc05TR1N3mls+LH9GEubOQkxTsffzv0uNdfLv
 yjjpyeYafPyIEIzGLj7QJPtHVfIvSTphTYxJkl8n+K1c29dV/ecsQX7/mxY7G3ko8lYmov++uxm
 c9tBvnDllK9ze5odvj/agIwwy4LXICKvsWBuJzzdlwztGi/1qrFkGTLIrv0LBZ26Rs3Lewfid6D
 1B7ZHqFFMUP0PTkz+F6QSXCAoejhrJhBcfDuYy0oxBUgUVZq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/C3nq1gHyBhg
 9Z5fOmlA0jmRr2rFgAIHJ1GIlYTYvHHD5+Y82IlyBF9xwuXvcL3dSJbzqwPdSneQsfw43N/K+2F
 zWY6z6xWtVKsOXmrc0+1w6KieX0M9fGntpQW+CdTG/GSOk9Hm2cimX8eMyEs1mCxtQt2iHB/qcF
 cOX7V4WZQb4ysRaZpAIFcJtQE9gkq1Bq4Tf9Cf38s4JKjwXsQhlW5TWEiXE0lWuLaOYKdhzClIX
 SiWPVO0gNy//kn/xzOZR0j6GZ0WfSalImVZFBYXs9yDw9Vte8rRCJ4W20SP3HvIEw3IDT/Qcxz6
 TP/qRM9JzcWW+shSow9XJMKRaHMrrBpINrSlHpi3SGxUR/s0e5ObbCKDC65uUAIbd/17oTxtS7+
 CdULM3rOtk8pxun+rt4qBB3fEEq/X2WSn7OTI14n2YWcoiZJSq1OCiQEIs7cW7CigmImh1sEzSg
 JDfHfwJA9sd6L1OePuQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2666fd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=57vAEU0CWGPhLNP-Xz8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: hV23LVPB8NABVqnWXX_CvVVyFW-DkeEw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7o0RR1aaLlJg
 V/j62gip3cYSwM3eFaCJWEyTSfJtnou/9zsZBzLbm3L7JWqOqC7jKsstPSNVcSQ2wzJMa9iJTkU
 qqOqHgJhD4yANFf4+0G5cOheDXuXfVw=
X-Proofpoint-ORIG-GUID: hV23LVPB8NABVqnWXX_CvVVyFW-DkeEw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Nothing on MSM8996 votes a CX voltage corner for the video codec, even
though its core clock goes up to 520 MHz for 4K decoding. The clock does
not actually get there either: the device tree runs MMPLL3 at the rate
of the early v2 silicon, so the top video rate comes out at 490 MHz.

Make the MMSS clock controller a consumer of CX, so that performance
states requested on its GDSCs reach the rail, give venus an OPP table
mapping its core clock rates to CX corners, and run MMPLL3 at the
1040 MHz that the MMCC frequency table and the OPP table both assume.
The MMCC driver also starts programming its PLLs itself instead of
relying on the device tree and the bootloader, so that the
assigned-clock-rates of the mmcc node can be dropped later.

There are no build or runtime dependencies between the patches, so each
can go through its own tree in any order. Without the OPP table in the
device tree the venus driver finds no table and keeps setting the core
clock rate directly, as it does now; without the driver changes the new
device tree properties are not used. The CX corner is only voted once the
venus and device tree changes are both in. The device tree change
needs the two dt-bindings patches to pass dtbs_check.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Clamped the 4K bandwidth values to the downstream venus-ddr maximum (Konrad)
- New patch: lower the subcore clocks before the core clock and its CX
  corner when scaling down
- Program the PLLs in the MMCC driver at probe, except the voted MMPLL0
  and MMPLL1 and any PLL already locked by the bootloader; the DT keeps
  assigning the rates until that lands (Konrad)
- Added a [DNM] patch dropping the assigned PLL rates, to show the
  driver configuration is sufficient on its own (tested on db820c)
- Dropped "clk: qcom: mmcc-msm8996: enable runtime PM": the vote reaches CX
  without it, verified on db820c (Sashiko)
- Dropped power-domain-names from the mmcc binding and DT (Sashiko)
- Rebased on next-20261218
- Link to v1: https://patch.msgid.link/20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com

---
Dmitry Baryshkov (9):
      media: dt-bindings: qcom,msm8996-venus: allow an OPP table
      media: venus: add a bandwidth table for MSM8996
      media: venus: lower the subcore clocks before the core clock
      media: venus: vote the CX corner from the venus OPP table
      dt-bindings: clock: qcom,mmcc: allow the CX power domain
      clk: qcom: mmcc-msm8996: configure the PLLs at probe
      arm64: dts: qcom: msm8996: add CX voting for the video codec
      arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
      [DNM] arm64: dts: qcom: msm8996: drop the assigned PLL rates

 .../devicetree/bindings/clock/qcom,mmcc.yaml       |  4 ++
 .../bindings/media/qcom,msm8996-venus.yaml         |  4 ++
 arch/arm64/boot/dts/qcom/msm8996.dtsi              | 38 +++++++---
 drivers/clk/qcom/mmcc-msm8996.c                    | 84 ++++++++++++++++++++++
 drivers/media/platform/qcom/venus/core.c           |  9 +++
 drivers/media/platform/qcom/venus/pm_helpers.c     | 33 ++++++---
 6 files changed, 151 insertions(+), 21 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5

Best regards,
--  
With best wishes
Dmitry

