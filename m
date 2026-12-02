Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215745;
	b=IIOh5ogxpF04t79Ign/VvG3CDmrehI/tt6mSHybk7FfdBBYV+KW3dJGvxrk4w+bisDup
	 MfCm2N/5RLok1gBTxHByoH2oZnz/xsbqdalqQl0Z+q5x2q9ODfhklxaU6Oab6vbwvutHx
	 Zvyv/KR032TsHqo0yhffo2vyKBHmzhd7MCM7616P2E4H6lwGnNN6WgQ8+1DShb8wvNin/
	 /QObsleP7zHeaagoPy7V6qc7LGzFTayoAwQ8iNiTlv+mFf6JVSHtYJKilXbecdhEl77XV
	 hzI+9goqT1gDlMRdu1tI0G2Q6jkb1SLpRwtUOmG/90eVaArEzjaC5YOIvSQg5So9tmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215745;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fi5cqZz3i6KL1mfl56TEDj7zyPMI6zDPtEoxYMOZt20=;
	b=cQAaOhwJlIAbwKzKv6z4p8R8ZjNAxh6e7/YI7hzrAjfHWkerDNxKsOHrfhNX4G98LFZC
	 LJsTb9GR/VFFGgdUheLSgwG1V0YShDxLaY+WzDyz/JMrQk0wqYMLgb4oEPsN9/bS2izvA
	 sV7HpgT1oTMHgVunULQgQmi2gwUNjwWWNnDg9kvhTj/TdxqBsgGXu3Ch5p4YR25+GXFvH
	 B4oz3+JzY3dR9bcKXb67mexyWTB3LGCdvxtI2hHWDURgTnUHrvb6T3SoUV9q10EgGlWN6
	 Ktct0gOTaqFWYTobYf50nbheoTqaKMQsoqS1sxFiog3OjfLBlFGP0Eym5SFN+tESewg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=jAZ6v1m1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622A1606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 12:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=jAZ6v1m1
ARC-Seal: i=1; a=rsa-sha256; t=1796215731; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=km52fMM1H8FB71s95x2PPVhvxujCVyfjKaYMbzGHVkufVX7UDh2kK6oNBN3qphN/YRTiHuoXV6QxgSCMO9ZM7ZRcnF6wRPzMNBmKo3RbNFJBix+zpN0QmZn7oiZthJgtuIE+4ZGJWRHZqBQWeatR2NmHvAzVpBPYQGxDKNVd99A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796215731; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fi5cqZz3i6KL1mfl56TEDj7zyPMI6zDPtEoxYMOZt20=; 
	b=XOTeZasdq/gKm8QfAy4h7gyVAVHTEnp/Jg6pGkbBnqerMmL/IO/AECi6Sjn6wWOlAVHQdGv1XoG6dXQXP0F6aCFvZUfWVXdFjmT+ECISvYN1q6IVFOjcbsRP6uMATw4pTx/FtrQSCF49jNi0N8zW8GIooOYvIyVVpEnhzeNexPY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=jAZ6v1m1zhZOQ8dNuPjsWWl9XcpRfjPhFez1i+P/Q6wX1GKKO3Hju+PejbpXCnLcAiyj/TgDCQCXE9uKX/kNTpz+xndwG1ZiVpHnTLdXhlRmvSChBzvpF9Qt4a4kino5ivYgClmRwstscV6fcIwJPtyLUZPTZZooAxYW3WsWxrU=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=fi5cqZz3i6KL1mfl56TEDj7zyPMI6zDPtEoxYMOZt20=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796215729353749.9626376089551;
	Wed, 2 Dec 2026 04:48:49 -0800 (PST)
Message-ID: <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com>
Date: Wed, 2 Dec 2026 13:48:45 +0100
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
Subject: Re: [PATCH RFC] media: i2c: imx415: Add V4L2_CID_DIGITAL_GAIN
To: petrkr@petrkr.net, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
 Gerald Loacker <Gerald.Loacker@wolfvision.net>,
 libcamera devel <libcamera-devel@lists.libcamera.org>
References: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Hi Petr,

Thanks for your patch.

On 12/2/26 02:43, Petr Kracík via B4 Relay wrote:
> From: Petr Kracík <petrkr@petrkr.net>
> 
> The sensor has a single gain register, GAIN_PCG_0 (0x3090), 0 to 240 in
> 0.3 dB steps. According to the datasheet, 0 to 30 dB is analogue gain
> and 30.3 to 72 dB is 30 dB analogue plus digital gain; there is no
> separate digital gain register. The driver only exposes
> V4L2_CID_ANALOGUE_GAIN (0..100, 0-30 dB), so the range above 30 dB
> cannot be used.

May I ask what you are using in user space that controls the sensor?

IIRC we restricted ourselves to the analogue gain because the ISP offers
some digital gain too.

Cc: Gerald who may recall the details with more confidence.

> Add V4L2_CID_DIGITAL_GAIN (0..140, 0-42 dB in 0.3 dB steps). As in the
> hardware, it applies only on top of the full analogue gain: it is
> inactive while ANALOGUE_GAIN is below its maximum, and the register is
> programmed with 100 + digital gain only at full analogue gain. Both
> controls form a cluster, so the register is written once. The default
> of 0 keeps the behaviour for existing users.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Petr Kracík <petrkr@petrkr.net>
> ---
> RFC: which way of exposing the digital range is preferred?
> 
> Motivation: 30 dB of analogue gain is not enough in low light; at the
> maximum exposure the image stays dark. The full 72 dB range fixes that.
> 
> Same register layout elsewhere: imx290, imx335 and imx678 limit gain
> to the analogue range (79d6b42e139b), imx334 exposes 0..240 as
> ANALOGUE_GAIN.
> 
> Options:
> 1) DIGITAL_GAIN applies only at full analogue gain, inactive below
>    (this patch).

Makes sense to me, especially because this provides some backwards
compatibility.

> 2) DIGITAL_GAIN > 0 forces full analogue gain.
> 3) Values are added: again 5 + dgain 5 = 10, still analogue only.
> 4) 0..240 as ANALOGUE_GAIN, as imx334 does.

If this was a new driver, and if we absolutely need the digital gain,
then I guess this would be my preferred way. This is because it's a
single register in terms of HW and a single value that some algorithm
calculates in terms of user space SW.

But let's ask the libcamera folks, shall we?

Cc: libcamera devel

Best regards,
Michael

> I prefer 1, as it matches the hardware and uses the standard inactive
> flag.
> 
> Tested on SigmaStar SSC338Q (4-lane, 3840x2160).
> ---
>  drivers/media/i2c/imx415.c | 40 +++++++++++++++++++++++++++++++++-------
>  1 file changed, 33 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> index 7bb27bdf1446..f3feaefcff54 100644
> --- a/drivers/media/i2c/imx415.c
> +++ b/drivers/media/i2c/imx415.c
> @@ -64,6 +64,9 @@
>  #define IMX415_AGAIN_MIN	  0
>  #define IMX415_AGAIN_MAX	  100
>  #define IMX415_AGAIN_STEP	  1
> +#define IMX415_DGAIN_MIN	  0
> +#define IMX415_DGAIN_MAX	  140
> +#define IMX415_DGAIN_STEP	  1
>  #define IMX415_BLKLEVEL		  CCI_REG16_LE(0x30e2)
>  #define IMX415_BLKLEVEL_DEFAULT	  50
>  #define IMX415_TPG_EN_DUOUT	  CCI_REG8(0x30e4)
> @@ -565,6 +568,11 @@ struct imx415 {
>  	struct v4l2_ctrl *hflip;
>  	struct v4l2_ctrl *vflip;
>  	struct v4l2_ctrl *exposure;
> +	/* gain cluster, both in GAIN_PCG_0 */
> +	struct {
> +		struct v4l2_ctrl *again;
> +		struct v4l2_ctrl *dgain;
> +	};
>  
>  	unsigned int cur_mode;
>  	unsigned int num_data_lanes;
> @@ -712,6 +720,11 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
>  					 sensor->exposure->default_value);
>  	}
>  
> +	/* digital gain applies only on top of the full analogue gain */
> +	if (ctrl->id == V4L2_CID_ANALOGUE_GAIN)
> +		v4l2_ctrl_activate(sensor->dgain,
> +				   sensor->again->val == IMX415_AGAIN_MAX);
> +
>  	if (!pm_runtime_get_if_in_use(sensor->dev))
>  		return 0;
>  
> @@ -736,9 +749,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
>  		break;
>  
>  	case V4L2_CID_ANALOGUE_GAIN:
> -		/* analogue gain in 0.3 dB step size */
> +		/*
> +		 * Cluster master, also called for DIGITAL_GAIN. GAIN_PCG_0 is
> +		 * analogue gain up to 30 dB with digital gain on top of it.
> +		 */
>  		ret = cci_write(sensor->regmap, IMX415_GAIN_PCG_0,
> -				ctrl->val, NULL);
> +				sensor->again->val == IMX415_AGAIN_MAX ?
> +				IMX415_AGAIN_MAX + sensor->dgain->val :
> +				sensor->again->val, NULL);
>  		break;
>  
>  	case V4L2_CID_HFLIP:
> @@ -790,7 +808,7 @@ static int imx415_ctrls_init(struct imx415 *sensor)
>  	if (ret < 0)
>  		return ret;
>  
> -	v4l2_ctrl_handler_init(&sensor->ctrls, 10);
> +	v4l2_ctrl_handler_init(&sensor->ctrls, 11);
>  
>  	for (i = 0; i < ARRAY_SIZE(link_freq_menu_items); ++i) {
>  		if (lane_rate == link_freq_menu_items[i] * 2)
> @@ -814,10 +832,16 @@ static int imx415_ctrls_init(struct imx415 *sensor)
>  					     V4L2_CID_EXPOSURE, 4,
>  					     exposure_max, 1, exposure_max);
>  
> -	v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_ops,
> -			  V4L2_CID_ANALOGUE_GAIN, IMX415_AGAIN_MIN,
> -			  IMX415_AGAIN_MAX, IMX415_AGAIN_STEP,
> -			  IMX415_AGAIN_MIN);
> +	sensor->again = v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_ops,
> +					  V4L2_CID_ANALOGUE_GAIN,
> +					  IMX415_AGAIN_MIN, IMX415_AGAIN_MAX,
> +					  IMX415_AGAIN_STEP, IMX415_AGAIN_MIN);
> +
> +	/* digital gain on top of the full analogue gain, 0.3 dB steps */
> +	sensor->dgain = v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_ops,
> +					  V4L2_CID_DIGITAL_GAIN,
> +					  IMX415_DGAIN_MIN, IMX415_DGAIN_MAX,
> +					  IMX415_DGAIN_STEP, IMX415_DGAIN_MIN);
>  
>  	hblank_min = (cur_mode->hmax_min[sensor->num_data_lanes == 2 ? 0 : 1] *
>  		      IMX415_HMAX_MULTIPLIER) - IMX415_PIXEL_ARRAY_WIDTH;
> @@ -857,6 +881,8 @@ static int imx415_ctrls_init(struct imx415 *sensor)
>  		v4l2_ctrl_handler_free(&sensor->ctrls);
>  		return sensor->ctrls.error;
>  	}
> +	v4l2_ctrl_cluster(2, &sensor->again);	/* again + dgain */
> +	sensor->dgain->flags |= V4L2_CTRL_FLAG_INACTIVE;
>  	sensor->subdev.ctrl_handler = &sensor->ctrls;
>  
>  	return 0;
> 
> ---
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> change-id: 20261202-imx415-dgain-000c89ba284b
> 
> Best regards,
> --  
> Petr Kracík <petrkr@petrkr.net>
> 
> 

