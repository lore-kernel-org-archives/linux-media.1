Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712544;
	b=Bmmzp/K6mtGCeKgziWzJRgKrZM0CutU9Xc7g6TBg8QoEzBlwL3+VYz6BO7dl0j7UdA2v
	 i10b+co+IUSm4mvPtERUX41nj35jJqrrZG1xCyUCmwWPh7MRdbM2WoAVFPlEk6P+SrAm2
	 tLJQLlZr8EKvh+Wx3VBUvTg7HJnuvV/dVimGhcFTMkVEraQRTq3B0JIpwRslaENJrnEeh
	 bQosKB0h1i8pmwnG12mtHQe2TLgnSIv/9y/ihRGUGfZue0a/ysy8weoJ1vLIifBA0plhQ
	 0xEiY/1GjG3bOLoyvCPG8X2G62YVqKVoIvR+73vsRqNuoKBKYhcWuAG9HPD6tTiHfGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712544;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8XNMiYiY1yFYaX58U+CnRLZDOLdQH4ikKmbu+T81ykg=;
	b=0ZHHl/1sNXLj9WemBr6wGDihn8Xe0bHrHKDtkplbZcJy8Lp0rt5ERbzfX9CioIIo6tlu
	 fkp7JygClP0Zz78oJVVI2H8aCdjHhcWu/xMLG+s7/zYRQ7PfIJzoVaqVgYdIGhqHY/GQi
	 bTmemIZ0c91hsuMJrkOGywbKFdoyVS7EKlxTWL/xWUaWz9NEUzMlOHtP7Mhe90xdfs7Ny
	 qwBEUL65krOdPNrAIOhBQWZoP6+uCtdUyfYgCt316clHGQRdz+/Fe3matT9okXB2CTGH0
	 99JMAS967FUm1tRQKY/CzGTEsDo/0l5Jo8+SYI/oQv1CTBuCMqXqXK02Qqe7EXKTV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tzZViz0j;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C1E606A31F;
	Thu, 31 Dec 2026 10:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tzZViz0j
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 605478FD;
	Thu, 31 Dec 2026 11:19:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798712351;
	bh=BoYPNaouh+VnT6K6qPmiLy48itEKRKC8awxktCiCPf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tzZViz0jpDV25obpWSDhqU4iasQX2x6EfR5S+LfTLX06Fs34Zi4jveEYB8R0qTXjA
	 Q3sBxTn4Ww5mreiJPvRMm++Kr1fFLiuozIdx25Ncz69b0s6BmhFz0mlZ9QOEN5A8VX
	 MJ+9ep7/zpMNKiOOU45xBAj9I5DnUzwL+S9/aDNE=
Date: Thu, 31 Dec 2026 11:22:08 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 5/7] media: v4l2-isp: Add
 v4l2_isp_params_for_each_block()
Message-ID: <azYrUuUbjeMJZwyc@zed>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-5-f0b5fb6c22ca@ideasonboard.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-v4l2-isp-resume-v2-5-f0b5fb6c22ca@ideasonboard.com>

Hi Dan

On Fri, Dec 18, 2026 at 09:26:22AM +0000, Daniel Scally wrote:
> ISP drivers using the V4L2 extensible parameters need to iterate
> through parameter blocks in a buffer. Currently they all open code
> this operation. Add a macro that can be used instead.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
>         - None
> ---
>  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  |  9 +++------
>  drivers/media/platform/arm/mali-c55/mali-c55-params.c  | 11 +++--------
>  drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++------
>  drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  8 +++-----
>  include/media/v4l2-isp.h                               | 15 +++++++++++++++
>  5 files changed, 28 insertions(+), 25 deletions(-)
>
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> index f0b330520f97ad3bb701de3aed35670158508829..8ef8df7c033219eb11e7e9d8838c37a817153eb6 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> @@ -594,23 +594,20 @@ static_assert(ARRAY_SIZE(c3_isp_params_handlers) ==
>  static void c3_isp_params_cfg_blocks(struct c3_isp_params *params)
>  {
>  	struct c3_isp_params_cfg *config = params->buff->cfg;
> -	size_t block_offset = 0;
> +	struct v4l2_isp_params_block_header *header;

You should replace all usages of v4l2_isp_params_block_header with
v4l2_isp_block_header

>
>  	if (WARN_ON(!config))
>  		return;
>
>  	/* Walk the list of parameter blocks and process them */
> -	while (block_offset < config->data_size) {
> +	v4l2_isp_params_for_each_block(config, header) {
>  		const union c3_isp_params_block *block;
>  		c3_isp_block_handler block_handler;
>
> -		block = (const union c3_isp_params_block *)
> -			 &config->data[block_offset];
> +		block = (const union c3_isp_params_block *)header;
>
>  		block_handler = c3_isp_params_handlers[block->header.type];
>  		block_handler(params->isp, block);
> -
> -		block_offset += block->header.size;
>  	}
>  }
>
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> index 07e02ca4daec025fd014d798da2684c729ffc18a..ec366962600749f08f7b89a56c1e9b17c19b443f 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> @@ -821,10 +821,9 @@ static const struct vb2_ops mali_c55_params_vb2_ops = {
>  void mali_c55_params_write_config(struct mali_c55 *mali_c55)
>  {
>  	struct mali_c55_params *params = &mali_c55->params;
> +	struct v4l2_isp_params_block_header *header;
>  	struct v4l2_isp_params_buffer *config;
>  	struct mali_c55_params_buf *buf;
> -	size_t block_offset = 0;
> -	size_t max_offset;
>
>  	spin_lock(&params->buffers.lock);
>
> @@ -840,24 +839,20 @@ void mali_c55_params_write_config(struct mali_c55 *mali_c55)
>  	buf->vb.sequence = mali_c55->isp.frame_sequence;
>  	config = buf->config;
>
> -	max_offset = config->data_size;
> -
>  	/*
>  	 * Walk the list of parameter blocks and process them. No validation is
>  	 * done here, as the contents of the config buffer are already checked
>  	 * when the buffer is queued.
>  	 */
> -	while (max_offset && block_offset < max_offset) {
> +	v4l2_isp_params_for_each_block(config, header) {
>  		union mali_c55_params_block block;
>  		mali_c55_params_handler handler;
>
> -		block.data = &config->data[block_offset];
> +		block.header = header;
>
>  		/* We checked the array index already in .buf_queue() */
>  		handler = mali_c55_params_handlers[block.header->type];
>  		handler(mali_c55, block);
> -
> -		block_offset += block.header->size;
>  	}
>
>  	vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> index 1e6758462127bfd72b580dc76d2b20cd085d906f..8b4eacf7fcfd3951f6b37b02644db09a1c21fd7d 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> @@ -53,8 +53,8 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		 rppx1_reg_write write, void *priv)
>  {
>  	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
> +	struct v4l2_isp_params_block_header *header;
>  	struct v4l2_isp_buffer *cfg;
> -	size_t block_offset;
>  	int ret;
>
>  	ret = v4l2_isp_params_validate_buffer_size(&rpp->isp, vb);
> @@ -68,14 +68,12 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		return ret;
>
>  	/* Walk the list of parameter blocks and process them. */
> -	block_offset = 0;
> -	while (block_offset < cfg->data_size) {
> -		const union rppx1_params_block *block =
> -			(const union rppx1_params_block *)&cfg->data[block_offset];
> +	v4l2_isp_params_for_each_block(cfg, header) {
> +		const union rppx1_params_block *block;
>  		struct rpp_module *module;
>  		int ret;
>
> -		block_offset += block->header.size;
> +		block = (const union rppx1_params_block *)header;
>
>  		switch (block->header.type) {
>  		case RPPX1_PARAMS_BLOCK_TYPE_BLS_PRE1:
> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> index 8974c520d1879f3f0f642819a41984f6ac3ee01d..178da1f648869b7b963f634f29f5653cfb16dd77 100644
> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> @@ -2291,19 +2291,17 @@ static void rkisp1_ext_params_config(struct rkisp1_params *params,
>  				     struct rkisp1_ext_params_cfg *cfg,
>  				     u32 block_group_mask)
>  {
> -	size_t block_offset = 0;
> +	struct v4l2_isp_params_block_header *header;
>
>  	if (WARN_ON(!cfg))
>  		return;
>
>  	/* Walk the list of parameter blocks and process them. */
> -	while (block_offset < cfg->data_size) {
> +	v4l2_isp_params_for_each_block(cfg, header) {
>  		const struct rkisp1_ext_params_handler *block_handler;
>  		const union rkisp1_ext_params_config *block;
>
> -		block = (const union rkisp1_ext_params_config *)
> -			&cfg->data[block_offset];
> -		block_offset += block->header.size;
> +		block = (const union rkisp1_ext_params_config *)header;
>
>  		/*
>  		 * Make sure the block is supported by the platform and in the
> diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
> index b758d9b0e7f5c29cd8c4197f4a4a86cf3e5334fc..5f13651b53d3c06fc676b32826daa68ad77b5cf6 100644
> --- a/include/media/v4l2-isp.h
> +++ b/include/media/v4l2-isp.h
> @@ -31,6 +31,21 @@ struct vb2_buffer;
>  #define v4l2_isp_buffer_size(max_size)			\
>  	(offsetof(struct v4l2_isp_buffer, data) + (max_size))
>
> +/**
> + * v4l2_isp_params_for_each_block - Iterate through parameter blocks in a buffer
> + * @buffer: Pointer to the &struct v4l2_isp_buffer to iterate over
> + * @header: Pointer to the &struct v4l2_isp_block_header to store each block in
> + *
> + * Users of the V4L2 extensible parameters will need to iterate over the blocks
> + * within a buffer. Rather than allow each driver to do that in a bespoke manner
> + * this helper should be used to ensure commonality.
> + */
> +#define v4l2_isp_params_for_each_block(buffer, header)			\

Also the macro name should be v4l2_isp_for_each_block

> +	for (size_t offset = 0;						\
> +	     offset < (buffer)->data_size &&				\
> +	     (header = (void *)&(buffer)->data[offset], true);		\

What's ", true)" ? The code compiles without it

We're here walking (potentially unvalidated) input from userspace.
Is there a way to enforce this macro is only used on buffers that have
been validated already ?

> +	     offset += header->size)					\
> +
>  /**
>   * struct v4l2_isp_params_block_type_info - V4L2 ISP params per-block-type info
>   * @size: the block type expected size
>
> --
> 2.43.0
>
>
