Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199182;
	b=fud3tZKeStQGUtCOqR7CfBkwjziRcmjyi8nzkm0jDt9mtmV8UlFkA69ZcoWF7+R5lKdt
	 WwIeM9wbQsMB7IqgPCaKDOMSWrzU5rqpckbHoucfTba2XcbNJ8yNBpiwb9Jng4Qg3KCiB
	 TmyjgoY0q7iIx8Qth4Vqf5uEevJuPJyryMOpLEG6tjTeVajRlqpoGDqnlDtAVfRAusPax
	 lE7mZdtnsWyPqDdGqHGoPy5SyL8kQND8ifxBEMmfbPEnJ1zi6JS43SpIhS8mK5F+E0usU
	 KTwEDWRJDIXQznWTcbbAvYRYiWqQ6yGyKq2Cduu1kDp5Q5NHsf9zbZLiwCYEgXtoAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
	b=5YFLXvv6oYSEXa0hJ+hJ/Cd5qf4zGZB/5wv1T8TdKenqUQhssxgMPEwYWdw5JH6FQJx2
	 PYBLXgpRG20nT09CAGl50D05ETHj374y6Bo4jPo6TS9pDySquOWgVSTe9gx7bxZWMuieA
	 psLUHSeInAf6vrgMa0h6YlS6JFW29Rj8mwb4KgIpe4qGp05v1hGBdP/OWUDZls4c/64cO
	 02eLUuPdYN3CCabeWhIt2nlxJCSKbH8FYNlZoN9rPZsWjP7GyMX4X5La89j9/aPsJSe07
	 IzotviZ1H9ML0iutSzfbcLVQEe0gJLwozxDQj2gyaAr59nTl1O5DRlguL8lQkJvUgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76649606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76649606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRLp4111171
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 08:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=; b=b019weUvoirnqbyZ
	KArXCeykTWOLrv4XUnMG4YGY324NNqqpvCCoL8Xt4HZRI8u2eEazf3tDO0ikQnPB
	FENE2phpKVRGh7CClle/T0nqjIrEhuzoiNhcpHQWt2S5z9Rxa6zRm4ydV5Ccg6O6
	pDjouf523fRCkWyWcPtL9PR+5YzDNE1C4tOu3ZJtzMtGpRSu27TCzL4vO4vdlVEU
	6gQbDmnR4BTAbQBoNtdzJ7kADVEli6iXqa3Kbcc8kenALGMlACS7oQBKZ9bSCd1E
	OGshrmZMpEtfNiMKW43fLQYu32YoFAif945dyAqgoPuCiB1OhEnY0oGHicX19u6W
	bEsG0A==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vk846-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 08:13:01 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso6992355a12.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199181; x=1796803981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=jc1M917ERB4O36Wr0s7BXuSKrxoMZBDB56NwsbmR3x/s+w1M2/+wFVcvq+j6G9Bctd
         uecPntTjt4Z7bbyYQBWnDfP+1NWBozj1G2J0r6sBAE3JDNTdBarq3JJWC3hRKbcUe+34
         dlSGe+XBkhYALqQcIod/KCaEV2QhwWTNSMqh6Q86Gd9NROntga57KznL1tCVICIjCwbg
         nj1wpKELLaazoaoo+cLo7sb0bFbfmriJwMJsqk/i2dOBdgnz3KIYKDofM7lvjC8wiD2u
         VnievZxgwIR3q55iqWm5wz9cscjerrWyY4vzIh9yHe8aRnX+FutIPVQsvuqVYtZMZ2nZ
         UTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199181; x=1796803981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=RlGLOX9chaQfwwOB4sM6OVdwMTV0W5TDaIcKURgJ1gyDTz/t1bbNaE4mNxmySODvOe
         KW81B2pn6ovkcXl6aS3uusGQku8a7qxcPpiJBKtEoXi52sH5z8fFEQg9PxTp5Zx2sU/z
         4vCb16LissvxDvizxhCDYhgGSi6r23/1bHjW74F8NMvtpq3Z7ZbslHOhb9PveQsYcCq8
         86OkVOtMeMeOzBWvL67kb360SN/4UJRTZRmhgxfXBLaukCiKk/cwvXxH6U1Vd94KGhO6
         QycJj+AbX8ci3GemLrpjTk2ysq0VEsgsyTQMzqpigaaUbUcCJJHvX2zswc/QxxX6oHjJ
         h3wA==
X-Forwarded-Encrypted: i=1; AL+hErFqu10AtQeECnXGeoepof4h8lx4t9nsi+PK3r/8ChbqWXkfdU0vsdOZ2tyxJZq/v89REuILTlgnUNYD9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9BBCfcGfhLe3qZc6Ca5pF12ZTWvpRmOiV1fp64GmzAZcb1IyAA
	SeJyjwDTFgVFYk+3/0/NhnEZncZVmsk06wjmPJqAoV/wU9rWakhNpMvByZ1wTxLNBxb6fwlr/To
	XsrCe9vt3NcQA5TNxJJOlXulaRkSRAgIaFMqv5Q3T9dAzYlkmCsAtoLPEm0KXMhAm/g==
X-Gm-Gg: AZFdTZf4vexuG1lr1q5hkGpZ/t0lR6qtviKYWzAwYHH7cXRlsd+/JKoaIaKwziU/Cgk
	qsaDvw4i2JrO1B8ks65kSvUUDdNbzk2GMlfXUs70a93HPcHAXLf130lvbXVNHfkC7ZQ1XKCQsiG
	z68LsLkOHetS5CERCpucgNsMyy/nTiNRDrLdPsNWGVfmataTh5rcdPUQ859LUk3P7CloMV+cpqp
	m9yvUmJbiqbLRT2lLrC4But4HLYGZUE4GnVxsEspvjFcErjy2PKryUceOuwiYXjq9TJyonOxPxc
	HWh56/CD+DD4AtgIaP8oS8pkFsK+aqzhqSgahRWcvwadu+6rK82aR/VRUA5a0M7vGZv6Wy+F+ag
	nPEbLKHg5S38AlnEvrBFCqezj606ICCEfpeIVsI/K+k9/0J4B794ZtqwVhOJmvpEEkoFmS1DSCm
	rC
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151389637.25.1796199181010;
        Wed, 02 Dec 2026 00:13:01 -0800 (PST)
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151368637.25.1796199180584;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm21135607b3a.14.2026.12.02.00.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Message-ID: <e9b28e74-660f-418a-a71c-0841cc096646@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:42:54 +0530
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
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
 <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX+nnTqH7ZGj86
 rYayL9LMA+a4OF3CGgCoxZ5tQcxewLUuor2gmSiyVB2Fq477MvpYMzaXMp2MSD20/drIPdPvQUO
 ucsDREZ4U9cX5pJaTt43xPjM85GzndeuYBsG9URPRLS9xitmImNwklpMJG9I255xpvdvckElBNi
 Xbr+9NhfPYGo5l+ZRB8252CQ93GTCHHNRSwQRH3ndePrQ1bnFKtksXoaE/j9Ecv8rorZQiKl7jn
 qEuLNRV4H//JEXoqEEGwskdT2AKstaW3ktZojCmBecme+FHlsqj0aBSSHOfZNUVoFsyr2eElCeG
 AoV8V6ZreiV7yPQ9ActVFTE15gRahNumHGtgXv6n0+lF7BTAkiZq4uHFUvX1DC8QBwcf+QPJPPA
 pSKsGUpkKe9REVLo7wWeRJv19ewywvpxAO9eWUXnWBJr0U3K6RdN43C9qjftQ+uNT1G06BMEzGc
 o5E30SAEqyhjjSnAU/A==
X-Proofpoint-ORIG-GUID: 9kjiMxh62d1kA70sEFUDigud0OQlnOL2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXyxUhufoRc3id
 vpcuEKrEIxn+uDRkGj82dbqNgrCKU//AjtWeox3jk/Nsvgne1r0h6gOOJB7FzlosaRNbhg9+Dav
 T4it6lfdO3yDqb3+ZqkvhLxBgNK9ToY=
X-Proofpoint-GUID: 9kjiMxh62d1kA70sEFUDigud0OQlnOL2
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fd30d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=uMP0J9TOaaoaFXW3yGkA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 02-12-2026 10:25, Bryan O'Donoghue wrote:
>> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
>> table: a CSIPHY with only a single, unscaled power-domain has no
>> performance state to vote on, so running its "core" clock through
>> the OPP framework buys nothing over a plain clk_set_rate(). Add a
>> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
>> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
>> the OPP/performance-state handling in
>> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
>> clk_round_rate()/clk_set_rate() on the timer clock only.
> 
> There should definitely be a CX and MX rail for this hardware.

I checked: Lemans has both MXC and MMCX rails.
-- 
Regards,
Nihal Kumar Gupta

