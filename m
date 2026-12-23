Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987477;
	b=IvMosSAE1+D0Q0orFcUp6+u6b9h+HDInj+L5LiDUW0K8Uo/JtBWNF4ut9igbpp3HjH9A
	 DgRsFMFco9LKO9JKfzXn/4X/TH8mRJjzn0aEDh4jfcNFOlhggKwcvSu62YHqkiMkkXi0Y
	 jwyZNp/MM/dViCDlnlQcwYO0HEbXkjkLGgE67kLnXqR+Ad9Iq3GCboYv5eTs03RwDPvfr
	 SLxeXxoNG66s6JThvRUETRVv/uG8CiuNWYhIt4BOQxxMjgjCsDNsJn3A64IXQxN5yoEUi
	 e44cLyZ0rLsK0eeHtHtMyRwoLnEDgfu6Rb+Bs3POKTrzayKE8wy5HGCayGWvt4MxXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987477;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=hTby+gQ3TvGrBLsaQZEg45ArSCylhrXHxCX8hSbq7bw=;
	b=HDvQCKX/gd9Xw0PLP1Ykz8GEWS8UPufFFMeoJtytVUiQCVa0H8K6bezdzHPzaOH6W1t6
	 CDjWzZsmh4lyXy6EPLn/XfHbbtb9j4Ut/uFIhVTH/v3UUpYpqleiW0yPo7mBpQSmCmzR7
	 d+VWP5utRd1UbMrtMV4EJXLVIN+38zFTpyYI8gAhB5cPxBxYiLSwidWre5g8iEEB5ARjX
	 NPmEdf+U6A8yImKFmDtRhaH5b3n4NI8YUAqYt2iiF2IuJuflSDXjaH7zlIMgj1L188mGk
	 7iHtPiNQl+oc7OPoZPIYzx/bXso6LfiRBHBalMwOunrW05KJkUrkhVt2cMhmETSjQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JAUD4TCv;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="FrESK3A/";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F55B606A31A;
	Wed, 23 Dec 2026 00:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F55B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JAUD4TCv;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=FrESK3A/
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797987440; bh=hTby+gQ3TvGrBLsaQZEg45A
	rSCylhrXHxCX8hSbq7bw=; b=JAUD4TCvm2BFU38fS9Th5+0MxmB1gARz9ugBsiSm6uyYri1xb0
	Fi9lG1Lvr6YKpvR+S+UYfHwvtuDKTJ1ziTDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797987440; bh=hTby+gQ3TvGrBLsaQZEg45A
	rSCylhrXHxCX8hSbq7bw=; b=FrESK3A/l4SdK0EQ3ZUbc4ZWLBFyZ11EnUDvQEh7X1tL9ET274
	t90mSrAPWmpYtSlzEpRSRgvwO3EA904nTzhf+TYA4Z9QN5HmC49J21W0eIfd+ew3CAsWMVgswds
	RVGvLevdUhwD9g3gPO6+QafPTa7vHM/8cfMiHBnu3x3rKN/+zBWEyF487OPoMZFgi/VtrOgpFJ7
	4Dnfvx5EmgNCONIVuF3gSDQWfgOR8TKcZeg5hjsAd8YlVws1GOsbAYMPLJZx8C27n10pzV3swUG
	mQRhXk6OwDMRVxz27pNnJSjvWnASX6rehQcZmgyStC5m0d6jRPAMSZFMC1ThmSfW25Q==;
Message-Instance: m=1; h=sha256:jTev8pKdpaA3IMl1lkKLX1X/tJ2SvJViHnu+EJ+l
	8NA=:tuwed1vc4iN1QhYqgKWkgUvMAQyI8uPab4pADJsBvgQ=;
DKIM2-Signature: i=1; m=1; t=1797987440; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGJvZEBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5v
	cmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PG1jaGVo
	YWJAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGRpa3NoaXRhLmFnYXJ3YWxAb3Nz
	LnF1YWxjb21tLmNvbT4=,PHZpa2FzaC5nYXJvZGlhQG9zcy5xdWFsY29tbS5jb20+,PGRldm9w
	ZW5tQHByb3Rvbi5tZT4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFy
	bS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,
	PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:
	ed25519-sha256:rBJ5ozluPIZDVPKj9b3f3N7/K2yU+t5/G5HpmNQIdq011vbE5o30QBzxT1pC
	FPAawT6bT5j2pvwx+5NEluISBQ==|v2-mldsa44-20261206:mldsa44:Hi1ioga1NwqlBKg6
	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|v2-rsa-20261206:rsa-sha256:
	HIAl19oIy1etubPTfWy4/+p/JhITu9qf4yoDK7Y3snzUep2Jruewp4EA0aMqgzKkIRh5qKWI
	k0F5UwOKlZU/Rl9l0lsFemQWP9ZddGtQ5fvvHjB11mRRS/GmExbBuPlVuq3cq/Wmi2qECfML
	m0YXPMdmOx701NhfoiAPmTOyvbQkdMZOx7zIuVnJkLIxlhaZ6PHnx7lo75Zsrq3lDDmkQZUN
	Q28NNMBRaEnrFhoG4v0kJNGfhMNftfqN1Ckn06kVI1Y3lTHCTpjeld0m3lx+xz/EKvBmlG5f
	o9XcoUbXIwH0sVPQqEBFtE7QFPZXDxxyt3SqdQ7Kk/EEhoSDjcf1+w==;
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 01:57:20 +0100
From: =?UTF-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?=
 <barnabas.czeman@mainlining.org>
To: devopenm@proton.me
Cc: Bryan O'Donoghue <bod@kernel.org>, Vikash Garodia
 <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal
 <dikshita.agarwal@oss.qualcomm.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson
 <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
 <abelvesa@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] media: venus: add MSM8937 resources
In-Reply-To: <20261222-b4-msm8937-venus-v1-2-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
 <20261222-b4-msm8937-venus-v1-2-269c86b48b28@proton.me>
Message-ID: <1167d281cbc5ddd055e080af31b66c13@mainlining.org>
X-Sender: barnabas.czeman@mainlining.org
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-22 07:46, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937,
> bandwidth tables modeled on mainline qcm2290 (1080p@30 + 720p@30 
> class),
> and msm8937_res using HFI_VERSION_3XX and qcom/venus-3.0/venus.mbn, 
> then
> register qcom,msm8937-venus in venus_dt_match[].
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/media/platform/qcom/venus/core.c | 49 
> ++++++++++++++++++++++++++++++++
>  1 file changed, 49 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c 
> b/drivers/media/platform/qcom/venus/core.c
> index ad10d9746..6d877d148 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -753,6 +753,54 @@ static const struct venus_resources msm8916_res = 
> {
>  	.enc_nodename = "video-encoder",
>  };
> 
How the frequency table was calculated? Downstream is using different 
frequency based on encoding, decoding and HEVC decoding
so the load values should represent the worst case (encoding).
https://git.codelinaro.org/clo/la/kernel/msm-3.18/-/blob/LA.UM.6.6.c32-10800-89xx.0/arch/arm/boot/dts/qcom/msm8937-vidc.dtsi?ref_type=tags#L49-63
That is why i have left loads as 0, 
https://codeberg.org/msm89x7-mainline/linux/commit/1f4babe6ab2b39524a824b5fe96a5e879489b53b
> +static const struct freq_tbl msm8937_freq_table[] = {
> +	{ 352800, 360000000 },	/* 1080p @ 30 + 720p @ 30 */
> +	{ 244800, 320000000 },	/* 1080p @ 30 */
> +	{ 216000, 308571428 },	/* 720p @ 60 */
> +	{ 108000, 240000000 },	/* 720p @ 30 */
> +	{  36000, 166150000 },	/* VGA @ 30 */
> +};
> +
> +static const struct bw_tbl msm8937_bw_table_enc[] = {
> +	{ 352800, 396000, 0, 0, 0 },	/* 1080p @ 30 + 720p @ 30 */
> +	{ 244800, 275000, 0, 0, 0 },	/* 1080p @ 30 */
> +	{ 216000, 242000, 0, 0, 0 },	/* 720p @ 60 */
> +	{ 108000, 121000, 0, 0, 0 },	/* 720p @ 30 */
> +};
> +
I think bw table should be corrected based on this
https://git.codelinaro.org/clo/la/kernel/msm-3.18/-/blob/LA.UM.6.6.c32-10800-89xx.0/arch/arm/boot/dts/qcom/msm8937-vidc.dtsi?ref_type=tags#L104-141
10bit is unsupported on this SoC so the 4th column should be zeros.
You can find the BW tables here 
https://codeberg.org/msm89x7-mainline/linux/commit/1f4babe6ab2b39524a824b5fe96a5e879489b53b
> +static const struct bw_tbl msm8937_bw_table_dec[] = {
> +	{ 352800, 597000, 0, 746000, 0 },	/* 1080p @ 30 + 720p @ 30 */
> +	{ 244800, 413000, 0, 516000, 0 },	/* 1080p @ 30 */
> +	{ 216000, 364000, 0, 454000, 0 },	/* 720p @ 60 */
> +	{ 108000, 182000, 0, 227000, 0 },	/* 720p @ 30 */
> +};
> +
> +static const struct venus_resources msm8937_res = {
> +	.freq_tbl = msm8937_freq_table,
> +	.freq_tbl_size = ARRAY_SIZE(msm8937_freq_table),
> +	.reg_tbl = msm8916_reg_preset,
> +	.reg_tbl_size = ARRAY_SIZE(msm8916_reg_preset),
> +	.bw_tbl_enc = msm8937_bw_table_enc,
> +	.bw_tbl_enc_size = ARRAY_SIZE(msm8937_bw_table_enc),
> +	.bw_tbl_dec = msm8937_bw_table_dec,
> +	.bw_tbl_dec_size = ARRAY_SIZE(msm8937_bw_table_dec),
> +	.clks = { "core", "iface", "bus", },
> +	.clks_num = 3,
> +	.vcodec_clks = { "vcodec0_core" },
> +	.vcodec_clks_num = 1,
> +	.vcodec_pmdomains = (const char *[]) { "venus", "vcodec0" },
> +	.vcodec_pmdomains_num = 2,
> +	.max_load = 352800, /* 1080p@30 + 720p@30 */
> +	.hfi_version = HFI_VERSION_3XX,
> +	.vmem_id = VIDC_RESOURCE_NONE,
> +	.vmem_size = 0,
> +	.vmem_addr = 0,
> +	.dma_mask = 0xddc00000 - 1,
> +	.fwname = "qcom/venus-3.0/venus.mbn",
> +	.dec_nodename = "video-decoder",
> +	.enc_nodename = "video-encoder",
> +};
> +
>  static const struct freq_tbl msm8939_freq_table[] = {
>  	{ 489600, 266670000 },	/* 1080p @ 60 */
>  	{ 244800, 133330000 },	/* 1080p @ 30 */
> @@ -1232,6 +1280,7 @@ static const struct venus_resources qcm2290_res = 
> {
> 
>  static const struct of_device_id venus_dt_match[] = {
>  	{ .compatible = "qcom,msm8916-venus", .data = &msm8916_res, },
> +	{ .compatible = "qcom,msm8937-venus", .data = &msm8937_res, },
>  	{ .compatible = "qcom,msm8939-venus", .data = &msm8939_res, },
>  	{ .compatible = "qcom,msm8996-venus", .data = &msm8996_res, },
>  	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },
