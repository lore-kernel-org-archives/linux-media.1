Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515271;
	b=M0IHBpKXsOkY5xb5wcsYPr/xg8RVlofm9KjgQyvIsWLAGa2fKd6UinEWmVygpWBvU26V
	 Dt+AHophmHWKndWFnyQuzsov0xZcKK7iwhOcfOPtGR/yY5F0BhasMIPmMcetFvs0NLcxD
	 7jBwtA3/5bVbmsrYZEt2Qzi+uWTeVIjXycg2d70oVfqAfzuZ2mD73khHQssx2RlP/brYB
	 ioqQVsX//UbCx4zHc2vSFy50uDYwPOiC59TbL1rI7rh5mexxgir2sGsJojaU0dc8d/S4k
	 QaZ6OCndHQX2z/il6AA6v9HsOFM9cjtxDl4EGjG7SX5ddzf9JgsweRsKMlgNuJxKQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
	b=AVlURWCthNHoZMO1pcIhxfuRqbAnlWEjB8mdhHw2bjBqfcT4LFpLAIqay9hS2irRRP5z
	 ypeQJPIPDYR/BklX19RP/m0AGveeoE0+Le1CotzTcboYyb4Oqjs8lcVtogl1Uydwrsyr+
	 FubTHYqgjwO33pv4UfTPIH50HHTerVAAYM2l0hPKp0zs9DiTJgE6q/1lK6w3fiTPx9zpw
	 uYSoNClTo+ZNhQJVAmMaOGQPq4lxiqIf85/oK3YYLtIliAuR3giHus9RvF6VqdUMhsA4A
	 yRsJoibglSdWOn0Yhms9pglW2N/Tt8ikwHDeUAmIEpVyR48nlw2WjijT9jP2KlacaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85282606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85282606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqhJ4090877
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=38GYWbRUmxnwuAq1s6kUbtm3
	VEjnOknysimWuyH2Q+E=; b=R0vJRbCaPPPT0YQizLzRxJlwLUfdmvJrk8/PSzn3
	j3L8pOgt4zH8NQdQAFEv822GpTEaMeSGHq1l6nMfDlfdyO6j4akk95FIqY3sgeOZ
	E7jgiW7g/HdG5timHXJY6pcL92ntu89QLqa91b6VX0hW+HzA1qLnMqjaDG6bntU/
	0cFgoDfFF8ImOhJOeg1eV9LpvhFuX9leMbfOzmA0vgerV0LMFluaQAmCqIA3MXhG
	tBAo97zUbHGIqknta1/oTyC13GS2tJulQztc+2xOGCmnn+nWMx8icxo/EV7czcEN
	8kDO/c8PvNBdJ7HF/cyXtv9OCSKxV2RGcUMFi+WTFOOG/w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8vrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso172929985a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515269; x=1798120069; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=asc347lvzQk5NBxJmAdlc3E+dQ2+92V6+0J2fo/6rYQU10af9Zn/8cXhGP5agFJGCK
         TdF+lcWUf5m2RE0Ydd9uIhJrpYB4y7OVmhDoJlytsptEFI5nOHedjjUo4Akyj7rRn2TI
         mGKLmf8btmBz1qCo/62uexmI+qYRD+494zN84h2Su0BO7bLdwqxD2lixcwTkRLtySnXS
         vIVJOjNt8fI1VPB4T4bCAhr2Me3u0uftgqWXBxWkf80IHMQd1JEyh+gBBJytfeh5f1m4
         XsJu83G1TQMO22LZPACva34cNt0Q6KgEILkdKmrOa/0lwZ1XZqaEFtd3fOYeDiN1r1gk
         /NPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515269; x=1798120069;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=1QiUusisWbk8uT0h2d0hQFUAnqfJlU7HUnpaRtb8Hx5axidddAg/TVVvgt7Y2ZlsoI
         KaU7+nb0aUXVfy30j8wje3FiW7qRGm6dLRrvBCVVQ4rr1BxPYLxF8gaw0/MJrHH7wP+C
         Yh4Sh7xicVlPyfDukiwGCY10IndpIA79obgehy5SOFx9/a+geBvN8oncRVjJbZlIUhMq
         GzwpLsOpCILufKBfSOWcuuWNr3gEYTkyzMi1a5Wq2bnohF86yBtS5QBcXF3WFX7Hr0ue
         raLr1JiLVMexh7oUfWgeHw3GIQbk58qvj1NHN1DNasrV5A1M1y98kJ85QCRLP+A5tAKg
         /Zvw==
X-Forwarded-Encrypted: i=1; AL+hErFmJ8pIclGsYT3GyJM5WhbCUn92/5VVv22lnuR5c7cTz6l+DKRS1qyQm7cVj2tpA0XMeVuYQ6uaGOdKsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGREQ5cTB8+aSV88Fq8x+buzK/COvmqbfjSAB7ekDyrUOmcv9hk
	yh1NOpHOWMBy1pRf1DIdusLrs+3zhngYiRGoHFoxQzdU6que+TREqtXtfWn9r92k3qVbvJs8r+3
	/Ez68gwa+eidsKIQVw8W41BoPa7yMxVnjQPgj86sxxsk7uNridi6CCLgvuu6mfMGZpA==
X-Gm-Gg: AZFdTZdoCkQWSYj6QL2aqsFl3emOmmb2xImOgv5kkTq4oE6w873AjajR+aHTwv9FbkT
	olR5zFj4KgN69sd4wU+ZiHTADdJopCoecIU2cLFnHGYKtsuGg7eaIVqI1pQgJJDtYqgdaplRL/E
	QCxobIayA3IBAqlnMWW2r/lK/fCNLQCVPOAl65jJ0jWern042ogn7adB0p+iBxWOROXpUobKyAl
	NnTvzC4xW12ESAo0rs3Cr7ar/qJMQMs6ObtwyGYkh64lRqlgQIw61hKFa9/2MtsODLJQSjvME+S
	DobOZVGyDWOPy4sR1JtS9LFGE8qL22CFCdczVCizQ5yVwdMqQPFczAqvnNIkPbprr8nJVY3nRxT
	TW4dDRfDDSIoZdITjJA1RgpjKYwGvuJDiAP5FQYNQbHTF6iCuLs1UNnK7TnpGbKHaK+Smqgb76M
	aZ
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634927985a.0.1797515268496;
        Thu, 17 Dec 2026 05:47:48 -0800 (PST)
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634920285a.0.1797515267844;
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm220304595e9.3.2026.12.17.05.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Date: Thu, 17 Dec 2026 15:47:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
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
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
Message-ID: <fqp4vyb3yl5hzsho7hxjailoa4nywr6eefozcba2n7ec2tes4p@7adhw6te7j5r>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e805 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: YQ-2dgZGHAFdk2odUogY_gPi7rDiU4iN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX8YBJ2y9338Ci
 wt+ePxc0vUtSzmAjP0ty9GKnNsKhdzxp4i+Tl0Eoqmk1Qq79AIdRkwYowjZ3qmWFblgr9l6gmdB
 84XeBhK9nIKizZXX5WelGcwraThUyvs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyq0IACkg8dtj
 a6OM5yZNt+nMh5N+DNUNfd2hpq+GunY0A7tvtZfdq+ysOgQUH13lQ34x6wsYPGv8b3TufcIxyl3
 ocGgshI++WvIjyxKFVIy7k3+otG4lPYiNbD6KafDmKP7fxZ4G3+io8dgAXXo8SI/WzbPp5o4J0j
 rU8QGmlRkFqOto1UAOgSPpHWOvU0HcpqFqb53XMDn1Hk5Jb2Ta/J4tOkDZGF1mu8wnaiwPbV7+H
 UUbEpq1VAamDMBGgkurDjcD5w0sokhVg+fGLI+k26NJl1qAHSKocZlZu9my4nTqF8D5lttR1tbq
 75+/Xi5oZD98IhwA3LCgq6+rU6AV3S2evYxU1uH9kHjiQwSAy/AZ14EJvLS23zZhFtY2I2b7Wtn
 wCJzuFQ9fLT5+5FXJRgcFkEQAFpzNewmKr6j4tXLzQb64mSGPVSowv8BfG0K+nf8xPOvJ2QTWt0
 xbAzEg37aP9PHCKW/nQ==
X-Proofpoint-GUID: YQ-2dgZGHAFdk2odUogY_gPi7rDiU4iN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 26-12-17 15:35:26, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
