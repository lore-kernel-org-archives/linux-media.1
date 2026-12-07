Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672106;
	b=f+/nCqKO3XZ3cbAX/4x1t489i/OkUYQizJfKEcw+izej6PCkIO7Z1D/ph5DfwLVjYX0W
	 eYmy3ZZm9jsHuzlExXEUbEUOy3C8iHVo9RORc+M2CbFtRPOHObZc6MQqd9kByQ/GQilcm
	 XxtCYovb8lXPxm97ZdPOU9+AaThU4vXDQo032d+EF087eRDjkIu0DExUrabqzOH2ibUg1
	 Ub79S44WnvYTbM5z9IsvtUTTuvOid9VOkWZdLGtMM9Fk3zt9NSJtnvFEDK6oec5FQnTcY
	 M5ZuWH1g3JqpN49nAmLXjQEoAKg5G2NJi938Tij7l91iQQrXF8pxC7J+wriXdZ2k4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
	b=Wj3xyC62sj0Udfk8lcDHGwOcYWzkHDuOMRIS6DrDL/pGoHimNBOI0WBUhbfpZhy8IQEd
	 mwGLPd90te5H9tlR/j7fvWFT0n07QEniqhroJOSWR5WXzlqibIFxZteRdnz1G96RG7wQp
	 MkharAF6IFVpU+xUsdZ6r1clJnIReL5zamWNWjEVs4ZSjcJWsEv/EOcrkWe3bBnQf1hQt
	 jzLJLw3efAjlCbauIeoMNm0nzWxiYahLzI5DyHYnafFmiW57ANcTn0C2czuOk3qtN332b
	 UdwcHZ/aQKmwYSY8QAgzMPWG9hr2hOiDaB1EH8QmZBNRAyT14/rq87J8dk3mwY/0WZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gEUWy5Cc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KlBqdVEy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8503A606A31C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 19:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8503A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gEUWy5Cc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KlBqdVEy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVbbK1289784
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 19:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=; b=gEUWy5Cca3arSJlA
	mAsEOIRK3OOQ2m9SDhcxhpxcIxG5COZn/lVLreDdmM6zjLXqlTzO0yIoC1YrJVm1
	EvTWU2iS1tZEZQZ8yX6yHEcSQzCqcvPKMBvulMK2Ji4r5QzFvddacJcDIrtNdJS6
	6NU5/MJ53+cBx1Vgc34qdvvcqZcS4kB9eFtH1hcOE6xXB2wVpgT7bhItMJySbcQj
	uhta/Ex126mRTkzFICEBUAhrXsEW9gK+iVDQJKCjNjMl9D34+yTEiHMVlhfT0L37
	Ns9uwk5jo8P7aoY7UvU/B5SsvuScxwAWRN76ibahvYyqvnt82o83PiGBN6OIDOE3
	o5YYCQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jnnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 19:35:04 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c5cbc838aso86672011cf.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 11:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796672104; x=1797276904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
        b=KlBqdVEyh0q9S/69pxU15tNfwjfzLDxc9oW2FyW9N/7CdAtO/RwQbNqUAzBU3Ka6ah
         r4fTchwLNOWpveFErjaC/r+GwDV50yY7Nh6smBJWwhoQqTQgplcp9KDfvcA4jVZzWsHY
         ObFU0u4wWEsM87k4Pjfe5BsEHwiJqDrjYADN2O6SWatXuy/zfR4dtiJsePRgtE5U1lAh
         ps3HGVjymQqaIBDWa8q9i3bn4XF93Pv7itNxH3mQDVt6jTZiZDooWCfIunsVps/QQOcx
         fECQSCGxGHOCnXC/vBxPLWd9a4d6AWgm4WncbCmkBHowMqbpCbS/Z25zPZNJKge4bFv9
         NMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672104; x=1797276904;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xns71tMCp0FvxrmxLPzy89o2YdbqVjW77f2suJUH44E=;
        b=H1MAyzOT425Eh6W36vsv4mnp3v8oxdtH1C+R6/rXXSWinzhjNZDUsE7tRjAhT089mC
         vorEdldzqKcOTyFBNtFwnlcDiiHK922BMCRfKho00XkGMc+GCXMBou56d3e//EkQMFLC
         MRktGKInv1/u49mYWQ2xt18EgPX1+5kDKssWBWFRRQGXOVcngR4dW9ZtQ7p6QInOfBCb
         zTOeloEq0AilBK8zoDMb3BkGxv8G7RdSW2gx3FB4us0ugrSzacM/xL9GfHU/7ZPMbfDZ
         fQAXKilpelBwHxHeYEoIqfNFPu+3d4vpr2VKU7TVxmi3HkByDPbXSVxPyPDVm3tGxB4Z
         8ZZw==
X-Gm-Message-State: APuU4Z9gp9jsLV8T66Zqz8a2rTcW62vfcZtTan2U4lL6UQE1KkdXSs36
	JYQ38ZJXGnhmWkYJWJqXJA2uHu21ARzDXI4KoSWyy9G9EpqosLItYTt7/AlB/QxbnzFsOyJ5Wzr
	MM6CS0pfD3v16aJ+GL+SrqG2tvPGRWO+iSK+e99yTm9GMqPVyCGlYsCubMFCsCCWVew==
X-Gm-Gg: AZFdTZdduKSJRI0veKTYn63z3PzvtztP6TQeB+yaeVl9vfIysqHHzJcjKTlAWdV4l19
	3nozxny9VqSiUcVua8UujxskzMNQrpHmclNn7DtgMbito8QqCez6xbwKNMAEOwriIHpQ+x9nhTH
	92vABSZ3TKAmKfZH01FwqhTXuzC64IfBTMUYufT06rCSO/4Z7rLVBnKIzqNGFT23Ma+9gNbvphm
	KaxUfDXi9rNA7zj6QjxziSDcXscDqmSZloJ4Vs4p+XzXR/taIA0bizDzlyTBuHSdfkjA1gAzJDB
	l6w2DZW5/yKwQDU+6vNiarl1nFf1GmCn6LQvriD7PM2Y7zC5Z22aYywO11437P1RwMneu7QUGA9
	TtRh+rAu5sT0jw7mOsMuWHqYqeJrFHjQv6TQ/SVoIcLIJ/pxNoPnd5XEr4GTAXg==
X-Received: by 2002:ac8:6f19:0:b0:535:a5f8:a5c1 with SMTP id d75a77b69052e-55e38da65c7mr157433331cf.65.1796672103338;
        Mon, 07 Dec 2026 11:35:03 -0800 (PST)
X-Received: by 2002:ac8:6f19:0:b0:535:a5f8:a5c1 with SMTP id d75a77b69052e-55e38da65c7mr157432941cf.65.1796672102772;
        Mon, 07 Dec 2026 11:35:02 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a491bsm96651806d6.35.2026.12.07.11.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:35:02 -0800 (PST)
Message-ID: <d0ce55ae-88c9-4ab5-b250-b41649477b20@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 20:34:58 +0100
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
Subject: Re: [PATCH v3 1/4] media: i2c: ov5693: Keep driver-managed registers
 out of the global list
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-1-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-1-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX/13bmMtDR++V
 NERoC81dcHiQgFxhuur63kC7n8rudW+77XC37i+vd0UsVVNqbUhBhCPkrjJ4FK40dVO4Gbdk3jk
 YZTyP3qlIZERTl3UgHzPn5Ja0rDsp4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX0ozLZEd7GURW
 X9d46lcKB7sh1p7HHVg3eG4z4zaIRl1YPCpFEDn4W2RxjTHDqTo6cd9ZIQYduZJY8bLW4EFKkK2
 4ofYxPhvZ4y+4vMtASjaiZ4ioEta+plDmPnlQdpUfBpSAeXn9DWBP8ubYkrqkjSfjveWsZEAV/K
 viPgUazqc84UMFuCj8XVTUEv+sdySxdYEmMBqI0w+oloEBsq9jR0M04Oi4I/BtklmZ1Pf+FqELS
 4anvOPAnG1nxEIaGMQ/zVx4Jp9feXp/fsBdn8Nd7ka03OVX0VZfTb17ILZeLhw7KxXgce1ZFwcn
 kNoD8VSmKQdkDv0GVejErvk2tDlUa4Jr7kA6G4Y5T/r+C2wyxfc+dtIVLiBwnevpATm72q97eeB
 Y3qIx+3sO50bq56kIqZDZFqjSTLPmNHPSvf4Z+RKw0PEymxkpvDIhyo3YTDyyl4JI4kSVKEiA2I
 jdeXJDyos8bCDJG0B3w==
X-Proofpoint-GUID: bPoCoABb-CFI3JsadmsInjArYYJSYYpt
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b170a68 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-PGbszhNYAaSyla9cHYA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: bPoCoABb-CFI3JsadmsInjArYYJSYYpt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070067

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> ov5693_global_regs writes three registers that the driver also programs:
> 0x350b, the low byte of the analogue gain set by the gain control, and
> FORMAT1/FORMAT2 (0x3820/0x3821), whose binning and flip bits follow the
> format and the flip controls. The values from the list are overwritten
> anyway, so the overlap only hides which code owns those registers.
> 
> Drop the three entries. Program the FORMAT registers in full from
> ov5693_mode_configure() instead, except for the flip bits, which stay
> with the flip controls. That keeps the values the list used to write:
> 0x00 for FORMAT1, and bits 4:3 of FORMAT2, which the vendor sequence
> sets and whose purpose isn't documented.
> 
> Suggested-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
>  drivers/media/i2c/ov5693.c | 27 ++++++++++++++++-----------
>  1 file changed, 16 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index 56599f9ca..d221f7951 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -94,11 +94,17 @@
>  #define OV5693_FORMAT1_FLIP_VERT_ISP_EN		BIT(6)
>  #define OV5693_FORMAT1_FLIP_VERT_SENSOR_EN	BIT(1)
>  #define OV5693_FORMAT1_VBIN_EN			BIT(0)
> +#define OV5693_FORMAT1_FLIP_VERT_MASK		(OV5693_FORMAT1_FLIP_VERT_ISP_EN | \
> +						 OV5693_FORMAT1_FLIP_VERT_SENSOR_EN)
>  #define OV5693_FORMAT2_REG			CCI_REG8(0x3821)
>  #define OV5693_FORMAT2_HDR_EN			BIT(7)
>  #define OV5693_FORMAT2_FLIP_HORZ_ISP_EN		BIT(2)
>  #define OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN	BIT(1)
>  #define OV5693_FORMAT2_HBIN_EN			BIT(0)
> +#define OV5693_FORMAT2_FLIP_HORZ_MASK		(OV5693_FORMAT2_FLIP_HORZ_ISP_EN | \
> +						 OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN)
> +/* Set by the vendor initialisation sequence, purpose undocumented */
> +#define OV5693_FORMAT2_VENDOR_BITS		GENMASK(4, 3)
>  
>  #define OV5693_ISP_CTRL2_REG			CCI_REG8(0x5002)
>  #define OV5693_ISP_SCALE_ENABLE			BIT(7)
> @@ -203,7 +209,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
>  	{CCI_REG8(0x3106), 0x00},
>  	{CCI_REG8(0x3406), 0x01},
>  	{CCI_REG8(0x3503), 0x07},
> -	{CCI_REG8(0x350b), 0x40},
>  	{CCI_REG8(0x3601), 0x0a},
>  	{CCI_REG8(0x3602), 0x38},
>  	{CCI_REG8(0x3612), 0x80},
> @@ -322,8 +327,6 @@ static const struct cci_reg_sequence ov5693_global_regs[] = {
>  	{CCI_REG8(0x5848), 0x01},
>  	{CCI_REG8(0x5849), 0x0c},
>  	{CCI_REG8(0x5e10), 0x0c},
> -	{CCI_REG8(0x3820), 0x00},
> -	{CCI_REG8(0x3821), 0x1e},
>  	{CCI_REG8(0x5041), 0x14}
>  };
>  
> @@ -364,8 +367,7 @@ static const u8 ov5693_test_pattern_bits[] = {
>  static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  				      bool enable)
>  {
> -	u8 bits = OV5693_FORMAT1_FLIP_VERT_ISP_EN |
> -		  OV5693_FORMAT1_FLIP_VERT_SENSOR_EN;
> +	u8 bits = OV5693_FORMAT1_FLIP_VERT_MASK;
>  	int ret;
>  
>  	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG, bits,
> @@ -379,8 +381,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
>  static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
>  				      bool enable)
>  {
> -	u8 bits = OV5693_FORMAT2_FLIP_HORZ_ISP_EN |
> -		  OV5693_FORMAT2_FLIP_HORZ_SENSOR_EN;
> +	u8 bits = OV5693_FORMAT2_FLIP_HORZ_MASK;
>  	int ret;
>  
>  	ret = cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG, bits,
> @@ -603,14 +604,18 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
>  	cci_write(ov5693->regmap, OV5693_SUB_INC_Y_REG,
>  		  ((mode->inc_y_odd << 4) & 0xf0) | 0x01, &ret);
>  
> -	/* Binning */
> +	/*
> +	 * Binning. Program all the bits of the FORMAT registers except the
> +	 * flips, which follow the flip controls.
> +	 */
>  	cci_update_bits(ov5693->regmap, OV5693_FORMAT1_REG,
> -			OV5693_FORMAT1_VBIN_EN,
> +			GENMASK(7, 0) & ~OV5693_FORMAT1_FLIP_VERT_MASK,
>  			mode->binning_y ? OV5693_FORMAT1_VBIN_EN : 0, &ret);
>  
>  	cci_update_bits(ov5693->regmap, OV5693_FORMAT2_REG,
> -			OV5693_FORMAT2_HBIN_EN,
> -			mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0, &ret);
> +			GENMASK(7, 0) & ~OV5693_FORMAT2_FLIP_HORZ_MASK,
> +			OV5693_FORMAT2_VENDOR_BITS |
> +			(mode->binning_x ? OV5693_FORMAT2_HBIN_EN : 0), &ret);
>  
>  	return ret;
>  }
> 

