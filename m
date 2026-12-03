Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282555;
	b=RBeBB0kuJFyS7Guqlzpox3GZaPZQbiSevIXAbgT2HQ9tHjLVdxNLss1OWy/RELWk6yN3
	 RlNmC9zlLk+bzsW7aVblVBBR1qLmNCedVPtoALSzhWKXQr7+KiE4TQgmFgPG06v1GHF24
	 uikG6N55K11/e0l+I9OeyFb5FSCv6nXXftmeZDrAA3Ab7NuWNhvbBICbOqbXPfv9WKeka
	 4NpAQqjjodb6HoBk+vjkY2HPsdwKHtqMSMmunFQ2/K72BphFSsnxpiJ4KcsLwCJUWUqUB
	 KoKwOFih/0TspXuHqZHJi4KErqyKc+v+kcJ5ywOysncLkGvFII6HrTbCfFfk5TSWYBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
	b=eJYMuyhnkcdcDNsPSbki/U5nodwovhpdHUKNnSCDsYEEPaEiax+u9ZOGUC8uGbLYeQv1
	 RFXhf5EZYoBRmuJDtgMdkesAyHG50tbna11BO7zwcnOR0Z9q8YIzgIou/P/HYp8jRojLq
	 Mjz2qpcAYtQexEcZik+VmZ8UO5ndb4JKSd9lltdZV1f+ovlyEHTmkFT8eEArqGkxowQnw
	 hs1B+oLsjOdbFtzCvLBznuezIYkYV0WyPAuExy8olFVYFn7+11JAZ8hfTJCKarxZT2bWe
	 ++EwdIMFg1+k3JzosiPIkzpiXxJ77Xcj5W/PnGdquFuAONCXpX6RIZ4GZVifQ9eevaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRglw9Pa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZsevP9Bg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50435606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 07:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50435606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRglw9Pa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZsevP9Bg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jroC3478813
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 07:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=; b=TRglw9PaQq19hFz1
	2SkIX9Xr5UzYNKLCb3NPfP64vTqZxB4hBXDXp4JezCNKQqthzX9ztslyWBuh6yek
	irXVAJy+ffxZvaNVEYC0ejVQ25VGwGJDW9gVhsY/yc9M/X9Figf4g+Cqn4u7QVqq
	xemVAvLGKHD1n2k51rPoo9zZorjhOfKRvnEXAfSxKLaprGqwOWobF9QVeUbxD1JA
	1ov00uCkLQmfQgxnaMJmHnlE2yUyfXd7ifImBgg2Mf/k4lIqQUykabrYKE7eHFBd
	Zo8j6Z+ewHxSXdTnvS7ncroe9VnFObxjuksCNTG32z+WWWdUOTZoLYHYTD/WSbXX
	oUnG1A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395g61h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 07:22:34 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb96533adfso8811756a12.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 23:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282554; x=1796887354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
        b=ZsevP9BgbhjJOol1dWduPQw9jOtL8kUrPvU1mFqKthgtMWIS0CgO/S+rKQRlDZljkt
         1E/6ZFxucojzTajRzUnrJbw8m+AYQ5Ntqdz4FECAIllAcA8TQUlFsLI0W2w29E16OaHT
         b+rhIhoPysMDHF26qYVb1GzkxORXL9mtc/WTGuP5as3oMvT0bfWcEMbntBtTyKQJP4XW
         0CnK9IDzlIZ0jTjfkasQbNwlQerp4GIty+nFQ2+eO5yFlOGJKhLoJBiw7LM3jGRNpLk8
         m9Gr5kMw325+IbcRKUqy4R3ZQ/si7mSOEiv9f6jvV58wcGsY57rgKNejiVy5F4U//67W
         rUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282554; x=1796887354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
        b=kmEx5eaD85J+cZPE9LkUwgtyZ+ZRHgYu4J/Hnxs1yhikIgEz/O90k3Ai9u9lzdQsh7
         qSj8ieoVexPUGfX3E+lfTdbgU4+zQfwIqjqJejSrn+S4Rwfd3/Voumqz6g8t7eMX/EBx
         Zo53N5nlNFABxcqkQG7fssEqI0k8+j94T4RNafpjBGlJ4PykRPfhgtysQwVBG007TUh7
         ljirCImlcCGnNpcNOTzC+ugNtbxwDE38ZmxI1lx7AFMrZJViFzsc5eQLohMYwOL+P3/K
         ukBne8bMsqRJ+6Ylu9z/ez1cZGLGGsoDer+UuuTNGeEmxlQpmZu6thv3e6EIAQGZpc6c
         99uA==
X-Forwarded-Encrypted: i=1; AL+hErF8p88ZNXFLnpFqgI5BvrIKQSD0g1t2UnQiSIfMcYKrYIJituGm5RXx8H8NaejmhyOwEcGzjhUMvgF85A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fxJCO1DreGfcZ1vROThZeDqqIC+69DmO1AKTrWMwCkaGxQalD
	+pxGp+wspoLpGcsjNqt510Tz8WjgJeuFcED86Y3IWvxrrsIAzlqljQvrdVIkwE1138BEFKLjd1h
	75PgCJ7Vsdjg8hnYGqKYqemLSL0PGTCEON1v797Mu/A2mAZVVnPyT5wC/JpE4dJTGYQ==
X-Gm-Gg: AZFdTZcYHGV6oROETTACH+9HIoJHOwihD9qDDHUjKCKMFiMDnsSpx4AyKcg1vUHgvte
	2+xoCesBQUjTr5DocAgjJfK+ddpQP2GLJsvSq4GO3c9qiykO+qdtOMwBJl2F43yaZ6c2yT8A8ff
	JlgK3PWK41BeIhu70gg9MvGJWrY1i9uFmI3TKbF3IfDGpA2o9lHip2meE505i0ByIfySVEWC9yW
	r4i08JDkk/YfHr/pUmiZVdu3qDL0US5frSuFbblegv+RI/ujTSk3RxkJaz7FYUq9l85ZUknRj1l
	CWab2NWqqjS6mPQD6/objS1yyCsaf8Q5M5KUnJIMBIsdYxnS1+1wXddDvXGsbLib4LQ8eww1MBt
	1Uws6tiFwq1Nz3dz9y8y1ybchkbNdwiJPXcoNfH0p++SQEj5wjdpX+6ITOzkyAe9DSN5CFgzuOc
	/nHXM=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr38592709a91.12.1796282553651;
        Wed, 02 Dec 2026 23:22:33 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr38592698a91.12.1796282553147;
        Wed, 02 Dec 2026 23:22:33 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm2898438a91.6.2026.12.02.23.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:22:32 -0800 (PST)
Message-ID: <cc7ce37e-4d2b-4f85-87ac-40d989cedb32@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:52:28 +0530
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
Subject: Re: [PATCH 1/3] media: qcom: iris: improve probe error reporting
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>, linux-media@vger.kernel.org
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
        abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
        p.zabel@pengutronix.de, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106153126.120858-1-dipayaan.roy@oss.qualcomm.com>
 <20261106153126.120858-2-dipayaan.roy@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261106153126.120858-2-dipayaan.roy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b1118ba cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8uMNyUy4aQJ3eW2DilUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX4C/Pmx8wYHpM
 xG6ujQnAtbdK0y18z2/PoWFysugO5LtzVoXLNfmuwr+rjONhkmDBh7GP6KtXkdpsIFl7R+PqsJB
 LA7E6doUs5xhKY+sdalbPiIrjyFlgPxAnNnRstrDufSGQ85ZZ9lDjhggaYn/GR4AsIbqfUsvKVN
 4TGhOyo6S+43gpu3jCVBGWYD3M0NAeCeeQif12rhYZgMGFgqgVSIcrZvSYoiRN1kb8GwIXvlzPB
 qkrZw+cx4ILwaBYDEn7UuyUkncwPfzeSFbYaoafuVtuxuiAVYZctthYPFxMIz6djda2uMnaYKYF
 ce5l0sY2zCmlODcKyQu/tthykDSF58Rp69XxxJ2d6fAYPd6NaN9aKoJ8gTyOMLjPZbnDzQ0JMfu
 bPTRFbP50BmYGU5KK2i5E3U0tsc0NpxihQXsk1QO7GgTi97GtmcsiT2F9pVEFfwCV5lmhauHzBn
 pa/Nu50iLG8BLEAk1uQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX/WIPghB2TPcj
 apf3RrPcLxlo8GB39kVvuAOMw8ktIuiukNzJJQh9xYSaFaG6G/d6xG4mpTX8Ocq6DW3ITujVEWs
 M7ZjUGjGpAycZ/1xNbCCvc/Rr/O+Jz0=
X-Proofpoint-ORIG-GUID: bP9Nwaf60TMYWhUzQZL4sJ49CYvTrp5P
X-Proofpoint-GUID: bP9Nwaf60TMYWhUzQZL4sJ49CYvTrp5P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030029

On 11/6/2026 9:01 PM, Dipayaan Roy wrote:
> The Iris probe path returned errors from resource initialization and
> device registration without identifying the operation that failed. This
> made failures difficult to diagnose, especially when several resources
> were acquired during probe.
> 
> Use dev_err_probe() at probe and resource initialization failure paths to
> report useful context while preserving deferred-probe handling. Also
> validate the platform match data before it is dereferenced.
> 
> Successful probe behavior and existing cleanup paths remain unchanged.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_probe.c | 98 ++++++++++++++++++++-------
>  1 file changed, 74 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
> index 41dec90f3e2b..dd48fa750013 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -19,6 +19,7 @@
>  static int iris_init_icc(struct iris_core *core)
>  {
>  	const struct icc_info *icc_tbl;
> +	int ret;
>  	u32 i = 0;
>  
>  	icc_tbl = core->iris_platform_data->icc_tbl;
> @@ -36,7 +37,12 @@ static int iris_init_icc(struct iris_core *core)
>  		core->icc_tbl[i].peak_bw = 0;
>  	}
>  
> -	return devm_of_icc_bulk_get(core->dev, core->icc_count, core->icc_tbl);
> +	ret = devm_of_icc_bulk_get(core->dev, core->icc_count, core->icc_tbl);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire interconnects\n");
> +
> +	return 0;
>  }
>  
>  static int iris_init_power_domains(struct iris_core *core)
> @@ -62,7 +68,8 @@ static int iris_init_power_domains(struct iris_core *core)
>  
>  	ret = devm_pm_domain_attach_list(core->dev, &iris_pd_data, &core->pmdomain_tbl);
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to attach power domains\n");
>  
>  	ret =  devm_pm_domain_attach_list(core->dev, &iris_opp_pd_data, &core->opp_pmdomain_tbl);
>  	/* backwards compatibility for incomplete ABI SM8250 */
> @@ -73,13 +80,20 @@ static int iris_init_power_domains(struct iris_core *core)
>  						 &core->opp_pmdomain_tbl);
>  	}
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to attach OPP power domains\n");
>  
>  	ret = devm_pm_opp_set_config(core->dev, &iris_opp_clk_data);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to configure OPP clocks\n");
>  
> -	return devm_pm_opp_of_add_table(core->dev);
> +	ret = devm_pm_opp_of_add_table(core->dev);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to add OPP table\n");
> +
> +	return 0;
>  }
>  
>  static int iris_init_clocks(struct iris_core *core)
> @@ -88,7 +102,8 @@ static int iris_init_clocks(struct iris_core *core)
>  
>  	ret = devm_clk_bulk_get_all(core->dev, &core->clock_tbl);
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire clocks\n");
>  
>  	core->clk_count = ret;
>  
> @@ -97,8 +112,10 @@ static int iris_init_clocks(struct iris_core *core)
>  
>  static int iris_init_reset_table(struct iris_core *core,
>  				 struct reset_control_bulk_data **resets,
> -				 const char * const *rst_tbl, u32 rst_tbl_size)
> +				 const char * const *rst_tbl, u32 rst_tbl_size,
> +				 const char *name)
>  {
> +	int ret;
>  	u32 i = 0;
>  
>  	*resets = devm_kzalloc(core->dev,
> @@ -110,25 +127,34 @@ static int iris_init_reset_table(struct iris_core *core,
>  	for (i = 0; i < rst_tbl_size; i++)
>  		(*resets)[i].id = rst_tbl[i];
>  
> -	return devm_reset_control_bulk_get_exclusive(core->dev, rst_tbl_size, *resets);
> +	ret = devm_reset_control_bulk_get_exclusive(core->dev, rst_tbl_size,
> +						    *resets);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire %s resets\n", name);
> +
> +	return 0;
>  }
>  
>  static int iris_init_resets(struct iris_core *core)
>  {
> +	const struct iris_platform_data *data = core->iris_platform_data;
>  	int ret;
>  
>  	ret = iris_init_reset_table(core, &core->resets,
> -				    core->iris_platform_data->clk_rst_tbl,
> -				    core->iris_platform_data->clk_rst_tbl_size);
> +				    data->clk_rst_tbl,
> +				    data->clk_rst_tbl_size,
> +				    "clock");
>  	if (ret)
>  		return ret;
>  
> -	if (!core->iris_platform_data->controller_rst_tbl_size)
> +	if (!data->controller_rst_tbl_size)
>  		return 0;
>  
>  	return iris_init_reset_table(core, &core->controller_resets,
> -				     core->iris_platform_data->controller_rst_tbl,
> -				     core->iris_platform_data->controller_rst_tbl_size);
> +				     data->controller_rst_tbl,
> +				     data->controller_rst_tbl_size,
> +				     "controller");
>  }
>  
>  static int iris_init_resources(struct iris_core *core)
> @@ -195,6 +221,8 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
>  	return 0;
>  
>  err_free_iova:
> +	dev_err(dev, "failed to reserve IOVA range %#lx-%#lx\n",
> +		end - chunk, end - 1);

probe also prints "failed to reserve IOVA region" when this func
fails, so  same failure is reported twice. One message is enough.
The one here has the useful range information, so caller can just return.

>  	iris_unreserve_iova_region(dev, state);
>  	dev->bus_dma_limit = dma_limit;
>  
> @@ -204,8 +232,17 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
>  static int iris_register_video_device(struct iris_core *core, enum domain_type type)
>  {
>  	struct video_device *vdev;
> +	const char *name;
>  	int ret;
>  
> +	if (type == DECODER)
> +		name = "decoder";
> +	else if (type == ENCODER)
> +		name = "encoder";
> +	else
> +		return dev_err_probe(core->dev, -EINVAL,
> +				     "invalid video device type %d\n", type);
> +
>  	vdev = video_device_alloc();
>  	if (!vdev)
>  		return -ENOMEM;
> @@ -220,18 +257,18 @@ static int iris_register_video_device(struct iris_core *core, enum domain_type t
>  		strscpy(vdev->name, "qcom-iris-decoder", sizeof(vdev->name));
>  		vdev->ioctl_ops = core->iris_v4l2_ioctl_ops_dec;
>  		core->vdev_dec = vdev;
> -	} else if (type == ENCODER) {
> +	} else {
>  		strscpy(vdev->name, "qcom-iris-encoder", sizeof(vdev->name));
>  		vdev->ioctl_ops = core->iris_v4l2_ioctl_ops_enc;
>  		core->vdev_enc = vdev;
> -	} else {
> -		ret = -EINVAL;
> -		goto err_vdev_release;
>  	}
>  
>  	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(core->dev, ret,
> +			      "failed to register %s video device\n", name);
>  		goto err_vdev_release;
> +	}
>  
>  	video_set_drvdata(vdev, core);
>  
> @@ -306,17 +343,22 @@ static int iris_probe(struct platform_device *pdev)
>  		return core->irq;
>  
>  	core->iris_platform_data = of_device_get_match_data(core->dev);
> +	if (!core->iris_platform_data)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "missing platform match data\n");
>  
>  	core->ubwc_cfg = qcom_ubwc_config_get_data();
>  	if (IS_ERR(core->ubwc_cfg))
> -		return PTR_ERR(core->ubwc_cfg);
> +		return dev_err_probe(dev, PTR_ERR(core->ubwc_cfg),
> +				     "failed to get UBWC configuration\n");
>  
>  	ret = devm_request_threaded_irq(core->dev, core->irq, iris_hfi_isr,
>  					iris_hfi_isr_handler,
>  					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
>  					"iris", core);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(dev, ret, "failed to request IRQ %d\n",
> +				     core->irq);
>  
>  	iris_init_ops(core);
>  
> @@ -327,11 +369,14 @@ static int iris_probe(struct platform_device *pdev)
>  	ret = iris_reserve_iova_region(dev, &core->iova_state, IRIS_NP_RESERVE_IOVA_START,
>  				       IRIS_NP_RESERVE_IOVA_SIZE);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(dev, ret,
> +				     "failed to reserve IOVA region\n");
>  
>  	ret = v4l2_device_register(dev, &core->v4l2_dev);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register V4L2 device\n");
>  		goto err_unresv_iova_region;
> +	}
>  
>  	ret = iris_register_video_device(core, DECODER);
>  	if (ret)
> @@ -346,8 +391,11 @@ static int iris_probe(struct platform_device *pdev)
>  	dma_mask = core->iris_platform_data->dma_mask;
>  
>  	ret = dma_set_mask_and_coherent(dev, dma_mask);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to set DMA mask %#llx\n",
> +			      (unsigned long long)dma_mask);
>  		goto err_vdev_unreg_enc;
> +	}
>  
>  	dma_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
>  	dma_set_seg_boundary(&pdev->dev, DMA_BIT_MASK(32));
> @@ -355,8 +403,10 @@ static int iris_probe(struct platform_device *pdev)
>  	pm_runtime_set_autosuspend_delay(core->dev, AUTOSUSPEND_DELAY_VALUE);
>  	pm_runtime_use_autosuspend(core->dev);
>  	ret = devm_pm_runtime_enable(core->dev);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to enable runtime PM\n");
>  		goto err_vdev_unreg_enc;
> +	}
>  
>  	return 0;
>  
> 

