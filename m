Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848412;
	b=xCTbPTl94uzd23Oh1l8YNxivWckDh/EYjtA746dOh7u9fzjaxLo+sv8F+hJrsw2cJ8nX
	 qFLk1o23AeUX4j28K/BQidc/EDc/44lZadQ6i1yP0d/qYFr8qT4hv/CaFluQH5sK4RlyM
	 nklTnphAbVaPdTM61d5UAlHFmlmgdo1z3BG0KvfyvLu66KhjObY06NXmmv8BGOIG//tnf
	 Ez3vuaPh9Ezr/4PpYSBn9Fs5Hm22n6LkDFsx1kvVkJtT6tkkAKaS/PWbb1vW1YD3E26gP
	 LMBkikvM3DWgvbG+PNDwGyCucRZqCPRdS1+JCAflf8ADt4QKxSK5wCDIeG8wutZajMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
	b=XE1TXvQ7UsgctOYo3HgwNuJIyNmfv2OvaZzAhSyegEqXjkVM0VWICXFQBASPbFVlTqly
	 EH+XbCmWakz74ABiiA36lyGCa7ielsQCtvV6u8CRxWibgXEUL6tXN+i6i+TgJXg4vx38e
	 q/NVktFxYtDKpnLvLhMc69y6/B2Id33QTBKmbwlrCWO3EDUhLS9dyOLlYFFYkJt1QQofu
	 6p9A5ecpH8+awx+vvM2ouFBXcnc5r1hwJr+NXoR5ElSL7dbtZM9dPlVRTJ5z3+Czly2qw
	 WbwwSP+/mhcH1yS8j7hS2hVUWBBe+JrOzKf2UcanUAaOt5o4b8Z1+94B0VAr+pkAvzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3FB606A334
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nfTh1058893
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=; b=KzBTRvHdAPLbIual
	mINHZ2yXGAd3W+kegGD+M2V+1QrLH3nVFs8Lv81pVtQeUZvHnJKuO/pVRxM3Ar8A
	0l7XNxbgUCigpts+oOWIk/a1UjHfq/5dffUILjSasmsrSMvCmM2JQY6TQ6HarR7E
	CkekTYCvzp6GcjoUTnLWP8ul6kPhiFn+K+dRu9VCoTuzwI3h2VOr6yvLARNNVSIi
	wUcWdn5OxnciOYu0JxSlauoIcI8aSnL/fAVcSFlHVtCpruoeKz+PrormtOiHDjOC
	34gznD2cvYfcb0Az93VNHUR2HvKaBpUC2vcGTk6U5o0KmAn9wn8Myv99AOOVLPHd
	VhoJ7Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8bm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:20:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso139923885a.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848410; x=1798453210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=TD7aFqxQvCtvX2cvNdwBOjqmmmQxsmGY0MBvtcukS7CQ+PN37ffSzJaRFvvpvsSVjo
         iOxTTmIIGLMzjI/qQl2s/QApjSJJOmgFZMmaXI4zT720tYTPG0smr2PU3NbnJbbOt86K
         oZVHjzLK3HdSnZx/omEoRFx6OjTUkSH8kqoFj/8MU2loJ2ZWhGC7LsN0mhpj3jT0YXtU
         NCRXHID0EmPnGCZ9uNCG3egL1S0nSPvNHLQvuAvJ8PJYMtpB97owIz8LQVunUh41Lyit
         Vc7DBQeu2/ubXiK043LtNMXKQKMUUi3VKTgyt4UMfsRjrLIRLwsbAmOZQzVFXHhLKyd/
         0DcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848410; x=1798453210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=c5MlUAm+Z7XbV8kibtvC+LSXClQ1b19aX68REWKhQIFyoW5XMhukVMN3kRlGhmTE2U
         1c4CgaOH0PiSK3X7q3uiqeSLwqweX9n6Yqx8B/bALhjkgB8raufx94XfvLpfs3mj5h97
         FdIB2dKXCqp3GKfnzrDqt+vWs1CU8XpJw9BJ1Vmy2XQ4q5/tHfVBVgo2A5GZrpRZHg0M
         ZgD2Z86FUoVSfC92JznOPSNHavL5Qhvxz2Sre0xX3dazu/1h+eW1ZvdtFPUz4IINIn//
         vL0aTyx1aoWNiiuFV4f7WgimwHHK9qaan/nEUnw7skE6JX71sYVUAEFff1BDqHUGhQqh
         cejg==
X-Forwarded-Encrypted: i=1; AL+hErH4bME+NvDMq0O1OWZoR7nrF3B3vI+6ze+zpJhxoicXpjOA/zDEWEjS57b68w7qdz/1NPOpXUPwKHW18g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2dXlZdURNbU3XI3CEZizjj4ogoN61esMj49/pLK0L9WpYxnLr
	gCTewYAGaljWUk1KCDhZmewEVZ+q0CrS4+ie2/ujCIZ1ZvSpp5fdrzMz0d7EzGGNB1XEZeEQ/5f
	fTlSuarqlttQrNrqoTwS0kRgwKQlZTr7dRp5RQRsU45LoXVNA0lODiqKSfxeeMTafVA==
X-Gm-Gg: AZFdTZcSQVhD3c40BXfLf4KmU+mj2w5Zlyv4hCcnIzkhEsooxj5cojAsbTl4ddZBQ+7
	kxxl3txBuD7h4RHTpXEnTrrW59/XgqfpP/Oyq0rUBY487ZjzrcXD6IpPdMTEVc3HdOSmlURz7sa
	EodErxybJ1/td7qqR1wP450K9BjzkLAg7ycPad0vHrbxqrT/rbbm50r2KY9Gk8lGwPp65rsG+MQ
	m9iMGH25lh6TZGEG3KxhjaUNgCdSw0LE3AVVjc9TxxrE2Qd2DR/U3HEuKf7LOpW5ravRuT/loy0
	398Qv2KktUlk74Gd82WaxJCPcGrdokXUn9opqcJ+OY+uhpwSh3PYF27ekdWz5h6AkB4XJRLl0n2
	rMYOjrniAbIBMFw5y2A9/dL44PklpGM09genqJhSxicK4siC8fo3b91ugo/LrEp9kgblmh8DvLR
	2s8u2Tqw==
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160476066d6.4.1797848409738;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160475376d6.4.1797848409206;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm161280966b.22.2026.12.21.02.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:20:08 -0800 (PST)
Message-ID: <34f33e82-4700-43b7-98d6-a4b99bfeb9e2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:04 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX/gayB0GZ1veS
 AFPs4GoGJqRtJrTjFtlR6+liei0aU1+GZ2QtNVX5z5MyUOaMcaGUhV4iNmdjm/Hsq50+3hIvedE
 PXZbzkIV++qlhVSQD8c7ELBZacJKl7I=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28fd5a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-i4dUb4qX26E9a3rkJQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: MC4anUdK0vZlNfCad2Ne1P2Z0FULAflq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4w/wo+zeNI3d
 JHeBoq5fpdwphE7qUDrpRa5Eu2xWWQt7sJbBa0fqC1zFXCovcKJ7sR/y+ZyckMqv1mYfHl9vzKm
 Nu4v3aAM7t3W7NdVVAvcJvyEA49BBZ6GHaXYVcyXjF0FgpmOlJAyl3JENrhekzBIrLlc1lyX7cH
 Ql1w6pWPFiEX1YVW7Mk6jZodi1+lgF5KxIR+7RRnY9yU25COoeZJ6ktKS/ZUQhSLFwQXzwSsxne
 RaS4ZhJMdo57U5liUU8Ftp1UMaer69DkaAt1AW3jupvllBk1vRoeJQwvBfFrKdcnYK2srT/tYyJ
 AG1lBQt192/olOm5EUVnMFHO3qy1eVxwqFmWxE/Xaf+YOY3cH0D3sn3XNXX7ZegR6PuwUYau5T+
 5y4Alufl9E4hSiNN8Bn47xIkK5M1LXTLbH6QeTyCS2j/oo+KyBRnFhmJ++g/r2DccLZ3nwtYSfe
 /m2P9RNdUkqxtbZmd2g==
X-Proofpoint-ORIG-GUID: MC4anUdK0vZlNfCad2Ne1P2Z0FULAflq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
> load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
> That floor is not merely low, it is a regression against the vote the
> driver has already made: venus_runtime_resume() requests
> kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
> called from vdec_start_capture() just before decoding starts - drops the
> "video-mem" path back to a twentieth of that, where it stays for the
> whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.
> 
> Add a decoder bandwidth table.  The values were computed by running the
> downstream msm-vidc-ddr dynamic bus governor
> (drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
> msm-3.18 vendor tree, which is the tree matching this SoC) over the
> operating points below.  Two adjustments were made for upstream: the
> model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
> VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
> and the DPB/OPB split was described as the driver actually configures it
> - a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
> below.  As a cross-check the same harness reproduces the 1920x1088 rows
> of the existing sdm845 table to within 2%.  Like downstream, which clamps
> every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
> above 3388000 are capped at that maximum.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
