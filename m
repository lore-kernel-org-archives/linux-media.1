Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391168;
	b=tE0x05Nr60m20EarW3YsxM9OVr5+L/f90+v58UZ10n1I6PJtQV3g3TYSi98xz6TSWSkQ
	 lT1no4akfNOSZaijw/iQL5Y7MF4Eo2PLnBk7kwWa/U6AjFOS3U4YAiDSbLbt4xNVzyydo
	 k2amD3N8XcG3zXS85RZUHE+UyNxPZL6+8YVZvVL5lvFunfHK7YsWpOwhxgsSFDVyPUH4F
	 T6cEms+qqjsIZo+Qz/3f5CfOsqAfvoeo5hTPf4tfP7qTch4Lp/r4/4eWxmM5Qk5Gi9J6F
	 RmYfNRy4EoaXTEfiXIillRJYWiIXxZtHa199c+OIyRaSI8quLi4Md7nCn7jtsBB/cqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
	b=GUw9i13ufX40WkZC75kIy6/NQyF+gZQ1Y0BGKLz4FsfZ/hCaguklgPm9Ss3FFFdm57fu
	 B5ylMRyqast0SfNGAlq/3Hft+skSWqwj3IobqH/cqP9VhRX/b9C0uW7b/1mos3ETt5N5t
	 GGBuiwJKXsFu0IPnSWvHvlSg3kZOHFvcvL4a+67vD/t4Anf9QJIkYbYdk0tUWdOCNhRoH
	 UNHTAGacnne7p9/cFzbcE4DtZWwhmdg8FH15WIGZLNlNmvHlkEqfv3JGrh/aZAFE01LEI
	 eDIC6BtqwFzKMgAGSP08yVHlN/ew9Q3j/MTvzVbAxmOXIjxVySAZv6CLZ3SnPl20S8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FD0606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENkwGQnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iveo9VAa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIraL2325427
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 13:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=; b=ENkwGQnU1E1XP+b1
	eA7MHPwiS44UgZdXKI0zuNvGILqtcJoX38nNHeYuQ2/5uL0BUIhBwMUmaMcAOmLb
	kxnCkku4nYOBAyMbm70b+57yPLkg3RTuLl8jUEdgnkw43qzEGKmWkpNt4gKpYwcK
	hTMytc4X1dTZuuzzijjKEyEshjEtEenBwqNpTKJ1BEcEG1xQtxXQwOIOtfqCIhsB
	WdcKioyPLth34jCuQDBhw0kiKqWmr3BKp+F8ANtDqD9LNkhmJGQ9sS/BWm+b5Zfd
	5okNXeLeVnWk93X++KZPhP9o7FNy04/vda56tiLtkXz5/xTTp/Jauoi4CdyC6dEO
	ASju6Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhfmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 13:32:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so144192985a.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796391166; x=1796995966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=Iveo9VAaGVJ4DEODVYKw8wP07pQZY8BRxOykN4kszyLJkvLHhchbfSenJzJsNbchRX
         54KQrz3RCn+YNbJ1vwXgD3/wTtuWNfWjV6VC28uzLBsZeQkJM/raHs3xVQLSl57abp6B
         8kT5QsPXCdkxw09oIC8vC8p5SiV2dJPXROjjQkSr9Gk//YdnRUN6yqrvJhCLeEk46qnD
         l7DdJAZ82w2LTEk28Ib61ZosdoZS42flHYpc/sew6wnq5F1NxG8+h7eDycZDcOsazP0m
         +RS28ii+Owsg0EVSKvDlWLUG8hxISYcJ4N9XIyiTIcK0+5LzKXolvissCysimAN9o0Kv
         QVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391166; x=1796995966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMCvPWqBi4anyTTVWHNeqI1zWUVtPCWXvNzHb+pmjgI=;
        b=mZTh1amxc25Asa2vC7Q7wba/id8R9mDXbdoRrhfJtNXqqMH2lKgRgGwP9GvfN+9VYf
         gtg34D9hYzKB09VlBbCwk7EMafTO124lTYKrIJlsZ3fVIjK1BZ1Nw9gOapPT5rrC5Lwr
         HMwkSQRSl3sm0yEjpfLYUGGGRn4RPdyzJHJ8x2Z4/QjGCDE1MNtZrVH3U+GkpfHdVArE
         BxnmjP/sj80GOM8uuwst8b/AgbUbcUH+T2eaetCPhX9J6lwi04llxpgi9AHxuygr3hVm
         uOl9f2qQ411ZlkHHJ3QKcauDNUTWWfqjc9yeTbq35Um3ZMN3WQaugq1RCArw41GVCvHZ
         0rUg==
X-Gm-Message-State: APuU4Z+hHU9rEP2E+RVnM7OMBbgZsOWdCnbyNxl8xu3OsJ/epdH9Qbac
	yWdtRMusamsUltV5RDvUe4BYywL1hSBLiFLaU8uB9H4exFt2FqRuLE+VJdvPlQDirDN2wMbfqSh
	Gd8mEabXI63AkDlAfGkK+zLcfDz6b9l/sd0HqYcEv7GQQmhQBitwrOwF7li8kxSZULshRzy71xg
	==
X-Gm-Gg: AZFdTZeC8w3psMy5AC2SfRKXHNDFSWpkz2JDMNLdtIXwONf3IjAbL+3WmCFhy1o71V6
	T57kmf/64Ww60vpRJCU3nNvMSxcTDyQXoaIaJpekSeZg26z/fgRvzn/8XIERJxWT3mPowul+Ad6
	JvZD7VcIk6uOJkg/to6jCm1bHKxCSDXzxXF5b7hcvbel5hopY23RUzUjaSQofzMxO3r1kNKdnAJ
	yn18BOGC/NDuzJoLuX4Mbz/O4Hv1vneEqkOQmgvt1dT9qiyRVbjiwrwu+zDP5uBuHIm0X6eAob6
	pFKZkyKUhCDRCK0CK6UnLKImOO1a56TbXbibfTMktplj56fucZ85XGttCVusxG8zF+0nrVxmSIN
	o4ClMOuIJajwD22ilkyVdJMzEJaDEv1eNceRFkxKikcz6Z1zYj1i9hBaim13od4vbGAPITmxMJ8
	ZVEx3mHOn/68o=
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278401985a.49.1796391165767;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
X-Received: by 2002:a05:620a:2790:b0:939:6dea:4f1b with SMTP id af79cd13be357-94a827ff790mr278393685a.49.1796391165025;
        Fri, 04 Dec 2026 05:32:45 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm149357315e9.1.2026.12.04.05.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:32:44 -0800 (PST)
Message-ID: <04775a31-ac86-43e2-9f9f-47e17714135b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:32:43 +0200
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
Subject: Re: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Y5wxkj6TdjFOeNqkqeZyQFlrGk5bgYHo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfX8voT7i7io5jE
 ZTvJ25gsSdhvQtgdesEUS3uE8146+sWud3nicbzaxr2dbMDVzhn+BClZl2tPScWVWVuPi+8lVvX
 2YeVk2EBSbHm5l34VLLnDIQ2Pskb74w=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12c0fe cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=IJKxicu0WWPHBlGDJogA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MyBTYWx0ZWRfX5J9Y338GH+HA
 D2Jmq7SonHIjwJ0N17Nb5yWgTiLkksmI0pjcNYQbY3htBYb9GKiYhfN0HG63yj0W3C4vrhc6Wel
 eVUA66yqfshE+V4plMjtP9miqKWZVz2uZPDjtA52p32pLgQEkFlZ2t1j6YqLQLOO33NSU+acHST
 h+bXHfXZaPSMHDL8neDobA0GtWzsE12xbL56fVlZpFEHZ1kwysRIPqEQX4X2QkspHg0mjsHn22O
 9s/WxNRPsej87kbFBdnnA2ziNvbSOqMfKu9JGAFOh9O3G95RNqoSIc2H/wa8HHnsNFA1tu2FUi7
 G9XVEzZGdX7WAnJ6rFcWzBNVXaS9I+gRacO9czVdrbSSkCRY03OR8soy/mKPIbI6Wrn9qnfHASk
 krCoGrbOEMSsSmBPEQm4F26CN9ZS/ACtgKw8hXb0Au1x+TCAneTuMyN6H3pnIRubIJ0hdI+qocU
 FPoRqXQWC/YWWKCk8WA==
X-Proofpoint-GUID: Y5wxkj6TdjFOeNqkqeZyQFlrGk5bgYHo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040053

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Titan gen3 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> Extract the shift the write master expects on an address while here, so
> the readback can undo it.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
>  1 file changed, 32 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
> @@ -70,6 +70,16 @@
>  #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
>  #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
>  
> +/*
> + * What the write master reports about the addresses it is using:
> + * 0: Start of the frame it finished last, written at buf done
> + * 1: Same for the frame header
> + * 2: How many addresses are still queued up in hardware
> + * 3: Start of the frame it is writing, written when that frame starts
> + */
> +#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME		3
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
>  	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
>  }
>  
> +/* How the write master wants a buffer address presented to it */
> +static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
> +{
> +	return IS_VFE_690(vfe) ? addr : addr >> 8;
> +}
> +
>  static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
>  			  struct vfe_line *line)
>  {
>  	wm = RDI_WM(wm);
>  
> -	if (IS_VFE_690(vfe))
> -		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> -	else
> -		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
> +	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
>  
>  	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
>  		wm, addr);
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
> +{
> +	u32 addr;
> +
> +	wm = RDI_WM(wm);
> +
> +	addr = readl_relaxed(vfe->base +
> +			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
> +
> +	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
> +	return IS_VFE_690(vfe) ? addr : addr << 8;
> +}
> +
>  static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
>  {
>  	int port_id = line_id;
> @@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  };

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

