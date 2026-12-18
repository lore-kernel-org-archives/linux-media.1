Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600894;
	b=EdRq12+gulfAB4+1r1A6yexuFRj8PiaGUR/M8DFbeJVcni+CXiBUcVkG9xGMrEg9Y3Tu
	 80YxMlthiGbPfP+aqI4GoHeTFzVeuUm3JFiHBD5F2Kahc2pVV82Cm0knJ6t+CscFprLoD
	 SmHRZhB1NFjGyFU47BAfgNJPMuumPEal8nmAcFcNbcEzJio+4+6H2r+kG1AUpestNtWJS
	 aWOeB8zP7DprC1DxLC+ML0yEKcCedTzei78OcmYbzwVHFDveI2CZcpZLJcrKsbGBmiTVU
	 eX8j1rzf8ppeFQXYcCMEDL1izw99yLQ7x1ff4qsWl2KlEvRJRS1iN9I2n6uiKf0dm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600894;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nmMXGuTfi8cv6drEaJ6ECVMlXsDO9PeykkENYTYogYg=;
	b=F1yARGthD8VA+DDp9/zfUyTXDDmaSQPuPwQUkRebflcmYfaaGR3JDW2hPKGSos97GfWk
	 dj+vPyNC/VyIGaBRFeJ6VoNq3cDzHD8j84tMd3RPHAelwDaZGWNJOamplKDF+sNl0O7kr
	 matjx081Mp8vIk4Vdba3a/E8TabNKsPYnUoCR0m7faOXApQa5I2fhae2Dfm57zpvLd+ql
	 VYbJqsl/6tMj5PthPIwRrNUQFQjUR0rLPLBGH1suZVCa19TpZpQw6eFr2j9FoNQFbAVPJ
	 ZtyPfymCFLZpsDnmcpQwX1B9QgkNOKR9LDUg3jUad9vLqSDGS/0uyAUKwKjs/J1e7zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WXMen9Y3;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1F2606A32D;
	Fri, 18 Dec 2026 13:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WXMen9Y3
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C8D6673E;
	Fri, 18 Dec 2026 14:31:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797600714;
	bh=kdi3LxwrSTB1LsV0401bt0nE191GzMbTOIX0zjvpev0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WXMen9Y3ExBFd0BpWf4RYsxndRsHR39wCtjQVQJ2AbfyMwajVNP5uQLziaHB/Ztlr
	 2Lss52PCRt2Gh7HtAV+kqdONatMt6mtOQsMeumE9WYhDU83OpXS2n3uvgpQ44r4KFU
	 AnT8gjzHpgVf5B8C6DuO89vJd+/FA06eeG5h/ANE=
Message-ID: <377ee6cd-c669-41e9-ad9a-9b7a68c82de2@ideasonboard.com>
Date: Fri, 18 Dec 2026 13:34:42 +0000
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
Subject: Re: [PATCH v2 3/7] media: v4l2-isp: Update users to initialise and
 validate new struct
To: =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>,
 Dafna Hirschfeld <dafna@fastmail.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-3-f0b5fb6c22ca@ideasonboard.com>
 <20261218133156.GK1104229@ragnatech.se>
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
In-Reply-To: <20261218133156.GK1104229@ragnatech.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Niklas, thanks for the review

On 18/12/2026 13:31, Niklas Söderlund wrote:
> On 2026-12-18 09:26:20 +0000, Daniel Scally wrote:
>> Update users of the v4l2-isp framework to initialise and validate the
>> new struct v4l2_isp. This has no practical effect for now, but will
>> reduce the churn in follow-on patches.
>>
>> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
>> ---
>> Changes in v2:
>>
>>          - None
>> ---
>>   drivers/media/platform/amlogic/c3/isp/c3-isp-common.h  |  2 ++
>>   drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 10 ++++++++++
>>   drivers/media/platform/arm/mali-c55/mali-c55-common.h  |  1 +
>>   drivers/media/platform/arm/mali-c55/mali-c55-params.c  |  9 +++++++++
>>   drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++++++++
>>   drivers/media/platform/dreamchip/rppx1/rppx1.c         |  8 ++++++++
>>   drivers/media/platform/dreamchip/rppx1/rppx1.h         |  5 +++++
>>   drivers/media/platform/rockchip/rkisp1/rkisp1-common.h |  3 +++
>>   drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  9 +++++++++
>>   9 files changed, 57 insertions(+)
>>
>> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
>> index cb470802e61e85426c5a41150372753a405a2d32..222c2e91ce429904a50a702a9d38f286dfd7c5a6 100644
>> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
>> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
>> @@ -11,6 +11,7 @@
>>   #include <media/media-device.h>
>>   #include <media/videobuf2-core.h>
>>   #include <media/v4l2-device.h>
>> +#include <media/v4l2-isp.h>
>>   #include <media/v4l2-subdev.h>
>>   #include <media/videobuf2-v4l2.h>
>>   
>> @@ -222,6 +223,7 @@ struct c3_isp_params {
>>   	struct video_device vdev;
>>   	struct v4l2_format vfmt;
>>   	struct media_pad pad;
>> +	struct v4l2_isp v4l2_isp;
>>   
>>   	struct mutex lock; /* Protects vb2_q, vdev */
>>   	struct c3_isp_device *isp;
>> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
>> index ae0777a20bdaff822657c310e20b2011fc1e8ff2..25f6a7d9bad9d61d641690f43faceaae0f938da5 100644
>> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
>> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
>> @@ -883,6 +883,16 @@ int c3_isp_params_register(struct c3_isp_device *isp)
>>   	params->vfmt.fmt.meta.dataformat = V4L2_META_FMT_C3ISP_PARAMS;
>>   	params->vfmt.fmt.meta.buffersize = sizeof(struct c3_isp_params_cfg);
>>   	params->isp = isp;
>> +
>> +	params->v4l2_isp.dev = isp->dev;
>> +	params->v4l2_isp.params.max_size = sizeof(struct c3_isp_params_cfg);
>> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(c3_isp_params_block_types_info);
>> +	params->v4l2_isp.params.types_info = c3_isp_params_block_types_info;
>> +
>> +	ret = v4l2_isp_validate(&params->v4l2_isp);
>> +	if (ret)
>> +		return ret;
>> +
>>   	INIT_LIST_HEAD(&params->pending);
>>   	spin_lock_init(&params->buff_lock);
>>   	mutex_init(&params->lock);
>> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-common.h b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
>> index 50f2b7a85f62cc911b45c2c7c1a6b43f0118f070..2321bca75772880039d826217e72df704d0a44f1 100644
>> --- a/drivers/media/platform/arm/mali-c55/mali-c55-common.h
>> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
>> @@ -200,6 +200,7 @@ struct mali_c55_stats {
>>   
>>   struct mali_c55_params {
>>   	struct mali_c55 *mali_c55;
>> +	struct v4l2_isp v4l2_isp;
>>   	struct video_device vdev;
>>   	struct vb2_queue queue;
>>   	struct media_pad pad;
>> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
>> index 4c358cd9460a5d0f3bd619a5bdff38b02ceee1bf..6fb3d8f537bc53fbe2d734aa10af0c9246066d3b 100644
>> --- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
>> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
>> @@ -1014,6 +1014,15 @@ int mali_c55_register_params(struct mali_c55 *mali_c55)
>>   	struct vb2_queue *vb2q = &params->queue;
>>   	int ret;
>>   
>> +	params->v4l2_isp.dev = mali_c55->dev;
>> +	params->v4l2_isp.params.max_size = v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE);
>> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(mali_c55_params_block_types_info);
>> +	params->v4l2_isp.params.types_info = mali_c55_params_block_types_info;
>> +
>> +	ret = v4l2_isp_validate(&params->v4l2_isp);
>> +	if (ret)
>> +		return ret;
>> +
>>   	mutex_init(&params->lock);
>>   	INIT_LIST_HEAD(&params->buffers.queue);
>>   	spin_lock_init(&params->buffers.lock);
>> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
>> index e8d27cef8832af247579b39aec15cbf2b67f09a4..9576705b286716736e1ce5e54bffd55c3122a0c9 100644
>> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
>> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
>> @@ -39,6 +39,16 @@ rppx1_ext_params_blocks_info[] = {
>>   	RPPX1_PARAMS_BLOCK_INFO(GA_MV, ga),
>>   };
>>   
>> +int rppx1_params_init(struct rppx1 *rpp)
>> +{
>> +	rpp->isp.dev = rpp->dev;
>> +	rpp->isp.params.max_size = v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE);
>> +	rpp->isp.params.num_block_types = ARRAY_SIZE(rppx1_ext_params_blocks_info);
>> +	rpp->isp.params.types_info = rppx1_ext_params_blocks_info;
>> +
>> +	return v4l2_isp_validate(&rpp->isp);
>> +}
>> +
>>   int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>>   		 rppx1_reg_write write, void *priv)
>>   {
>> diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.c b/drivers/media/platform/dreamchip/rppx1/rppx1.c
>> index a3c923a57d922f85d8a04adb5b68322849683fc8..ddb2c74edde7498e0cf997dd446291281781e8c5 100644
>> --- a/drivers/media/platform/dreamchip/rppx1/rppx1.c
>> +++ b/drivers/media/platform/dreamchip/rppx1/rppx1.c
>> @@ -61,6 +61,7 @@ EXPORT_SYMBOL_GPL(rppx1_destroy);
>>   struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
>>   {
>>   	struct rppx1 *rpp;
>> +	int ret;
> 
> I don't think you need declare ret here..
> 
>>   	u32 reg;
>>   
>>   	/* Allocate library structure */
>> @@ -71,6 +72,13 @@ struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
>>   	rpp->base = base;
>>   	rpp->dev = dev;
>>   
>> +	ret = rppx1_params_init(rpp);
> 
> ... set it here ..
> 
>> +	if (ret) {
> 
> .. and the only consumer is this check. Why no just do,
> 
>      if (rppx1_params_init(rpp)) ?

Honestly just force of habit, I'll change to that.

> 
>> +		dev_err(dev, "failed to initialise V4L2 ISP\n");
>> +		rppx1_destroy(rpp);
>> +		return NULL;
>> +	}
>> +
>>   	/* Check communication with RPP and verify it truly is a X1. */
>>   	reg = rppx1_read(rpp, RPPX1_RPP_HDRREGS_VERSION_REG);
>>   	if (reg != 3) {
>> diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.h b/drivers/media/platform/dreamchip/rppx1/rppx1.h
>> index 825499f8f709ce0d94ce9161bcd7d8cf02ce7095..24b78afdd6be07643b00581c31829c065d0b9fbe 100644
>> --- a/drivers/media/platform/dreamchip/rppx1/rppx1.h
>> +++ b/drivers/media/platform/dreamchip/rppx1/rppx1.h
>> @@ -11,6 +11,8 @@
>>   #include <linux/device.h>
>>   #include <linux/types.h>
>>   
>> +#include <media/v4l2-isp.h>
>> +
>>   #include "rpp_module.h"
>>   
>>   /* RPP_HDR Base Addresses */
>> @@ -189,9 +191,12 @@ struct rppx1 {
>>   
>>   	struct rpp_module rmap;
>>   	struct rpp_module rmapmeas;
>> +
>> +	struct v4l2_isp isp;
> 
> nit: I would add this before ll the blocks, just after dev and base.

Will do - thanks!

Dan
> 
>>   };
>>   
>>   void rppx1_write(struct rppx1 *rpp, u32 offset, u32 value);
>>   u32 rppx1_read(struct rppx1 *rpp, u32 offset);
>> +int rppx1_params_init(struct rppx1 *rpp);
>>   
>>   #endif /* __MEDIA_RPPX1_H__ */
>> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
>> index 94f03310e92f110062313bf2a34afb0692d9122c..2e75372727a86dbffcfaa0666e02e201ef260395 100644
>> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
>> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
>> @@ -19,6 +19,7 @@
>>   #include <media/media-entity.h>
>>   #include <media/v4l2-ctrls.h>
>>   #include <media/v4l2-device.h>
>> +#include <media/v4l2-isp.h>
>>   #include <media/videobuf2-v4l2.h>
>>   
>>   #include "rkisp1-regs.h"
>> @@ -410,6 +411,7 @@ struct rkisp1_params_ops {
>>    * @buf.curr:		pointer to the current rkisp1_params_buffer
>>    * @config_lock:	locks the buffer list 'params'
>>    * @params:		queue of rkisp1_buffer
>> + * @v4l2_isp:		pointer to the v4l2-isp central struct
>>    * @metafmt		the currently enabled metadata format
>>    * @quantization:	the quantization configured on the isp's src pad
>>    * @ycbcr_encoding	the YCbCr encoding
>> @@ -428,6 +430,7 @@ struct rkisp1_params {
>>   	} buf;
>>   
>>   	struct v4l2_ctrl_handler ctrls;
>> +	struct v4l2_isp v4l2_isp;
>>   
>>   	const struct v4l2_meta_format *metafmt;
>>   
>> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
>> index f440e15afc74c029510e0777a9ec2f6ea4d5be88..756332d8bd154c3175ad5d563f6e5cf615f42499 100644
>> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
>> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
>> @@ -2887,6 +2887,15 @@ int rkisp1_params_register(struct rkisp1_device *rkisp1)
>>   	int ret;
>>   
>>   	params->rkisp1 = rkisp1;
>> +	params->v4l2_isp.dev = rkisp1->dev;
>> +	params->v4l2_isp.params.max_size = sizeof(struct rkisp1_ext_params_cfg);
>> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(rkisp1_ext_params_block_types_info);
>> +	params->v4l2_isp.params.types_info = rkisp1_ext_params_block_types_info;
>> +
>> +	ret = v4l2_isp_validate(&params->v4l2_isp);
>> +	if (ret)
>> +		return ret;
>> +
>>   	mutex_init(&node->vlock);
>>   	INIT_LIST_HEAD(&params->buf.queue);
>>   	spin_lock_init(&params->buf.lock);
>>
>> -- 
>> 2.43.0
>>
> 

