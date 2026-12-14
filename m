Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245076;
	b=z0dDliwtVL/MK9NWl1Y4hoj2R/fLEfFL+QZ0ahzE9XMQFUIRg1/GmZjgKPJ2AZIrBLQL
	 zin6ohgasPJQD60sn9ouwZjakhMvQOzcBJhZD/4j6oLLCqLqxs/fcgcBL2+yqzAwruJFa
	 o0off4AWlk+SNNNZKl/T5HqEmVros8hFLgDKDyZ8f4VDYAf8TvvrThHF9u8js4b3ONyaP
	 L2LcxDmwcjuXePCwOKypGLA6asNTKzQwFbMY2HdIaK5vreZzO8cpjrC1p6plbM0HcoMiM
	 lCrPNcOiIW7tu497KQy62eYk9gw0XKRg6UjUTSLu5qCMllo2NufpRXLbf0MK3e7c/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245076;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qd496o4SrW+3WB/v6ArjZdXuo6TfKuTnG1SnI3DUByk=;
	b=BY/O4Hccr4mLg7l2q78ylczsgFtt+/KQoXD4OMZ5HjiA8IlohPsgSKBr4ACrL2x74nZf
	 hLitMydx4l2ScZYbMakqx0iupJHu5bw6RA7xYj3e6xUt7h32xrEhrR28wUVi7MxrT0UHe
	 6dUTD7Sf4s7W6ws1O1VQE/C54q3l0GOE16fpDCPz989V62jq690wOenNsx6uaB2yW068q
	 3hRA7VvhWxlFd2QF/uV6N/WrRiJsJ28z6ahapKOnGfLDRoGbZtbrKJkm8MSNTUzktcrkz
	 r4vJHTGpmhlWV4RI3ck1/PftHJopdZjA7IUc9pQln9K06bT2Ogyfy/JXQjeWhzUYUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oa3+G9/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30BC606A68E
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 10:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa3+G9/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7014E1F00936;
	Mon, 14 Dec 2026 10:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245076;
	bh=Qd496o4SrW+3WB/v6ArjZdXuo6TfKuTnG1SnI3DUByk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oa3+G9/lfH1zx3kIKv4q6NrFp2wGyvfReQlB6VuPjufmXtpUdoBGZMnsAQGsf529m
	 Ec4aJHbm5yY0blrWkAaRH1q5hz5tK6jNmr+DharMJ5zqCJDpfpr+zDjUDdskaaAkso
	 ORZQlGGLJEGNjCNjWsrTcSVKmr1C45myV/IULaWpTsYUXw/ugrwo4B9jWRat7vsPn5
	 WV4StFiEvmBWn/Lq5prH4m8EMXEDCtZzIDF0paY0i1FgWUZuOSzlmpVVNFVhHcWntB
	 o0xKLOXvFbOcVWfgcFEVnwkjJhhpnE4lPCcAOB7oS1RXQ/Eaw4rxN73LUbOPDJiOby
	 sJwqHxNGkNDVA==
Message-ID: <7c41e61c-c5c9-47b2-b3e5-6b4dd64c33d2@kernel.org>
Date: Mon, 14 Dec 2026 11:44:33 +0100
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
Subject: Re: [PATCH] media: ipu-bridge: Add upside-down sensor DMI quirk for
 Samsung 940XFG
To: santiago.dogil@gmail.com, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Dan Scally <dan.scally@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
References: <20261210-ipu-bridge-940xfg-v1-1-ba1d13853bf7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261210-ipu-bridge-940xfg-v1-1-ba1d13853bf7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 10-Dec-26 17:29, Santiago Dogil via B4 Relay wrote:
> From: Santiago Dogil <santiago.dogil@gmail.com>
> 
> The Samsung Galaxy Book3 Pro 14 (DMI product name 940XFG) has its OV02C10
> sensor mounted upside-down, like the 16" Galaxy Book3 Pro (960XFG) and the
> Galaxy Book3 Ultra (960XFH) which are already listed. Its SSDB reports a
> rotation of 0 (degree 0), so add the model to
> upside_down_sensor_dmi_ids[].
> 
> Tested on a 940XFG with v7.3.7 and ipu-bridge built with this entry: the
> sensor reports V4L2_CID_CAMERA_SENSOR_ROTATION = 180 instead of 0 and
> libcamera shows the image upright.
> 
> On this model the sensor is fed a 26 MHz clock, which the mainline ov02c10
> driver does not accept yet, so the test used an out-of-tree ov02c10. That
> support is under review in "[PATCH v4 0/5] media: ov02c10: get_selection
> and 26 MHz clock support"; this entry does not depend on it.
> 
> The patch and this changelog were prepared with the help of an AI
> assistant (Claude Code), which also ran the test above on my machine. I
> have reviewed both.
> 
> Signed-off-by: Santiago Dogil <santiago.dogil@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> Single patch; see the commit message.
> ---
>  drivers/media/pci/intel/ipu-bridge.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
> index 3739c4a2a..76cc048cd 100644
> --- a/drivers/media/pci/intel/ipu-bridge.c
> +++ b/drivers/media/pci/intel/ipu-bridge.c
> @@ -254,6 +254,14 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
>  		},
>  		.driver_data = "OVTI02C1",
>  	},
> +	{
> +		/* Samsung Galaxy Book3 Pro 14 */
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "940XFG"),
> +		},
> +		.driver_data = "OVTI02C1",
> +	},
>  	{
>  		/* Samsung Galaxy Book3 Pro */
>  		.matches = {
> 
> ---
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
> change-id: 20261210-ipu-bridge-940xfg-8ad0ebf23e97
> 
> Best regards,
> --  
> Santiago Dogil <santiago.dogil@gmail.com>

