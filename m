Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715174;
	b=ukbWBemsHHp7c9+ILjVWTbuO62SK9doNQmY/zb+xOQWGL0Dql68g04rWOJf3gO+MCvIR
	 XBlAwH/zOl9MNtO+dqqLawYFeXm0eO8iggs9T9/sV2HrZAQLfqdmWHnU1QIrpXOxN+blE
	 nGgPSWEnz7lA1tVPFm9i9LX5XCQ9uWyDOsSnSefZUyWxCtuvjiPjT3ygvg8nuQOHPPhrY
	 HiT4xkHzS5LHlIUpyooL7fesSaJ5Wgp50bwh6a5l2HWgxtqfuuSSEC6etnU97CGPtNmho
	 ZerDNjQ5NQFq5Brp11MaxqX7s7bxxXzc+h9EYq5mtDmPm/Lml066Vpn4uStHE0suJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715174;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jct0n4nP1zhMOfPu9AuyXBciSK3OkJoKgm70C+p7kkY=;
	b=aW9KMp66iYt3DPVAOTUpvK5tF1YOWx0igSWx1qXNT604U9ZwL2Z1mz5pNxkXZ2z93qeI
	 /jIJ19LzR8mXUj0hQ/ClWgCdz2pm/0bYCLVD6/1tPNKvzcaVA6Q1kdm7wZMDvHtOgoTkJ
	 UUkj8CWWVC0qjWUrYOgJXvBOrprg2+o5xSSYQxMrlIutduYMcNeGBEcdXZBUubOqu7JO6
	 Ufh+38QOY7aSXDWiqChPd016rwIn+SQ6lGRyqA+C5nfwJMKwrqbYLoVSNlrJW8Kv7uays
	 mVFB9VgNoEv3K7TXpdYumayPRmim/W6ya2KN6WacL49qS+gkYRfj2VRf8cfFFg+IMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSdsSeLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E60606A31D;
	Tue,  8 Dec 2026 07:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSdsSeLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937451F0092B;
	Tue,  8 Dec 2026 07:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715173;
	bh=jct0n4nP1zhMOfPu9AuyXBciSK3OkJoKgm70C+p7kkY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NSdsSeLAMsOz2wKirMa+gXxCPzTb6j+1s1FEa8juQxn3tb4wuIWrySq6gTN6SGtl5
	 A9poXeKcrz7CLFaH1Tu63ddWBN8hFjSehiQzPrv+P3hdawu6lr91l0moallZrx5VI8
	 36aOqFTQKYaOinL+t+b93JPA+EhbKVgF/Qxe++FA9VyuKFdWHZnKt5lvjHb+m5SpWn
	 0kvO2maXiLyNmChhkJg/Ego5QvtmpGmdVwBTjraFPX+/9T8PWgNI4oWLyVbXFcUFAn
	 tS1dEHtKppSPHu8zgxAVSmxVBPqblar4UibZyVjsIb3cdLkPaUDeW4VHmGiLuJgo3u
	 QQNzblQPf7epQ==
Message-ID: <8e1ca3fd-b4f3-487b-b950-3186378b70c8@kernel.org>
Date: Tue, 8 Dec 2026 08:32:50 +0100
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
Subject: Re: [PATCH v13 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
 <20261203-enc_roi_enable-v13-6-d10229418161@oss.qualcomm.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261203-enc_roi_enable-v13-6-d10229418161@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/12/2026 00:55, Deepa Guthyappa Madivalara wrote:
> Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test
> four-dimensional arrays of type V4L2_CTRL_TYPE_S8.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>

Regards,

	Hans

> ---
>  drivers/media/test-drivers/vivid/vivid-ctrls.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/media/test-drivers/vivid/vivid-ctrls.c b/drivers/media/test-drivers/vivid/vivid-ctrls.c
> index a8a134b36720eb56683fa6b3175032a090db1a2d..60ceb4e1804c24cff93afac9a59ec180e539093e 100644
> --- a/drivers/media/test-drivers/vivid/vivid-ctrls.c
> +++ b/drivers/media/test-drivers/vivid/vivid-ctrls.c
> @@ -38,6 +38,7 @@
>  #define VIVID_CID_S32_ARRAY		(VIVID_CID_CUSTOM_BASE + 15)
>  #define VIVID_CID_S64_ARRAY		(VIVID_CID_CUSTOM_BASE + 16)
>  #define VIVID_CID_RECT			(VIVID_CID_CUSTOM_BASE + 17)
> +#define VIVID_CID_S8_4D_ARRAY		(VIVID_CID_CUSTOM_BASE + 18)
>  
>  #define VIVID_CID_VIVID_BASE		(0x00f00000 | 0xf000)
>  #define VIVID_CID_VIVID_CLASS		(0x00f00000 | 1)
> @@ -272,6 +273,18 @@ static const struct v4l2_ctrl_config vivid_ctrl_s64_array = {
>  	.dims = { 5 },
>  };
>  
> +static const struct v4l2_ctrl_config vivid_ctrl_s8_4d_array = {
> +	.ops = &vivid_user_gen_ctrl_ops,
> +	.id = VIVID_CID_S8_4D_ARRAY,
> +	.name = "S8 2x3x4x5 Array",
> +	.type = V4L2_CTRL_TYPE_S8,
> +	.def = 0,
> +	.min = -128,
> +	.max = 127,
> +	.step = 1,
> +	.dims = { 2, 3, 4, 5 },
> +};
> +
>  static const char * const vivid_ctrl_menu_strings[] = {
>  	"Menu Item 0 (Skipped)",
>  	"Menu Item 1",
> @@ -1740,6 +1753,7 @@ int vivid_create_controls(struct vivid_dev *dev, bool show_ccs_cap,
>  	dev->pixel_array = v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_u8_pixel_array, NULL);
>  	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s32_array, NULL);
>  	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s64_array, NULL);
> +	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s8_4d_array, NULL);
>  
>  	if (dev->has_vid_cap) {
>  		/* Image Processing Controls */
> 

