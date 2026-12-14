Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254769;
	b=2UpkrQtpGFKFJAvfzx6O0eLtVTEvgF892JzQIr21SvdwXZ2AiczCCuxLA4ewhDJvOVK7
	 MNlS3TBqtAv1gPZjNGkowyuNUDPSx1ja+Kulkh8qU93la8SzK5GwvEyTp+puBTrvQrPbY
	 cR+OcVTZrswFu9AbfkEDeQX5XqkbPjMzC6fbbTqv1ivL6JeqmWymSYkPedHlRmOodeDJn
	 gqVoepYJ0vpF8j9ZPI2UFxgYlNAdbFYfxkeMBdHX/N8aro5XJ2C5JdBSBQmEGByf1FtTi
	 4kg6/NgQHFfBuB9WgEk1BivEi8v7sBtnXBAbK1zooNgLB8xwyZSxkhx2tv7Op7w3PDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
	b=paO6oWpmp/qc9G39CRPbrzdSD4LwiNbF20pgvud6vRXDVfxCJmFz976cG7d0xhazSmtZ
	 Y7k1X3KAXM0bcdkAbM+QN7O9RBk/uFzvNUtob+1sf3qSKjeFeXhjk2EvfMLwYp7CvTZaj
	 SkSMUCkOZM3AMZFLzSScF7W8VsN3loUmmJ51XmJvrXxoB5pWWqDBSuXCF4nANZMLHQenF
	 1Dbd6t5qS9QuXaTqiVcX4Yz0OdK6f3GrH6qpC0bVXBCBGJfDDVVwsT7BegFqULjkbVOy2
	 fFydEVVLAZzb4theF18jr2y5o5hll65kRev1vE0jT84xHm2NEUCt0TLYlvDMjUAG1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D957606A331
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D957606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIeW1197314
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=; b=OpgPFylSOHomGHPM
	QSzHIUOcGz0LeS1o3IeSeW7e7BsVfZ5Muysoq8MoVgaSYKQv6VPaXrBWOPAkJjWO
	w0hAK9iwYk72ks7WrbI95rc4p+s8+HLJc0gqBkECn2FfwFyxMHUPKPPbw8SA5lA/
	MKGMXqH7FHXQ5Z5GXAVKtrC1Ly3vOYZtvpEA3B11CRcEufoA46Yp/K/15D5WS24s
	0f/zqF8mJ4xMqoiwODBklDOo+Z6D/EifjAG5qFNtcw8uySsZqOK2JKvCcPRIcrHz
	Mnmr93HuI6sMQOWJLb1j2bSNq5nImCdGwth3kkOl/JVPSayBNQrXJ0BHZtByPzbK
	V2oOyA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8fnp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eac84f7b7so2305791cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 05:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254768; x=1797859568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bZugX299fn/bR9HKbAHRo/6jVH3tFFVre+sF0LrZ2zPQ0IKFYgmbW26QqrVVQa5aW2
         NDqPaYlReMhAfkXqZc98pgucbnoaY/3S0CxeUe5HUX+IHMcZ3wRYIiggnv+GdxK0r4OT
         y5fBcgsmQB+UU0RKwuYmtjS5oy8HzQ6E3i0xtZgrsaiwsAimmvl+0cptj3aouijJYcAo
         /x4EQX1PTtAK4Fw27vHnUZRfH5H/wT2iTFEhsxG6MBepw1XCmBqhvNNHlIC+3X9wwYMu
         AOqf4i1Rf8ie05YG3kYtX0B9mx03PoHAa6NIimjTLhzw3F5mK/Iv5SflubqWzsL1i59B
         Opxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254768; x=1797859568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=EhOVarrkxaYQy9ENojq7n5LnS361DnyQoHZs+31lw0SZye2eRVpnce4bJDEc6/bIYn
         k1Gy7jlYkUsoWk/djWPoFv7WVxJlRj+x40CJ3XrV9HVlPUM+Q+QoljeXuclv5deCFJW2
         iCkP4nyuUwXVv9Z5X3Fg+anVKZ8DrgsTV5bIouIOk6hJLzt3dd7JwcPf7sWXHLL4cNaI
         OgFAull/z37lJ5jXr6/giliOyoZv/CKx+Cm/vT3KTTv2IzajJQycfJULKM24dxdwHUEy
         bus+nbgKkjtpm+LSzsI4vbj07ZpiRYfFbMQPwRMbTxZIh8ai4YZaePRw8+XKyjWSVoLN
         3yJg==
X-Forwarded-Encrypted: i=1; AL+hErHo1+w6QRSca4isTEz+UMK7WRtkfzUbkFayUpZrv8ezARuQB+fDNmZXqt2iic+c7JOeH/NhKM+Ze6a0bg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SMBTVCVYrsscmENQ1yY0taODDcwIsrwjt9NfTFrg5HBckZNp+
	x6rzda04dEAW8a1JuAN7K/qwpJBpir4drUWt6My+U+PvW2umsqSQyoy0sISOdZg/yXmguWwd3Vj
	MA3EpvhUHpI/o0OWHnUcZJhmx1HZq27pCaiN6NCHnnc9i0uQR8AS/lGAVO1MoFSgHEw==
X-Gm-Gg: AZFdTZdhYBdx6LZG0wRMTL00DfE7psgYPcpPoCnHSs0K/CB+BPEl4bmdIuoUFNk75L6
	0nr0XCvfpKVvkzo8NFIALRcmZdp5Lb6uLNbZf4s127/Qp2ApQcEiptTxeZ5o4OCd8MWLbd87qNE
	FK+L/YEYPc1Fsj4daJjEfVV9EWFy7oKlyPup3idxtYxGh7cRnbeqmzB1DtJvhZzoxKlS9tq1KrK
	B41QWz/XV7IO4NX3wxKjOmCeHqYWhVejRvYI8qvXYiQQsbiacv3EISLh3ca9ELW+cKC4D0LnIfe
	bZArj3mNOtzaDemZCYSv9Tbwo7cPpDnbx64JcIgqx7OZhaXtTJQgfmUMpG3Og65R2zrbl7oOvmc
	wE0IQxA+Qb0hF/3gyeJ4QtLXqhxtCpIMTU37BIChDHwEaOeHumX0b87dUvTEKLKa5FkGV/Og=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589631cf.1.1797254767675;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589121cf.1.1797254767238;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm177465166b.24.2026.12.14.05.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:26:06 -0800 (PST)
Message-ID: <fb923a67-5df2-461a-8da0-ca56887fff90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:26:04 +0100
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX1lb+pFpzEmaa
 si23oxGKfow8RbmmH3ylSzo1zLNPdrETLgliSNmmCfdmelKQC9NmvJiVahKZVC7duUHwKUmu1e7
 wW3qxj6immJiJ3YaMY6fU3DZMnPdbCVxhDyXM/YGbr0ku+lnHBRCJrS46Tyh8l84cFz5C34fB+1
 GozkCqYi0acsOWcrws7ibBbdLs727LCEuwxDUHD40ZXz8+eCSHNJLAvLQBtAzZeznw2WpMaoxx3
 knZ97RS/9vTkkufAKDAX1M2n/qBKsDeVONavwII/a4+XW5dgd38LhBwjmBo5FsGJ/NF8HprtqNS
 jNuX6IKhaqmwmIW9qSZ9KzqwkUKAvNQuQC0OYv8jamcPJks853oVc3Rf9UkEI/TNoU7Nnq8+HZz
 c30SuHErO4dgiTQtoTB+teQSEsyzc9lNgW9jDfw9I1epTynCswjzgB3m9nxA/nRetmnjx2DFd7L
 PRgzqqUGug+qAdfsi8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0XwxAUfTnKz4
 eGM+vPi8y/e+rmAGXJkeECLAYPZP3khXG9HDlCLl+XnNWRkLWgrQIqoWLqV3rrWdJ22S9P7i3nY
 cCuuFDRJAvh2NICHCQFTVpSB0NiIZEc=
X-Proofpoint-ORIG-GUID: 0iQlvBAh2IcqJRGml5qdv7lleKuGv5o9
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fee70 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KXGLyoiwQHmIBpZKRX0A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 0iQlvBAh2IcqJRGml5qdv7lleKuGv5o9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 12/4/26 2:49 PM, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.

No, the current table is correct. The div2 clock definition is missing
a CLK_SET_RATE_PARENT 

Konrad
