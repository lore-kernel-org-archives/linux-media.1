Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083269;
	b=A4Gsxco9RsU7ABf2aAG5YYA0mY6cjMqmqU2y24+FqAzZ50UuXVb38ya4H5QnBRmfgdUk
	 JWSa6giRvnUbsPi6DEssSh9exs/EUBnXlNjxL8cRfj7yUPKruF7J9R+fxvjWSmal0gqlT
	 K54jrxheVU166bJFIR1b+5RDo5DgevQ1DF8DTPuZQiR1yf6msvMPrH1onvFXHvbsUxO1B
	 Q5XmYAy6y3LtQOylDieupAGMf4Fv04Em9kO/aobxd2WI5J/e/jVgC66LrxQv/c4MdKkGf
	 /MyRxYg4dnwrg8G7uq16q5LIdRl5lbBeoiBOHzspe4Nj+f6P3r1v0aaGisP/jVzXvwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
	b=EqSRvZtC2vETpoyVjdo9gVaBXjAv/bYgWuRFVlE+tbV3V8xQqYec0fv6tnS4ro99Mlwh
	 HCOikPW7C18DZN7Bigf4Nu33jxye+MgHKbEvxmhpIMiBoauaNiMLTVSQ7qMFUjoH51bc3
	 IdWIQKjFAGFVO8WhLs95GO3RFiB+YjFC5zOoAwBw/mNJb3spykBds9Mgs67n+BDw1bmIn
	 YfPa2fOKpgflOsnVv2/TbtNSyRwfavHf/bmSRpv/m+Dz6/rdyE0NIQ/eg9wkM23ZN2OB5
	 PwuxnKJ7jNYULVVyxRhWSBwtb9hGblBXKQzd4VSedHBSqKpEVeEO6VZ4m6fNvCIvxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD64F606A32D
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD64F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQOqi2820474
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 00:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=; b=nMT7e8FkkkECESfQ
	pWFulfeoWPz5yPfNWXxp/mXAvQaoReUJdFwCqy703cksFrhvfinQezhrYHYfvPYI
	RS+IiQM/1KmkQBP9sRXGQ080h4qRoZJ7c+baZX51170IlFQbGuY3gKMw9CDzaQGq
	ZEYVeW5ZtFiTNsWs3OH0ztR9wQQXjgXV00cSRP161cPv7cASAXDW3GC5CuUClcDz
	bsh6EbMv26wVoqRZ8yMSJ678JuwtQdCNMdfQRSIvlpEk0CeX+xgCGIFHBZlAIr9O
	c4lZKLYlD3nApANpC3i06Ug1N8pRfN/1FWMKMwqlOQOeAYCLtERzhPSue92iHN7m
	qu1n9w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972du6gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 00:01:08 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869db50548so865270eec.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083268; x=1796688068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=EIwu4NBc6AHU+9WVG5h49VH6WuUOKnmNUJTsC1rvKw7x1755prIsYfZTmtFb/ZuIEh
         RMqd1GGfsr4OqELleZtRTOe05Ofw+bCBb6cRCC8XYCtKjNVut4/hkEEiXOg+hOLsjGHI
         AVI3NGS1HNMtVtTPCmqQg0Zd8Es8bpmLIWiSEFSEsHReFuaWXXlUMFhPUuWZjDxQYO3w
         6mk635hC8458AFJGW+WKSSkSxfIljqyhZ6hq/eiumj7yZLvIiCwv7572IP2zWyIhfIvJ
         3XfvrqFN9MTgU/pG0SsaHAqhdOmDAOR8Fxazhhhgp9CbMqYjeaACEokgfpmJAjk6VO75
         tu5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083268; x=1796688068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=wO7+ljAhn1TfgrGmJyAFpAOaqPBdDfUtBK2D5FmogBY5kIHjz2rgaI84/Z2rlvL19J
         rV5zd0hBBgU/LQv+2Z3c+gPqQ1jrOnZy9VntJj9qpeTIc/mJIO82euJ+Nyr7Wf7EH4q4
         K07LWNxSlfGtJ4c96lPZhdvRnVSc+a6VqJQKCC0vXYPEmhTWeS/hqv3gKMx9WmH2oWqI
         oxO5QaapMQVT+2H5BEOhU2RKSBLEAWcuLeBkosZS4W1fbWgMtesXOdNWIZqMVFCBPzh6
         uKJ7MGU7SCVPgVKB3rg7ZZ9+N3DthYFuwKxgvJJbk6OotYRg1r9T7GC18XACufxL/eq0
         1cAQ==
X-Gm-Message-State: APuU4Z+2AubcrDJGmbkai0DKJXssUbYBf55Mo/WS7FGfLCWiUj47v01O
	YSs8bm9YKYoBs2drRnGDmdd4+aPTrIoCvX6aaAM2KqxNAi33w4ALUGhBd/FvuV8LadzxzSPYukG
	s7IMBiXIUERmNczrTNydd7n/rfPEQf95ClpeVXSWBXNB5IwZA0Xe5osGEVe+mbhukOA==
X-Gm-Gg: AZFdTZdRp6ItoWlAAQ7nvmCQUzV3xqG7qsx+x+YDRTIrrwkQU6U60ruVTm7Q4PqJ/O1
	UXyZjwGEXKEW8TrrW4EOs7+TvJYVpxOWHh7YK+yilR6ZWU6RR1c7hYE3RyuClTovpPQkIQeJNTs
	UYUh/K1iRCJb+OP0+3BFQnp5dcDAzrKC2GzJGLFtbDTwJNr9eCbGB8f6EHI2rZjGd7UZl/iC3jK
	TA/cbWbkidsV02dUqidomXif+GOy6FKCVvyH66pjzaOMsCEmkrLzuO6oGEEvosTdOtkm10Zvs4P
	7CVl4nPM8HRjIssF4ujgco55W3KxmdzIrjy/Lbl1M9EgtISO9qUbzU8K3nJ9LSKaC/lQ+MJ5L/+
	7EgZz5c3SyfArBwKsc0OsThgtwff6sm5XKxZPtOBSMiviLfbr9kGK7zQ9HZBpaGmoMrjn7+1dyI
	mz/dOjHlqeeYBjUjQxnPTaxME3zqtX4vNZnqo=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42171053eec.0.1796083267446;
        Mon, 30 Nov 2026 16:01:07 -0800 (PST)
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42170971eec.0.1796083266645;
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm176422149eec.3.2026.11.30.16.01.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Message-ID: <6c4ca9bd-a247-4598-a46c-fcbf26aef81d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:01:04 -0800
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: mahua: add iris video codec node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com>
 <20261123-mahua_iris_enable-v2-3-b1a16b16afca@oss.qualcomm.com>
 <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bGgpj3WtT07yHqSku9FtWbQR1Wb4bbjR
X-Proofpoint-GUID: bGgpj3WtT07yHqSku9FtWbQR1Wb4bbjR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfXwjgEWh+zcGlq
 4uRD0ayoKHx7DFOBZxCDC9BS/rrxxUT2vKRRBFhwdoRQc3RbC3vBgOdDmn44P2uCUNLfDxMTN61
 0Jr1SYruVj97xsBNpUXweBqp9hK32vvwSmHGdxsPuE3jR4TNiRToNXkZXEGAwhqhvnKTI7bdczY
 Kiue2vePnltxjyk4vuFuBxSgI9WfSqzFcXpjFCjoIgsUQMJJQfm/5jHcxGUiawQ3qfEsg/zA21g
 WLwTq4tNEijzE/mvX/7flqQv5MQjg/tVuTnQ6whFIP+fnzlWIlY9b29KCKoeiI/tz5hj7Exm/ZI
 OOl5+NKz9O04V6WhEPctfwQa4FwxI4DZJOmHhFLxf5Ch/WjxlqXdYkBKERedqpHynZojVRb1YVZ
 l2/KHRemf0PEnSV+TVOj+y7gnthMiG5GZ/eIUsQEOXBwTECdL0/+AgCJkSbxpyKIY8h6Ot3dLSv
 trZTDpPDu2kVAVq29vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX1vFrjs0kzKXc
 T0rNAyWiLM7uMUKNeO/TDFGL5eaKHPHrdhdRPtvKADXJUeypktmiIw9iO0sG6E3Upah17i9BTKx
 v+QoMNbpnNNM/CNppCfX5P1E9MFlofs=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0e0e44 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=M9DFRg2REVVN5eiE2aUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300096


On 11/27/2026 2:56 AM, Konrad Dybcio wrote:
> On 11/24/26 7:44 AM, Deepa Guthyappa Madivalara wrote:
>> Add the iris video codec device node for the mahua SoC, overrriding the
>> fields clocks, power-domains, resets and opp-table reflecting single core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
> The glymur series is not yet merged and can't be because of
> dependencies, so this patch can't be applied either
>
>>   arch/arm64/boot/dts/qcom/mahua.dtsi | 67 +++++++++++++++++++++++++++++++++++++
>>   1 file changed, 67 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..4f018193be50a9f62bd9b0b403a5a6b0a9f6b6a5 100644
>> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> @@ -150,6 +150,73 @@ &hsc_noc {
>>   	compatible = "qcom,mahua-hscnoc";
>>   };
>>   
>> +&iris {
>> +	compatible = "qcom,mahua-iris";
>> +	status = "okay";
> This is stray
Removed in v3.
>
>
>> +
>> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_CLK>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
>> +	clock-names = "core_iface", "core", "vcodec0_core",
>> +		      "vcodec0_iface", "core_freerun",
>> +		      "vcodec0_core_freerun";
> Please match the style in the glymur submission
>
> Konrad
Updated in v3.
>> +
>> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
>> +			<&videocc VIDEO_CC_MVS0_GDSC>,
>> +			<&rpmhpd RPMHPD_MXC>,
>> +			<&rpmhpd RPMHPD_MMCX>;
>> +	power-domain-names = "venus", "vcodec0", "mxc", "mmcx";
>> +
>> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
>> +	reset-names = "core_bus", "vcodec0_bus", "core", "vcodec0_core";
>> +
>> +	iris_opp_table: opp-table {
> You need to delete-node on the Glymur table, otherwise this shadows over
> that one
>
> Konrad
Understood, updated in v3.
