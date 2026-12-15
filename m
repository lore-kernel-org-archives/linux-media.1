Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333488;
	b=dr8Cf8GZRuFtJjTzy1d9LSRmujsGWBZ18KRIM6NLfpThjcxJXotP/R8xXB6MqIeiLFpq
	 3MJhAJ81XhI46g0mv/5BzOqDbmtEnItDMsdenzLiHQhuLPHgziXfvGkq4F7YqvtkmWKkg
	 WlpE9UvgCs8i/U1Yb+ZrpukLIRAGmyHvoezUt6pJ18R+EDeHQloGapz6MHIUjnWlsGgCf
	 e02Pj9E/jhHc+gfDpbFtti3HNXXmoRwyj4NxIFshpJaUEQHH08dYzyTfA/LSARvMN+t84
	 oszw+ZFuFN5/oQ1Gt5qpM305yC+IQyaAlBE5C7tmhDZKb9eoZ+ETdy35OnUU0L+YAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
	b=coiAKD23Li2DvmC3k58R0lOycXOb/GBUK3qMkK0W/YOzKpJk5Ss8OdhQ0SsUHimA4QJr
	 Qv1WMeNIgOTkm/jsAq1Uv79dn6HGnnh2cNUCqN+uARR56E0hqafn4qpYwGEDv7Ke/7HQi
	 Rsg+bD4h+uUd1L5LJVnVPfWgkY+lzH1EUsQsDMWaKKxCAUJ25rVri/dU/ZvL9Dg5rsePu
	 KcJpvf+ghd7lLYGFjHkDbgoQL5qc+lsGvFB3rTtDAtzGB6pBQuCr8BPusB62rsPfSbQA3
	 Z+WsDoW+Q0FdSbBIfjSuj0najtG2zlodcxGQFFLq+qblcdEaz/8d6+4BlB267cGg+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04228606A680
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04228606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U74l2434273
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=; b=NvSgnLvY1LQ/QC1s
	QrIOEdbtQAu+aDnRX39pCae8+JocWmU1A8FOgr2L/2wsARfXd2OrKrY8PN81RI/d
	l1TVIxtAKNCy5vKXf6rpwTzRSPf4NmIhkrQbkvne7b8A4z+mEIwbGMUcMZ4cwSkb
	ofYw1qjwBKv9oGK5X9qao5N/z3pIFfGXSpiB8Sj8jSDAo3QbSEN19gj19pzncBku
	Pxl7tN5/gfvdKz8btU/UilqiB2ZjnO5qWqfGbw1x8349LmuMHrKXYry8u7NrYM/O
	fSu28P6ANZiWYR7eQ2+4DHje3FPRHM+uOL9OkNDB4xu104HlB4CR7Bj00Tsi7jJh
	te4qkg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e11mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso749201cf.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333485; x=1797938285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=eavUuIbqM8rxtxXBoduOiOxPqVqTsXaY3X51UbeSY7jpLqy5WYAe2TYy8cxLKhLXKH
         Zpt0tx1w+DnVhc6MpqhojCPQdcIcA8nveIq0Gao5R1SX2gH+xSbCECC5cvrIsrYPs5Iz
         XP4IckDIBIRNgw7t1ykYUXOsnqo3yIVbPzEmNR0d6wt/eKr+/yC/jsJSjR32ZKftlBJ6
         A++szpoqI3Xs2JO5KmiyaYqDEBsdUc1McvZQLHDRLjStPIpMCdXgivFs7226tkMcm4cR
         T1l7gSpq6aktfLNniyti/hDSHOXDTSE2FAJiX8yhGNSCIZ3QYUmNwqtXo0S3qli02H3C
         eiOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333485; x=1797938285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=fHaGTpvdfWrJGQjfSZBeyDrPkE4l+bRHKSNuGSwqaULEuC8cGhUpP5XqaDZHdgcXd+
         ehrpnN/IPDdCp7J8i4J6hGo3a56jcxKiiqSX5ZghRifT2w3tNViSAaM7oGZoiCKItuYt
         KEBYRjGxa164F3SzBhmL6DwGCX118y6yE8IA3RKXZBpUEG2GyC0WJk3TygMn3cLXUhE1
         SzsQDpIbdyNmCjilp7OvAkvjwKYNQsTLArK/zy+xhdljskPPccPBDzRfzLVpmfCh5g5U
         qnrDX+uyVTAkgwXDuRorMcvAduIFHlwUAwi4ToF3QWSyZ7dBj5KlIE9YI8K8OF0hI7Pk
         kiNg==
X-Gm-Message-State: AB4q+uHqD46IWavbELxFKe+QafC61dZ2U0k8CW2x7WjpQp3LjKgVdxOq
	3pJu7uAozUNCkjUiOu3taZo0DWnX80PA51MYLlhCpvk/N0eJaTJeXLMMQSxuQglRGnuxFxIPiXj
	8Ty4ntjYA7D9RwicbvpkXaELc+N4YupXwsDccJB78w93bdPmK/9/qFE54pYP90hda7dbPgka9Ow
	==
X-Gm-Gg: AZFdTZdM6pE7QipITivLy4pAksB89e60he+yssyfgLaPGjIVYoVHt/PIQQg0tW+XG9K
	igItEuX+83f0o7R3zx88Rr7NU7TK3WfLoVNaUoPICcRs2pHfei1SFb701mlAQAVx1s6MZV7B8ia
	nF5nXA+K/73O65bGMTe14WWEeTVzFAOx1SOhOVISivrjeuj7NscNa3R2iFEm+0Bd/5ZJsgBMSjW
	kr+Q3ge6DMoEU6L/zKbKtOb5tzVQgRbKgX1cEpXH/1QYaeG9/jklw0tq5VWZoDtCOWBAExHN5po
	7egQOD+WSKr8ezVRxrjWakkiQta1SkajrM1OZ0ag6+nojpZbwAlUIlrYzV2dggLBNWzjkZpok7B
	sm4PNs9uhrLuMO1MIzCbZjWBKULyOCZtutDrOcPgT/8cl7CCiWd22xPIM8RCb61dwtvMbFeg=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229418121cf.4.1797333485178;
        Tue, 15 Dec 2026 03:18:05 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229417571cf.4.1797333484434;
        Tue, 15 Dec 2026 03:18:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3616sm46005666b.70.2026.12.15.03.18.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:18:03 -0800 (PST)
Message-ID: <8cf2e384-966e-4f41-adba-e6b139f2e844@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:18:01 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-oneplus: Enable front and
 back camera
To: david@ixit.cz, Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
References: <20261123-op6-upstream-cameras-v1-0-234fb3b7bb18@ixit.cz>
 <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX/uz2yZZtpbfa
 jnJOELDuYbaZjTSM4Oq+Wu1G+PzwKNEr9A04jb3yosaHz37449uuD3yRq5pazrmVXnKbwXiuw9N
 07qMRnogdClMGepwZEkigVejKQp5l30=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2121ee cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=nU1nsLnw8eifB2lBIkoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: GlCsTTSNOnvAaVzbddLhDFrwAaXJQnjh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX+No+L9Vihjcl
 guGEIpZCN/3D+57vQ3WkwBQbQkh4j4FWyBsNPiJkt4X1uvYlhhE2vj61cGDcqS8SQ+9OWn9LXm1
 Xwyh8ZyzSn4+qFqMn1YsrjmhZetCArIJDUhcaIK4GHX3LqVX8uIwUfr6DsUWKF4uJwxRNxX2RM0
 vbc4GafqJdC/UQtIr4XJAveqiejRp+C7ImqH4jCNibpkYI35YjZEJGBoiaZD9tzjrhIqkpnkmEA
 qoIUbUc+lo4gv2kTp1R0qFiXWo7OHXoHJ0wyLZJALxSuJAG5XTrh/ZQuVOFqCL3BEorfqdYZ8OF
 EXUkYRGuRztYCflLST9U5fwuQvHvIfWaKB0+JUdoO6gaChT8Dc5CJNQUX4xljQTLU5z8W3bIYi+
 qCqG6SNt2Qpx/a8Y5IkiBiBT+AItyA==
X-Proofpoint-GUID: GlCsTTSNOnvAaVzbddLhDFrwAaXJQnjh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150044

On 11/23/26 2:21 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> OnePlus 6 and 6T now support one back and front camera using generic MIPI
> CCS driver.
> 
>  - Sony IMX376k (rear)
>  - Sony IMX371 (front)
> 
> Based on work of Robert Oscilowski.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]

> +		cam_vio_1p8:

Please don't add additional unnecessary labels

[...]


> +	ports {
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		port@1 {
> +			reg = <1>;
> +			csiphy1_ep: endpoint {

Add a \n before each subnode, please


> +	sub_cam_default: sub-cam-default-state {
> +		rst-pins {
> +			pins = "gpio23";
> +			function = "gpio";
> +			bias-disable;
> +			drive-strength = <2>;

All other TLMM subnodes put drive-strength before bias, please
follow that

Konrad
