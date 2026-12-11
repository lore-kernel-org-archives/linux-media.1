Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985435;
	b=0+qrcmSB/F8MHVZ/JpuivOXcORFwBPwNcKyTecnt5X8hAvH5YC7CGCuYlXeS32r5eDiG
	 Okk9Y2luupuX7oyiraVCEWQSiBHNDl9aWLmHxXuN4GUZs898s36Z55L2Y7FQNzYWKv4kF
	 BV5PV6yydPNpaRSbqsd0F+9oGy2b7uzz9YZQCD+H81sdCx1eYuWhsok4SuwXdfz+UpzwP
	 B4aHUmmZEDHFCFOokUkQedMo3vILj0xkxm8i+/I2Wis0NN4SMPI1DUsIZLah7RTwOJIPR
	 2cN/IQYal5zmYg9cw1rOvx5B+CVgtu33P7qrVYUuostlUU1V+F2YiHCbbzwc+Npgtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
	b=LDn824addGnT5ALSsaw8qFHP8EZ9fA4/2J7lPgmR25zatlTkgdlOHNIXvblnDNwTPxbf
	 ZeBddMQ5eaW/uNNKJg1NXfU3XcDk2AGWN45x3YI6hbDOW5e5g2gBUyOhBRTE58vutXdgP
	 PpPTeq7xiHmKOb0d41Z/NWAcL7ykiICX6pYN1dJPDU8eGdbn109nc3+QVu9KW34fYRI7q
	 Muxww3K0jAnOkGvtvG1Qmz/eYP2wN/0WLK1nvtkR42pooFZ1DtXH1R7Fky5vW7YYklS13
	 KLSpE2WKKCxWGjKYgilraiXPHl7DT9YsJ5oU/W2SyTO4A7j6c+siCXQfe4kl4G72PKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA47606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEHN3115273
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=; b=YGhfPA1uEJIEBDfv
	kzGe8HnnRAgOxZvEJWqO3xTyCihEoAsH6c30P0LrMwD201gqhO+JfUR74vcSz7eu
	Pn/q6gorkmnI4ZikAe5xf49WSiuUSHxkEtq+jPTbu1OJJ8NXoGhYq96gH0y//rY+
	i/x+7XVvZ1OsP48gYFbXk3UxIbKJB6bhQp14ZasoGRHZtI/cIEbIE4hWMVyBzauz
	6T/BEgymznWVr8S4IsSnmQuWRjgafCJYa6+CUHeCGy2qO7awxWHMTIkrNuwvu4Cu
	Y2UrlBrUcgTF1JROsATj1ZlR90icYHSYKTFCPihkti2se6mdOCB3zt91JMpXeHW5
	vj2IZA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjmn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so2611251cf.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985433; x=1797590233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=Qz89XgBlAFmWXGF76ySDOjm+KzBEkID+xXiTVjWIdUWRK8H7w5tNQhJiAWtA2c22bD
         nt/TQIpSedg9xo8Z/EyhwqTcjFTqL/hLAK6VgZbPTS2QVRbY6ELmF7dhzTltMHx4q6xh
         kGloeUjywUEZool6pRlfZ3bGQPgtkhZH4oyQj1vZNcoI1OKf7JYF3JQN/6iIb3RLkIaN
         fvcIhccEjDdOjf919FJNhhuJB/uzQmzCN4sn5GIHDPXyw9PqUJYeH2gjeuDPzdQOrio5
         AuaGhFBuh9Mkr9KjQ+yoWy/3mhhoJwdCPdhUWQSYo+hmEFNjCCQBwOCd1/cwRZ6F/hO6
         UNfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985433; x=1797590233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=2E3CUzF0m/o4fC3/F0HCaVPTxYhKF4SoaYukkYwMLTKACH8fYq/AL6jNxXYKza3FjR
         6HCVTx0NZHxnWvzxB8EHR9kA9RPoo25kMzUjwPiZgH5zohEPfMU267hiOh3DVpE+x5Ib
         9DpWBjYiilBJ3qH+5hTfgIqrfSPdHVG3mgyFt64IDlHPbfhOkCGAmtgEjfT4/RhP4pzh
         YBGU6lGXUNxG1GdsF7s/MJYgnXowbIJ/ApkHwxsQ605JiONss/sAEyxP2/sV1qV5VXTb
         7XsQrs6brOJkLPQCXKQDxd6swon0gTk7GRwh7hHyGPpPblvuWJpBx9Xc7+CWmZYatYaL
         DnRg==
X-Gm-Message-State: APuU4Z/kM0FafjG9RQDsMve1K6GkHsx19hYOfdFZbgINZ1p6SfleDWDY
	oF2qm0Q65DMkfvTs76JD0Mh6Ycg+MpRO4NyVhlRSkjkkVOZHeOKUF3iCB8mjLJmoYB13FhPLCL+
	gXfE6JRuQB6MvVnaF4qXBndZuIYTc9/v+6VBpFbq4jfGJUJ+rvIFIw4tuWKR4V0xcZqbYH+miWA
	==
X-Gm-Gg: AZFdTZd7PIg7MQn8Vm/pvMBe2iAEGOP+0he+Q3dxvHDlTomfJ3Qmt6/tNhtPni7XmW2
	7T2hKdqDedLy8lBDRvRU0yaOy0eKOS6QIZl1fMPSNxMhuWlb4ccLIAGYK9ySZgwxAJiGvlZbGfp
	GB65/FFD9pKJzH9+mARZR9o5PbbicFY3XQtubJOi5ntELU8TdUiV7npZnLxL1PwSj5CSCNYSs2d
	2PTQRbYI9vRMTz16azPtkOs/VS0quWvt4Kib/cuAo70NYErijTSLCZ0Sln/0TlqzSe2kO2fGdn9
	GBbrJ1uD8KaqsoGK27YZDhYCHxfXNeXOLQ0HK0GAMc7nGSktf+MAN/kklzoxaaqYaBsBmf6LyXX
	Salgt2MVwUh7ygWZpy1FZkDwqhEWANA0M565epITgYJgQsYG/QLq8hBzt6SuTdwPf0JTU84c=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84531985a.4.1796985432673;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84530085a.4.1796985432302;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5ed2sm545135a12.3.2026.12.11.02.37.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:37:10 -0800 (PST)
Message-ID: <6e139a77-e003-4c69-a892-81af7700e513@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:37:07 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
 <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX2kQT0yMnJ76F
 Z3zDLu1PMHzUkJBqrLSdiL/8j3fB4gluZmwbM1gfHUbK+ffaVb4hyuF+0iDabFKlM4v8cXZag2D
 Vsg0p07Tpw/1au0vtfu1DQ2efn5Xj0DMTY2R+TaZpi6FPuw5TDdVSRl8aSNNhUTw7upakcOR7Ln
 Eud4ZD9WT/QEh8dDJLHDnisd9T+2jnCis6rEVEMazBpwlll7jZbxJT5dgVs1Q3812wOIj9VKQ1s
 SbsivT3NEFEJVQvvZeNTYUlQwTghTPUlAQcJ0Fq2XuzvP20Lugo4oMsvWVsH2Uw4fZjUq81uY9r
 aH+yh5mzZm4YTC4xE5mMa2Om+GpulVXUSQk5OQQJc16IJwL93qYYZ1PvK/wsR69pv7c0DIw94u+
 r+MJ1aRl3UZMvBtXekGtkWq6tZzJJWQP8Rw06iMz3JnBG6m3G9/lyOJA4z45s0X+U68zK9ABBCm
 +LgwOuCECLDqdl3z4vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXwzq2YQmkvnE1
 S0Npvx41YOF8n8BhMJjQpFL8PB0jMqdW/0lxBnsOZvAZghJ/5CMp5aqPDwHbg1UFFhVZkZIxDL+
 2TxnAk3zuibjPFR39RXRaJewDf8vw28=
X-Proofpoint-ORIG-GUID: yF1S51EckO2_MLFaeGJYklzbgjgN-NY8
X-Proofpoint-GUID: yF1S51EckO2_MLFaeGJYklzbgjgN-NY8
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd259 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EIjyho8iyb3hdBnsbI0A:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/2/26 10:52 AM, Neil Armstrong wrote:
> Enable iris with the video firmware iommu to allow starting the
> firmware from EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
