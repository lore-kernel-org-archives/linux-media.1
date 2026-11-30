Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068581;
	b=0iH9gy0/qP/mrqr+2x9SSuEWzI5y7DfbEZw8Lx8g5Xp5zett7pDWr5CX/Q5NEgE3INoS
	 t1jzB9mnLDJseQNhxPY1tqr4vDaACh98yfUBAbp38wg1dSfc9uB9umOidIKUnH6ywuCGW
	 ObjD+y0T768GS4omWpRpAPBS4AE3vglXm8k3OmOjcbPdnuK310hInx1zVW9ZlwYOE+2UN
	 NAiUs30WngHmzVtq7Fq3ERJSaxaIRYqotEdLnBpYYMQW6oGP4VzPFymLcpjHclbzr5PPR
	 YJLOKBGx5WLa/YDYORtPrFEf5afA7qSPqlHTZWw2BZuNTg8PCDZTE+pWYYGENf6HgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068581;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=TSVOgF6YbeafpIshR6615dTR1Fb1ctRTiB3ghNRqlRY=;
	b=CtAhkrO8tiG0rk39Eq03S9DQrm0ZL1ZSgDQkZ8FTETaIGDhDF8iqdpW/KS3KAlhzZjCp
	 5RB6F9omdmlUoJMKytBljSSi7rZQQQ+GNY6eardnruI4mDjHgDUQzjnqTLRChKC+npA53
	 rXJY5l4m6dVs8vJh35YpUy3lvfWAOhZvBFGcWJBftYgiuKypvHUo7rIcQN7iOfBjkuyYm
	 /sgFEzYCP2l43FrPqR9JWXXFH7Bsy1zEArocjpPWujtRCjmxirLdO/AKHm+PRHvdt3jyf
	 dcFNMN5xDFYOVJpLAluZoExIWdzr5IAO9oIxAcHwHueM1oPM1Ryb1r7OHbN1v1Xssug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GUJNjU3R;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DB7606A320;
	Mon, 30 Nov 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DB7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GUJNjU3R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796068577;
	bh=ZruO/PhQcVwvkznCJv5DZSf/t/sNvYfkm5RmOVs4rEk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=GUJNjU3RrN9omgBK0DgbwO8sfnOyNs4UQ+SZ7/kxnj3Hw1/a08oZKlWYkJUFNR+tm
	 l4vICDPddY2qKn8s5cgtMKkJlwdKZI41Z9xxcGk+WAYIZWs/eu3WHvEYLW2xZ7HzVF
	 dz5RqXG3NgdV67mFHBuTmAvbY5Ujx94CA/1evNz6/UB8tAfIjWqaGacowKql/jjRNp
	 iJz+5HgIf9hTbswClWz5urB3I36HJVsQrxacgljygUN3EQvQ3Hy1XOBEVAH1c0OJzI
	 /I2uKNFnwefJFGemJJqUGlIc/Tfd9fN9wYddRrPV9X9b5/r4FOh+UKx2hCNhYZ+FTN
	 2l8TcmkiFlHoQ==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9851517E054F;
	Mon, 30 Nov 2026 20:56:14 +0100 (CET)
Message-ID: <e46f242ea737c2adcd479646146da88a58733dc0.camel@collabora.com>
Subject: Re: [PATCH v12 4/6] decoder: Add V4L2 stateless H.264 decoder driver
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: zhentao.guo@amlogic.com, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl	 <martin.blumenstingl@googlemail.com>, Mauro Carvalho
 Chehab <mchehab@kernel.org>,  Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Date: Mon, 30 Nov 2026 14:56:12 -0500
In-Reply-To: <20261022-b4-s4-vdec-upstream-v12-4-616240978792@amlogic.com>
References: <20261022-b4-s4-vdec-upstream-v12-0-616240978792@amlogic.com>
	 <20261022-b4-s4-vdec-upstream-v12-4-616240978792@amlogic.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-MvnsHxhw6dpgJlgtWgYH"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-MvnsHxhw6dpgJlgtWgYH
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

second half, please break it down in 13, I won't review again this way.

Le jeudi 22 octobre 2026 =C3=A0 13:27 +0800, Zhentao Guo via B4 Relay a =C3=
=A9crit=C2=A0:
> From: Zhentao Guo <zhentao.guo@amlogic.com>
>=20
> Add initial support for V4L2 stateless video decoder
> driver on Amlogic S4(S805X2) platform. In phase 1,
> it supports 8bit H.264 bitstreams decoding. Currently
> only progressive streams are supported.
>=20
> Signed-off-by: Zhentao Guo <zhentao.guo@amlogic.com>
>=20


> +static struct platform_driver aml_vcodec_dec_driver =3D {
> +=09.probe    =3D aml_vdec_drv_probe,
> +=09.remove   =3D aml_vdec_drv_remove,
> +=09.driver   =3D {
> +=09=09.name    =3D AML_VDEC_DRV_NAME,
> +=09=09.of_match_table =3D aml_vdec_match,
> +=09},
> +};
> +
> +module_platform_driver(aml_vcodec_dec_driver);
> +
> +MODULE_DESCRIPTION("Amlogic V4L2 decoder driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_drv.h b/drivers=
/media/platform/amlogic/vdec/aml_vdec_drv.h
> new file mode 100644
> index 000000000000..23bf1a8ca4d6
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_drv.h
> @@ -0,0 +1,168 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#ifndef _AML_VDEC_DRV_H_
> +#define _AML_VDEC_DRV_H_
> +
> +#include <linux/platform_device.h>
> +#include <linux/videodev2.h>
> +#include <linux/clk.h>
> +
> +#include <media/v4l2-ctrls.h>
> +#include <media/v4l2-device.h>
> +#include <media/v4l2-ioctl.h>
> +#include <media/v4l2-mem2mem.h>
> +#include <media/videobuf2-core.h>
> +#include <media/videobuf2-dma-contig.h>
> +
> +#define AML_VCODEC_MAX_PLANES 3
> +#define AML_VDEC_MIN_W    64U
> +#define AML_VDEC_MIN_H    64U
> +#define AML_VDEC_1080P_MAX_H  1088U
> +#define AML_VDEC_1080P_MAX_W  1920U
> +
> +struct aml_vdec_ctx;
> +/**
> + * enum aml_fmt_type - Type of format type

Doc missing, see CI report, applies in many places.

> + */
> +enum aml_fmt_type {
> +=09AML_FMT_DEC =3D 0,
> +=09AML_FMT_FRAME =3D 1,
> +};
> +
> +/**
> + * enum aml_codec_type - Type of codec format
> + */
> +enum aml_codec_type {
> +=09CODEC_TYPE_H264 =3D 0,
> +=09CODEC_TYPE_FRAME,
> +};
> +
> +/**
> + * enum aml_queue_type - Type of queue : cap or output
> + */
> +enum aml_queue_type {
> +=09AML_FMT_SRC =3D 0,
> +=09AML_FMT_DST =3D 1,
> +};
> +
> +/**
> + * struct aml_video_fmt - aml video decoder fmt information
> + * @fourcc: FourCC code of the format. See V4L2_PIX_FMT_*.
> + * @align: Describe the align width/height required by hardware.
> + * @is_10_bit_support: If the curr platform support p010 output.
> + * @type: Curr queue type: capture or output.
> + * @codec_type: Codec mode related. See aml_codec_type.
> + * @num_planes: Num planes of the format.
> + * @name: Name of the format.
> + * @stepwise: Supported range of frame sizes (only for bitstream formats=
).
> + */
> +struct aml_video_fmt {
> +=09u32 fourcc;
> +=09int align;
> +=09int is_10_bit_support;
> +=09enum aml_fmt_type type;
> +=09enum aml_codec_type codec_type;
> +=09u32 num_planes;
> +=09const u8 *name;
> +=09struct v4l2_frmsize_stepwise stepwise;
> +};
> +
> +/**
> + * struct aml_vdec_dev - driver data
> + * @plat_dev: Platform device for the current driver.
> + * @v4l2_dev: V4L2 device to register video devices for.
> + * @m2m_dev_dec: Mem2mem device associated to this device.
> + * @vfd: Video_device associated to this device.
> + * @mdev: Media_device associated to this device.
> + * @dec_hw: Decoder hardware resources. See struct aml_vdec_hw.
> + * @pvdec_data: Decoder platform data. See struct aml_dev_platform_data.
> + * @dev_mutex: video_device lock.

Locking needs more doc, I can't review your locking if I don't know what is=
 the
purpose.

> + */
> +struct aml_vdec_dev {
> +=09struct platform_device *plat_dev;
> +=09struct v4l2_device v4l2_dev;
> +=09struct v4l2_m2m_dev *m2m_dev_dec;
> +=09struct video_device *vfd;
> +=09struct media_device mdev;
> +
> +=09struct aml_vdec_hw *dec_hw;
> +=09const struct aml_dev_platform_data *pvdec_data;
> +
> +=09struct mutex dev_mutex;
> +};
> +
> +/**
> + * struct dec_pic_info - pic information description
> + * @cap_pix_fmt: Pixel format for capture queue.
> + * @output_pix_fmt: Pixel format for output queue.
> + * @coded_width: Width for decode.
> + * @coded_height: Height for decode.
> + * @fb_size: Frame buffer size for Y or UV.
> + * @plane_num: Num for planes for curr format.
> + */
> +struct dec_pic_info {
> +=09u32 cap_pix_fmt;
> +=09u32 output_pix_fmt;
> +=09u32 coded_width;
> +=09u32 coded_height;
> +=09u32 fb_size[2];
> +};

Inconsistent namespace again, and a bit of an overlap with fmt struct, can =
you
explain int he doc blob.

> +
> +/**
> + * struct aml_vdec_ctx - driver instance context
> + * @dev: pointer to the aml_vdec_dev of the device.
> + * @fh: struct v4l2 fh.
> + * @m2m_ctx: pointer to v4l2_m2m_ctx context.
> + * @ctrl_handler: V4L2 ctrl handler.
> + * @v4l2_intf_lock: Mutex lock for v4l2 interface.

Not clear what you protect from the doc.

> + * @codec_ops: Codec operation functions. See struct aml_codec_ops.
> + * @int_cond: Variable used by the waitqueue.
> + * @queue: Waitqueue to wait for the current decode context finish.
> + * @pix_fmt: To store the V4L2 pixel format.
> + * @dec_fmt: To describe the decoding format supported by hardware platf=
orm.
> + * @is_cap_streamon: indicates if the current capture stream is on.
> + * @is_output_streamon: indicates if the current output stream is on.
> + * @dos_clk_en: indicates if dos clk is enabled.
> + * @pic_info: Pic information for curr decoder context. See struct dec_p=
ic_info.
> + * @curr_dec_type: Current decoder type. (CODEC_TYPE_H264, etc.)
> + * @codec_priv: Pointer to current decoder instance.
> + */
> +struct aml_vdec_ctx {
> +=09struct aml_vdec_dev *dev;
> +=09struct v4l2_fh fh;
> +=09struct v4l2_m2m_ctx *m2m_ctx;
> +=09struct v4l2_ctrl_handler ctrl_handler;
> +=09struct mutex v4l2_intf_lock;
> +
> +=09const struct aml_codec_ops *codec_ops;
> +=09int int_cond;
> +=09wait_queue_head_t queue;
> +=09struct v4l2_pix_format_mplane pix_fmt[2];
> +=09struct aml_video_fmt dec_fmt[2];
> +
> +=09bool is_cap_streamon;
> +=09bool is_output_streamon;
> +=09bool dos_clk_en;
> +=09bool curr_frm_err_flag;
> +
> +=09struct dec_pic_info pic_info;
> +=09u32 curr_dec_type;
> +=09void *codec_priv;
> +};
> +
> +static inline struct aml_vdec_ctx *fh_to_dec_ctx(struct file *file)
> +{
> +=09struct v4l2_fh *file_fh =3D file_to_v4l2_fh(file);
> +
> +=09return container_of(file_fh, struct aml_vdec_ctx, fh);
> +}
> +
> +static inline struct aml_vdec_ctx *ctrl_to_dec_ctx(struct v4l2_ctrl_hand=
ler *ctrl)
> +{
> +=09return container_of(ctrl, struct aml_vdec_ctx, ctrl_handler);
> +}
> +
> +#endif
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_hw.c b/drivers/=
media/platform/amlogic/vdec/aml_vdec_hw.c
> new file mode 100644
> index 000000000000..043f0bbf3251
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.c
> @@ -0,0 +1,570 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/of.h>
> +#include <linux/of_device.h>
> +#include <linux/of_platform.h>
> +#include <linux/of_address.h>
> +#include <linux/slab.h>
> +#include <linux/firmware.h>
> +#include <linux/iopoll.h>
> +
> +#include "aml_vdec_drv.h"
> +#include "aml_vdec_hw.h"
> +#include "aml_vdec_platform.h"
> +#include "aml_vdec_tee_fw.h"
> +
> +#define MHz     (1000000)
> +#define MC_SIZE (4096 * 16)
> +
> +static struct pm_pd_s vdec_domain_data[] =3D {
> +=09[VDEC] =3D {.name =3D "vdec", },
> +=09[HVDEC] =3D {.name =3D "hvdec", },
> +};
> +
> +u32 read_dos_reg(struct aml_vdec_hw *hw, u32 addr)
> +{
> +=09u32 ret_val;
> +
> +=09regmap_read(hw->map[DOS_BUS], addr, &ret_val);
> +
> +=09return ret_val;
> +}
> +
> +static void dos_reg_write_bits(struct aml_vdec_hw *hw, u32 reg, u32 val,=
 int start, int len)
> +{
> +=09u32 mask =3D (((1L << (len)) - 1) << (start));
> +
> +=09regmap_update_bits(hw->map[DOS_BUS], reg, mask, val);
> +}
> +
> +void dos_enable(struct aml_vdec_hw *hw)
> +{
> +=09dos_reg_write_bits(hw, DOS_GCLK_EN0, 0x3ff, 0, 10);
> +
> +=09regmap_write(hw->map[DOS_BUS], GCLK_EN, 0x3ff);
> +
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 31), 0);
> +}
> +
> +void aml_vdec_reset_core(struct aml_vdec_hw *hw)
> +{
> +=09unsigned int mask =3D 0;
> +
> +=09mask =3D (1 << 21);
> +
> +=09regmap_update_bits(hw->map[DMC_BUS], 0x0, mask, 0);
> +=09usleep_range(60, 70);
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0,
> +=09=09     (1 << 3) | (1 << 4) | (1 << 5) | (1 << 7) |
> +=09=09     (1 << 8) | (1 << 9));
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +=09regmap_update_bits(hw->map[DOS_BUS], VDEC_ASSIST_MMC_CTRL1, 1 << 3, 0=
);
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_MUX_CTRL, 1 << 31, 0=
);
> +=09regmap_write(hw->map[DOS_BUS], MDEC_EXTIF_CFG1, 0);
> +
> +=09regmap_update_bits(hw->map[DMC_BUS], 0x0, mask, mask);
> +}
> +
> +void aml_start_vdec_hw(struct aml_vdec_hw *hw)
> +{
> +=09u32 reg_read_val;
> +
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, (1 << 12) | (1 << 11));
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
> +
> +=09regmap_write(hw->map[DOS_BUS], MPSR, 0x0001);
> +}
> +
> +void aml_stop_vdec_hw(struct aml_vdec_hw *hw)
> +{
> +=09u32 reg_val =3D 0;
> +=09int ret;
> +
> +=09regmap_write(hw->map[DOS_BUS], MPSR, 0);
> +=09regmap_write(hw->map[DOS_BUS], CPSR, 0);
> +
> +=09ret =3D read_poll_timeout(read_dos_reg, reg_val,
> +=09=09=09=09!(reg_val & 0x8000),
> +=09=09=09=0910, 100000, true,
> +=09=09=09=09hw, IMEM_DMA_CTRL);
> +
> +=09ret =3D read_poll_timeout(read_dos_reg, reg_val,
> +=09=09=09=09!(reg_val & 0x8000),
> +=09=09=09=0910, 100000, true,
> +=09=09=09=09hw, LMEM_DMA_CTRL);
> +
> +=09ret =3D read_poll_timeout(read_dos_reg, reg_val,
> +=09=09=09=09!(reg_val & 0xfff),
> +=09=09=09=0910, 300000, true,
> +=09=09=09=09hw, WRRSP_LMEM);

Make a loop and break on success?

> +=09if (ret)
> +=09=09dev_err(hw->dev, "%s, ctrl %x, rsp %x, pc %x status %x,%x\n",
> +=09=09=09__func__, read_dos_reg(hw, LMEM_DMA_CTRL),
> +=09=09=09read_dos_reg(hw, WRRSP_LMEM), read_dos_reg(hw, MPC_E),
> +=09=09=09read_dos_reg(hw, AV_SCRATCH_J), read_dos_reg(hw, AV_SCRATCH_9))=
;
> +
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);

Looks like you sent tree time the same, why?

> +
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, (1 << 12) | (1 << 11));
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> +=09regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);

same.

> +}
> +
> +void aml_vdec_set_curr_ctx(struct aml_vdec_hw *hw, void *ctx)
> +{
> +=09mutex_lock(&hw->ctx_mutex);
> +=09hw->curr_ctx =3D ctx;
> +=09/* the frame context takes over the initialization claim */
> +=09if (ctx)
> +=09=09hw->init_ctx =3D NULL;
> +=09mutex_unlock(&hw->ctx_mutex);

Why?

> +}
> +
> +static int vdec_clock_gate_init(struct aml_vdec_hw *hw)
> +{
> +=09hw->gates[CLK_DOS].id =3D "dos";
> +=09hw->gates[CLK_VDEC].id =3D "vdec";
> +=09hw->gates[CLK_HVDEC].id =3D "hvdec";

Can this be some sort of platform data instead?

> +
> +=09return devm_clk_bulk_get(hw->dev, CLK_MAX, hw->gates);
> +}
> +
> +static struct clk_bulk_data *vdec_get_clk_by_name(struct aml_vdec_hw *hw=
,
> +=09=09=09=09=09=09  const char *name)
> +{
> +=09int i;
> +
> +=09for (i =3D 0; i < CLK_MAX; i++) {
> +=09=09if (!strcmp(name, hw->gates[i].id)) {
> +=09=09=09if (hw->gates[i].clk)
> +=09=09=09=09return &hw->gates[i];
> +=09=09}

Please chech, but devm_clk_bulk_get() does not change the array order, you
should be able to pick by index.

> +=09}
> +=09return NULL;
> +}
> +
> +static void pm_vdec_power_domain_release(struct aml_vdec_hw *hw)
> +{
> +=09int i;
> +=09const struct power_manager_s *pm =3D hw->pm;
> +=09struct pm_pd_s *pd =3D pm->pd_data;
> +
> +=09for (i =3D 0; i < VDEC_MAX; i++) {
> +=09=09if (!IS_ERR_OR_NULL(pd[i].link)) {
> +=09=09=09device_link_del(pd[i].link);
> +=09=09=09pd[i].link =3D NULL;
> +=09=09}
> +
> +=09=09if (!IS_ERR_OR_NULL(pd[i].dev)) {
> +=09=09=09dev_pm_domain_detach(pd[i].dev, true);
> +=09=09=09pd[i].dev =3D NULL;
> +=09=09}
> +=09}
> +}
> +
> +static int pm_vdec_power_domain_init(struct aml_vdec_hw *hw)
> +{
> +=09int i, err;
> +=09const struct power_manager_s *pm =3D hw->pm;
> +=09struct pm_pd_s *pd =3D pm->pd_data;
> +
> +=09mutex_init(&hw->pm_mutex);
> +
> +=09for (i =3D 0; i < VDEC_MAX; i++) {
> +=09=09pd[i].dev =3D dev_pm_domain_attach_by_name(hw->dev, pd[i].name);
> +=09=09if (IS_ERR_OR_NULL(pd[i].dev)) {
> +=09=09=09err =3D PTR_ERR(pd[i].dev);
> +=09=09=09dev_dbg(hw->dev, "Get %s failed, pm-domain: %d\n",
> +=09=09=09=09pd[i].name, err);
> +=09=09=09pd[i].dev =3D NULL;
> +=09=09=09continue;
> +=09=09}
> +
> +=09=09pd[i].link =3D device_link_add(hw->dev, pd[i].dev,
> +=09=09=09=09=09     DL_FLAG_PM_RUNTIME |
> +=09=09=09=09=09     DL_FLAG_STATELESS);
> +=09=09if (IS_ERR_OR_NULL(pd[i].link)) {
> +=09=09=09dev_err(hw->dev, "Adding %s device link failed!\n", pd[i].name)=
;
> +=09=09=09goto err_release_pm;
> +=09=09}
> +
> +=09=09dev_dbg(hw->dev, "power domain: name: %s, dev: %p, link: %p\n",
> +=09=09=09pd[i].name, pd[i].dev, pd[i].link);
> +=09}
> +
> +=09return 0;
> +err_release_pm:
> +=09pm_vdec_power_domain_release(hw);
> +=09return -ENODEV;
> +}
> +
> +static void dos_local_config(struct aml_vdec_hw *hw, bool is_on, int id)
> +{
> +=09if (is_on) {
> +=09=09usleep_range(20, 100);
> +
> +=09=09switch (id) {
> +=09=09case VDEC:
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0xfffffffc);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0);


dos_local_config() is the name of the function, but I'm guessing you are
performing a reset. Can you name your helper in a way someone can undertand=
 what
they are used for?

> +=09=09=09break;
> +=09=09case HVDEC:
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0xffffffff);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0);
> +=09=09=09break;
> +=09=09default:
> +=09=09=09dev_info(hw->dev, "%s on, not found id %d\n", __func__, id);
> +=09=09=09break;
> +=09=09}
> +=09} else {
> +=09=09switch (id) {
> +=09=09case VDEC:
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0xfffffffc);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0xffffffffUL);
> +=09=09=09break;
> +=09=09case HVDEC:
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0xffffffff);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0);
> +=09=09=09usleep_range(20, 100);
> +=09=09=09regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0xffffffffUL);
> +=09=09=09break;
> +=09=09default:
> +=09=09=09dev_info(hw->dev, "%s off, not found id %d\n", __func__, id);
> +=09=09=09break;
> +=09=09}
> +=09}
> +
> +=09dev_dbg(hw->dev, "%s end, id %d, is_on %d\n", __func__, id, is_on);
> +}
> +
> +static void pm_vdec_power_domain_power_on(struct aml_vdec_hw *hw, int id=
)
> +{
> +=09const struct power_manager_s *pm =3D hw->pm;
> +=09struct device *dev =3D pm->pd_data[id].dev;
> +=09struct clk_bulk_data *gate_node =3D NULL;
> +=09int ret =3D 0;
> +
> +=09if (id =3D=3D VDEC)
> +=09=09gate_node =3D vdec_get_clk_by_name(hw, "vdec");
> +=09else if (id =3D=3D HVDEC)
> +=09=09gate_node =3D vdec_get_clk_by_name(hw, "hvdec");
> +
> +=09if (gate_node) {
> +=09=09ret =3D clk_prepare_enable(gate_node->clk);
> +=09=09if (ret) {
> +=09=09=09dev_err(hw->dev, "failed to enable %s clock: %d\n",
> +=09=09=09=09gate_node->id, ret);
> +=09=09} else {
> +=09=09=09if (id =3D=3D VDEC) {
> +=09=09=09=09clk_set_rate(gate_node->clk, 499999992);

No, don't hardcode clock settings like this. Split the entire PM addition,
someone need to give a deep look into this specifically and I'm not an expe=
rt.
But something is strangely complicated in your implementation.

> +=09=09=09=09dev_dbg(hw->dev, "after set, vdec clock is %lu Hz\n",
> +=09=09=09=09=09clk_get_rate(gate_node->clk));
> +=09=09=09}
> +=09=09=09dev_dbg(hw->dev, "the %-15s clock on\n", gate_node->id);
> +=09=09}
> +=09} else {
> +=09=09dev_info(hw->dev, "clk %d, unreachable\n", id);
> +=09=09ret =3D -ENODEV;
> +=09}
> +
> +=09if (!ret && dev) {
> +=09=09ret =3D pm_runtime_resume_and_get(dev);
> +=09=09if (ret < 0)
> +=09=09=09dev_err(hw->dev, "failed to power on %s domain: %d\n",
> +=09=09=09=09pm->pd_data[id].name, ret);
> +=09=09else
> +=09=09=09dev_dbg(dev, "dev: %p link %p the %-15s power on\n",
> +=09=09=09=09dev, pm->pd_data[id].link, pm->pd_data[id].name);
> +=09}
> +
> +=09/*
> +=09 * Do not touch the DOS registers when the clock or the power
> +=09 * domain could not be enabled, the MMIO access would abort.
> +=09 */
> +=09if (!ret)
> +=09=09dos_local_config(hw, 1, id);
> +}
> +
> +static void pm_vdec_power_domain_power_off(struct aml_vdec_hw *hw, int i=
d)
> +{
> +=09const struct power_manager_s *pm =3D hw->pm;
> +=09struct device *dev =3D pm->pd_data[id].dev;
> +=09struct clk_bulk_data *gate_node =3D NULL;
> +
> +=09dos_local_config(hw, 0, id);
> +
> +=09if (dev) {
> +=09=09pm_runtime_put_sync(dev);
> +=09=09dev_dbg(dev, "dev: %p link %p the %-15s power off\n",
> +=09=09=09dev, pm->pd_data[id].link, pm->pd_data[id].name);
> +=09}
> +
> +=09if (id =3D=3D VDEC)
> +=09=09gate_node =3D vdec_get_clk_by_name(hw, "vdec");
> +=09else if (id =3D=3D HVDEC)
> +=09=09gate_node =3D vdec_get_clk_by_name(hw, "hvdec");
> +
> +=09if (gate_node) {
> +=09=09clk_disable_unprepare(gate_node->clk);
> +=09=09dev_dbg(hw->dev, "the %-15s clock off\n", gate_node->id);
> +=09} else {
> +=09=09dev_info(hw->dev, "clk %d, unreachable\n", id);
> +=09}
> +}
> +
> +static void vdec_poweron(struct aml_vdec_hw *hw, enum vdec_type_e core)
> +{
> +=09if (core >=3D VDEC_MAX)
> +=09=09return;
> +
> +=09mutex_lock(&hw->pm_mutex);
> +=09if (!hw->pm->pd_data[core].dev)
> +=09=09goto out;
> +
> +=09hw->pm->pd_data[core].ref_count++;
> +=09if (hw->pm->pd_data[core].ref_count > 1)
> +=09=09goto out;
> +
> +=09hw->pm->power_on(hw, core);
> +
> +out:
> +=09mutex_unlock(&hw->pm_mutex);
> +}
> +
> +static void vdec_poweroff(struct aml_vdec_hw *hw, enum vdec_type_e core)
> +{
> +=09if (core >=3D VDEC_MAX)
> +=09=09return;
> +
> +=09mutex_lock(&hw->pm_mutex);
> +=09if (hw->pm->pd_data[core].ref_count =3D=3D 0)
> +=09=09goto out;
> +
> +=09hw->pm->pd_data[core].ref_count--;
> +=09if (hw->pm->pd_data[core].ref_count > 0)
> +=09=09goto out;
> +
> +=09hw->pm->power_off(hw, core);
> +
> +out:
> +=09mutex_unlock(&hw->pm_mutex);
> +}
> +
> +int vdec_enable(struct aml_vdec_hw *hw)
> +{
> +=09vdec_poweron(hw, VDEC);
> +
> +=09return 0;
> +}
> +
> +int vdec_disable(struct aml_vdec_hw *hw)
> +{
> +=09vdec_poweroff(hw, VDEC);
> +
> +=09return 0;
> +}
> +
> +static const struct power_manager_s pm[] =3D {
> +=09[AML_PM_PD] =3D {
> +=09=09.pd_data    =3D vdec_domain_data,
> +=09=09.init        =3D pm_vdec_power_domain_init,
> +=09=09.release    =3D pm_vdec_power_domain_release,
> +=09=09.power_on    =3D pm_vdec_power_domain_power_on,
> +=09=09.power_off    =3D pm_vdec_power_domain_power_off,
> +=09},
> +};
> +
> +static irqreturn_t vdec_irq_handler(int irq, void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +=09struct aml_vdec_hw *hw =3D dev->dec_hw;
> +=09irqreturn_t ret =3D IRQ_NONE;
> +
> +=09if (hw->hw_ops.irq_handler)
> +=09=09ret =3D hw->hw_ops.irq_handler(irq, priv);
> +
> +=09return ret;
> +}
> +
> +static irqreturn_t vdec_threaded_isr_handler(int irq, void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +=09struct aml_vdec_hw *hw =3D dev->dec_hw;
> +=09irqreturn_t ret =3D IRQ_HANDLED;
> +
> +=09mutex_lock(&hw->ctx_mutex);
> +=09if (hw->hw_ops.irq_threaded_func && hw->curr_ctx)
> +=09=09ret =3D hw->hw_ops.irq_threaded_func(irq, priv);
> +=09mutex_unlock(&hw->ctx_mutex);
> +
> +=09return ret;
> +}
> +
> +struct aml_vdec_hw *vdec_get_hw(void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +
> +=09return dev->dec_hw;
> +}
> +
> +static const struct regmap_config dos_regmap_conf =3D {

This is a pretty simple layout, any rationale for the regmap? When you do b=
ig
patches, you loose the ability to document your choices in the commit messa=
ge.

> +=09.reg_bits =3D 32,
> +=09.val_bits =3D 32,
> +=09.reg_stride =3D 4,
> +=09.max_register =3D 0x10000,
> +=09.use_raw_spinlock =3D true,
> +};
> +
> +static const struct regmap_config dmc_regmap_conf =3D {
> +=09.reg_bits =3D 32,
> +=09.val_bits =3D 32,
> +=09.reg_stride =3D 4,
> +=09.max_register =3D 0x20,
> +};
> +
> +int dev_request_hw_resources(void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +=09struct aml_vdec_hw *hw;
> +=09struct platform_device *pdev;
> +=09struct device_node *sm_np;
> +=09void __iomem *reg_base[MAX_REG_BUS];
> +=09struct resource res;
> +=09int i;
> +=09int ret =3D -1;

Christmas tree when possible, apply everywhere.

> +
> +=09if (!dev || !dev->dec_hw)
> +=09=09return -1;

Sounds like a programming error, in that case either very bad, BUG_ON, or b=
ad,
WARN_ON please.

> +
> +=09pdev =3D dev->plat_dev;
> +=09hw =3D dev->dec_hw;
> +=09hw->dev =3D &pdev->dev;
> +=09mutex_init(&hw->ctx_mutex);
> +
> +=09hw->dec_irq =3D platform_get_irq(pdev, IRQ_VDEC);

I think there is a devm variant, otherwise you just leak it and have to hav=
e
cleanup gotos.

> +=09if (hw->dec_irq < 0) {
> +=09=09dev_err(&pdev->dev, "get irq failed\n");
> +=09=09return hw->dec_irq;
> +=09}
> +=09ret =3D devm_request_threaded_irq(&pdev->dev, hw->dec_irq, vdec_irq_h=
andler,
> +=09=09=09=09=09vdec_threaded_isr_handler, IRQF_ONESHOT,
> +=09=09=09=09=09"vdec", dev);
> +=09if (ret) {
> +=09=09dev_err(&pdev->dev, "failed to install irq %d (%d)",
> +=09=09=09hw->dec_irq, ret);
> +=09=09return -1;
> +=09}
> +
> +=09for (i =3D 0; i < MAX_REG_BUS; i++) {
> +=09=09if (of_address_to_resource(pdev->dev.of_node, i, &res)) {
> +=09=09=09dev_err(&pdev->dev, "of_address_to_resource %d failed\n", i);
> +=09=09=09return -EINVAL;
> +=09=09}
> +=09=09reg_base[i] =3D devm_ioremap_resource(&pdev->dev, &res);
> +
> +=09=09if (IS_ERR(reg_base[i]))
> +=09=09=09return PTR_ERR(reg_base[i]);
> +
> +=09=09if (i =3D=3D DOS_BUS) {
> +=09=09=09hw->map[i] =3D devm_regmap_init_mmio(&pdev->dev, reg_base[i],
> +=09=09=09=09=09=09=09   &dos_regmap_conf);
> +=09=09} else if (i =3D=3D DMC_BUS) {
> +=09=09=09hw->map[i] =3D devm_regmap_init_mmio(&pdev->dev, reg_base[i],
> +=09=09=09=09=09=09=09   &dmc_regmap_conf);
> +=09=09}
> +
> +=09=09if (IS_ERR(hw->map[i]))
> +=09=09=09return PTR_ERR(hw->map[i]);
> +
> +=09=09dev_dbg(&pdev->dev, "%s, res start %llx, end %llx, iomap: %p\n",
> +=09=09=09__func__, (unsigned long long)res.start,
> +=09=09=09(unsigned long long)res.end, reg_base[i]);
> +=09}
> +=09hw->canvas =3D meson_canvas_get(&pdev->dev);

Was about to comment on missing put, but there its not ref-counted, please =
make
sure the lifetime is correct, its an unsafe piece of driver lib here.

> +=09if (IS_ERR_OR_NULL(hw->canvas))
> +=09=09return PTR_ERR(hw->canvas);
> +
> +=09sm_np =3D of_parse_phandle(pdev->dev.of_node, "amlogic,secure-monitor=
", 0);
> +=09if (!sm_np)
> +=09=09return -ENODEV;
> +
> +=09hw->sec_fw =3D meson_sm_get(sm_np);
> +=09of_node_put(sm_np);
> +=09if (IS_ERR(hw->sec_fw))
> +=09=09return PTR_ERR(hw->sec_fw);
> +
> +=09hw->pm =3D &pm[dev->pvdec_data->power_type];
> +=09if (hw->pm->init) {
> +=09=09ret =3D hw->pm->init(hw);
> +=09=09if (ret < 0) {
> +=09=09=09dev_err(&pdev->dev, "power mgr init failed!\n");
> +=09=09=09return ret;
> +=09=09}
> +=09}
> +
> +=09ret =3D vdec_clock_gate_init(hw);
> +=09if (ret) {
> +=09=09dev_err(&pdev->dev, "clk bulk init failed!\n");
> +=09=09goto err_init;
> +=09}
> +
> +=09ret =3D aml_tee_fw_preload(hw);
> +=09if (ret)
> +=09=09goto err_init;
> +
> +=09dev_dbg(&pdev->dev, "##Amlogic hw resource init OK##\n");
> +
> +=09return 0;
> +
> +err_init:
> +=09/* undo the power domain attach done by hw->pm->init() above */
> +=09if (hw->pm->release)
> +=09=09hw->pm->release(hw);
> +=09return ret;
> +}
> +
> +void dev_destroy_hw_resources(void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +=09struct aml_vdec_hw *hw;
> +
> +=09if (!dev || !dev->dec_hw)
> +=09=09return;
> +
> +=09hw =3D dev->dec_hw;
> +
> +=09if (hw->pm->release)
> +=09=09hw->pm->release(hw);
> +
> +=09dev_dbg(hw->dev, "##Amlogic hw resource release OK##\n");

There is no comment, so I don't have a lot of context at this point, but ar=
en't
you leaking everything here? Should a destroy be symmetrical with the reque=
st
function? This this function guaranteed to be called if the above failed? P=
lease
document a bit, I have no crystal ball.

> +}
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_hw.h b/drivers/=
media/platform/amlogic/vdec/aml_vdec_hw.h
> new file mode 100644
> index 000000000000..b7b585af72a7
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.h
> @@ -0,0 +1,161 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#ifndef _AML_VDEC_HW_H_
> +#define _AML_VDEC_HW_H_
> +
> +#include <linux/module.h>
> +#include <linux/clk.h>
> +#include <linux/platform_device.h>
> +#include <linux/of.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/delay.h>
> +#include <linux/regmap.h>
> +#include <linux/interrupt.h>
> +#include <linux/soc/amlogic/meson-canvas.h>
> +#include <linux/firmware/meson/meson_sm.h>
> +#include "reg_defines.h"
> +
> +#define VDEC_FIFO_ALIGN     8
> +#define VLD_PADDING_SIZE    1024
> +
> +/**
> + * struct aml_vdec_hw_ops - codec mode specific operations for hw
> + * @irq_handler: mandatory call when the ISR triggers
> + * @irq_threaded_func: mandatory call for the threaded ISR
> + * @canvas_alloc: Alloc canvas for curr frame
> + * @canvas_free: Release canvas.
> + * @config_canvas: Config for curr frame, such as w/h, Y/UV start addr e=
tc.
> + */
> +struct aml_vdec_hw_ops {
> +=09irqreturn_t (*irq_handler)(int irq, void *priv);
> +=09irqreturn_t (*irq_threaded_func)(int irq, void *priv);
> +=09int (*canvas_alloc)(u8 *canvas_index);
> +=09void (*canvas_free)(u8 canvas_index);
> +=09void (*config_canvas)(u8 canvas_index,
> +=09=09=09      ulong addr, u32 width, u32 height,
> +=09=09=09      u32 wrap, u32 blkmode, u32 endian);
> +};
> +
> +/**
> + * enum vdec_type_e - Type of decoder hardware.
> + */
> +enum vdec_type_e {
> +=09VDEC =3D 0,
> +=09HVDEC,
> +=09VDEC_MAX,
> +};
> +
> +/**
> + * enum vdec_irq_num - Definition of the irq.
> + */
> +enum vdec_irq_num {
> +=09IRQ_HVDEC =3D 0,
> +=09IRQ_VDEC,
> +=09IRQ_2,
> +=09IRQ_MAX,
> +};
> +
> +/**
> + * enum vdec_type_e - Type of decoder clock.
> + */
> +enum clk_type_e {
> +=09CLK_DOS =3D 0,
> +=09CLK_VDEC,
> +=09CLK_HVDEC,
> +=09CLK_MAX,
> +};
> +
> +/**
> + * enum aml_power_type_e - Type of decoder power.
> + */
> +enum aml_power_type_e {
> +=09AML_PM_PD =3D 0,
> +};
> +
> +/**
> + * enum mm_bus_e - Type of decoder hardware bus.
> + */
> +enum mm_bus_e {
> +=09DOS_BUS =3D 0,
> +=09DMC_BUS,
> +=09MAX_REG_BUS
> +};
> +
> +/**
> + * struct pm_pd_s - power domain definition
> + * @name: Power domain name.
> + * @dev: Pointer to device structure.
> + * @mutex: Pointer to device_link structure.
> + * @ref_count: Curr power domain instance ref count.
> + */
> +struct pm_pd_s {
> +=09u8 *name;
> +=09struct device *dev;
> +=09struct device_link *link;
> +=09int ref_count;
> +};
> +
> +/**
> + * struct aml_vdec_hw - decoder hardware resources definition
> + * @pdev: Pointer to struct platform_device.
> + * @dev: Pointer to struct device.
> + * @regs: Reg base for dos/dmc hardware.
> + * @pm_mutex: Mutex for pm->pd_data.
> + * @pm: Pointer to struct power_manager_s.
> + * @hw_ops: Hardware resource operation functions. See struct aml_vdec_h=
w_ops.
> + * @gates: Clk instance used by curr decoder context.
> + * @dec_irq: Irq registered.
> + * @curr_ctx: Pointer to curr decoder context.
> + * @init_ctx: Instance initializing the hardware before its first frame.
> + * @ctx_mutex: Mutex for curr_ctx, to protect the curr_ctx in threaded_i=
rq and
> + *  device_run.
> + */
> +struct aml_vdec_hw {
> +=09struct platform_device *pdev;
> +=09struct device *dev;
> +=09struct regmap *map[MAX_REG_BUS];
> +=09struct mutex pm_mutex;
> +=09struct meson_canvas *canvas;
> +=09struct meson_sm_firmware *sec_fw;
> +=09const struct power_manager_s *pm;
> +=09struct aml_vdec_hw_ops hw_ops;
> +=09struct clk_bulk_data gates[CLK_MAX];
> +=09int dec_irq;
> +=09void *curr_ctx;
> +=09void *init_ctx;
> +=09struct mutex ctx_mutex;
> +};
> +
> +/**
> + * struct power_manager_s - Power manager & opertion function
> + * @pd_data: Pointer to struct pm_pd_s
> + * @init: Power manager init.
> + * @release: Power manager release.
> + * @power_on: Power on for decoder hw.
> + * @power_off: Power off for decoder hw.
> + */
> +struct power_manager_s {
> +=09struct pm_pd_s *pd_data;
> +=09int (*init)(struct aml_vdec_hw *hw);
> +=09void (*release)(struct aml_vdec_hw *hw);
> +=09void (*power_on)(struct aml_vdec_hw *hw, int id);
> +=09void (*power_off)(struct aml_vdec_hw *hw, int id);
> +};
> +
> +int dev_request_hw_resources(void *priv);
> +void dev_destroy_hw_resources(void *priv);
> +struct aml_vdec_hw *vdec_get_hw(void *priv);
> +u32 read_dos_reg(struct aml_vdec_hw *hw, u32 reg_addr);
> +int vdec_enable(struct aml_vdec_hw *hw);
> +int vdec_disable(struct aml_vdec_hw *hw);
> +void dos_enable(struct aml_vdec_hw *hw);
> +void aml_start_vdec_hw(struct aml_vdec_hw *hw);
> +void aml_stop_vdec_hw(struct aml_vdec_hw *hw);
> +void aml_vdec_reset_core(struct aml_vdec_hw *hw);
> +void aml_vdec_set_curr_ctx(struct aml_vdec_hw *hw, void *ctx);
> +
> +#endif
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_platform.c b/dr=
ivers/media/platform/amlogic/vdec/aml_vdec_platform.c
> new file mode 100644
> index 000000000000..60d20efb1d74
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.c
> @@ -0,0 +1,81 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#include "aml_vdec_platform.h"
> +#include "aml_vdec_hw.h"
> +#include "h264.h"
> +
> +static struct aml_video_fmt aml_s4_video_formats[] =3D {
> +=09{
> +=09=09.name =3D "H.264",
> +=09=09.fourcc =3D V4L2_PIX_FMT_H264_SLICE,
> +=09=09.type =3D AML_FMT_DEC,
> +=09=09.align =3D 64,
> +=09=09.is_10_bit_support =3D 0,
> +=09=09.codec_type =3D CODEC_TYPE_H264,
> +=09=09.num_planes =3D 1,
> +=09=09.stepwise =3D {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
> +=09=09=09AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},

Use ".var =3D " notation, so we know what you are setting , see other drive=
rs.

> +=09},
> +=09{
> +=09=09.name =3D "NV21M",
> +=09=09.fourcc =3D V4L2_PIX_FMT_NV21M,
> +=09=09.type =3D AML_FMT_FRAME,
> +=09=09.align =3D 64,
> +=09=09.codec_type =3D CODEC_TYPE_FRAME,
> +=09=09.num_planes =3D 2,
> +=09=09.stepwise =3D {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
> +=09=09=09AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
> +=09},
> +=09{
> +=09=09.name =3D "NV21",
> +=09=09.fourcc =3D V4L2_PIX_FMT_NV21,
> +=09=09.type =3D AML_FMT_FRAME,
> +=09=09.align =3D 64,
> +=09=09.codec_type =3D CODEC_TYPE_FRAME,
> +=09=09.num_planes =3D 1,
> +=09=09.stepwise =3D {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
> +=09=09=09AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
> +=09},
> +=09{
> +=09=09.name =3D "NV12M",
> +=09=09.fourcc =3D V4L2_PIX_FMT_NV12M,
> +=09=09.type =3D AML_FMT_FRAME,
> +=09=09.align =3D 64,
> +=09=09.codec_type =3D CODEC_TYPE_FRAME,
> +=09=09.num_planes =3D 2,
> +=09=09.stepwise =3D {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
> +=09=09=09AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
> +
> +=09},
> +=09{
> +=09=09.name =3D "NV12",
> +=09=09.fourcc =3D V4L2_PIX_FMT_NV12,
> +=09=09.type =3D AML_FMT_FRAME,
> +=09=09.align =3D 64,
> +=09=09.codec_type =3D CODEC_TYPE_FRAME,
> +=09=09.num_planes =3D 1,
> +=09=09.stepwise =3D {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
> +=09=09=09AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
> +=09},
> +};
> +
> +const struct aml_codec_ops aml_S4_dec_ops[] =3D {
> +=09[CODEC_TYPE_H264] =3D {
> +=09=09.init =3D aml_h264_init,
> +=09=09.exit =3D aml_h264_exit,
> +=09=09.run =3D aml_h264_dec_run,
> +=09},
> +};
> +
> +const struct aml_dev_platform_data aml_vdec_s4_pdata =3D {
> +=09.codec_ops =3D aml_S4_dec_ops,
> +=09.dec_fmt =3D aml_s4_video_formats,
> +=09.num_fmts =3D ARRAY_SIZE(aml_s4_video_formats),
> +=09.power_type =3D AML_PM_PD,
> +=09.req_hw_resource =3D dev_request_hw_resources,
> +=09.destroy_hw_resource =3D dev_destroy_hw_resources,
> +};
> +
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_platform.h b/dr=
ivers/media/platform/amlogic/vdec/aml_vdec_platform.h
> new file mode 100644
> index 000000000000..a167abfe7b51
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.h
> @@ -0,0 +1,46 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#ifndef AML_VDEC_PLATFORM_H_
> +#define AML_VDEC_PLATFORM_H_
> +
> +#include <linux/videodev2.h>
> +#include "aml_vdec_drv.h"
> +
> +/**
> + * struct aml_codec_ops - codec mode specific operations
> + * @init: Used for decoder initialization.
> + * @exit: If needed, can be used to undo the .init phase.
> + * @run: Start a single decoding job. Called from atomic context.
> + * Caller should ensure that a pair of buffers is ready and the
> + * hardware is powered on and clk is enabled. Returns zero if OK,
> + * a negative value in error cases.
> + */
> +struct aml_codec_ops {
> +=09int (*init)(void *priv);
> +=09void (*exit)(void *priv);
> +=09int (*run)(void *priv);
> +};
> +
> +/**
> + * struct aml_dev_platform_data - compatible data for each chip.
> + * @dec_fmt: Support dec format.
> + * @codec_ops: Codec operation function.
> + * @req_hw_resource: Operation function to request the hardware resource=
.
> + * @destroy_hw_resource: Operation function to release the hardware reso=
urce.
> + * @power_type: Type of power that the current chip need. See aml_power_=
type_e.
> + */
> +struct aml_dev_platform_data {
> +=09const struct aml_codec_ops *codec_ops;
> +=09const struct aml_video_fmt *dec_fmt;
> +=09int num_fmts;
> +=09int (*req_hw_resource)(void *priv);
> +=09void (*destroy_hw_resource)(void *priv);
> +=09int power_type;
> +};
> +
> +extern const struct aml_dev_platform_data aml_vdec_s4_pdata;
> +
> +#endif
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c b/driv=
ers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c
> new file mode 100644
> index 000000000000..9af9eae88fb8
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c
> @@ -0,0 +1,249 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +#include <linux/tee_drv.h>
> +#include <linux/firmware.h>

To be sane, put that TEE/Fimrware loading in its own patch.

> +
> +#include "aml_vdec_tee_fw.h"
> +#include "aml_vdec_drv.h"
> +
> +#define VIDEO_DEC_H264_MULTI=0915
> +
> +#define CORE_VDEC_LEGENCY=090
> +
> +#define FIRMWARE_PATH=09=09"video_ucode.bin"
> +#define ONCE_SENT_SIZE=09=09(1024 * 128)
> +#define UCODE_HEADER_SIZE=09(1024 * 32)
> +
> +#define TEEC_SUCCESS=09=090x0
> +#define TEEC_ERROR_BUSY=090xffff000d
> +#define FIRMWARE_CMD_PROCESS=090
> +
> +#define TEE_SMC_FUNCID_LOAD_VIDEO_FW=0915
> +#define TEE_SMC_LOAD_VIDEO_FW \
> +=09ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL, ARM_SMCCC_SMC_32, \
> +=09=09=09ARM_SMCCC_OWNER_TRUSTED_OS, TEE_SMC_FUNCID_LOAD_VIDEO_FW)
> +
> +#define PTA_LOAD_FW UUID_INIT(0x526fc4fc, 0x7ee6, 0x4a12, \
> +=09=09=090x96, 0xe3, 0x83, 0xda, 0x95, 0x65, 0xbc, 0xe8)
> +
> +#define TEE_PARAM_NUM=094
> +
> +static struct aml_tee_fw firmware[] =3D {
> +=09[CODEC_TYPE_H264] =3D {
> +=09=09.fw_format =3D VIDEO_DEC_H264_MULTI,
> +=09=09.core =3D CORE_VDEC_LEGENCY,
> +=09=09.is_swap =3D 1,
> +=09},
> +};
> +
> +static int optee_ctx_match(struct tee_ioctl_version_data *ver, const voi=
d *data)
> +{
> +=09return (ver->impl_id =3D=3D TEE_IMPL_ID_OPTEE);
> +}
> +
> +static void prepare_tee_grgs(size_t firmware_size, struct tee_param *par=
am0,
> +=09=09=09     struct tee_param *param1)
> +{
> +=09memset(param0, 0, TEE_PARAM_NUM * sizeof(*param0));
> +=09memset(param1, 0, TEE_PARAM_NUM * sizeof(*param1));
> +
> +=09param0[0].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
> +=09param0[0].u.value.a =3D firmware_size;
> +
> +=09param0[1].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
> +
> +=09param0[2].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
> +=09param0[3].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
> +
> +=09param1[0].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
> +=09param1[0].u.memref.size =3D firmware_size;
> +
> +=09param1[1].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
> +=09param1[2].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
> +=09param1[3].attr =3D TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
> +}
> +
> +static int tee_pta_invoke_cmd(struct aml_vdec_hw *hw, struct tee_context=
 *ctx,
> +=09=09=09      uuid_t uuid, u32 cmd, void *firmware_data,
> +=09=09=09      struct tee_param *param_init,
> +=09=09=09      struct tee_param *param_invoke)
> +{
> +=09int ret =3D 0;
> +=09struct tee_ioctl_open_session_arg sess_arg =3D { 0 };
> +=09struct tee_ioctl_invoke_arg inv_arg =3D { 0 };
> +=09u32 sent_size =3D 0;
> +=09u32 fw_size =3D 0;
> +=09struct tee_shm *shm =3D NULL;
> +=09void *shm_va =3D NULL;
> +
> +=09fw_size =3D param_invoke[0].u.memref.size;
> +
> +=09shm =3D tee_shm_alloc_kernel_buf(ctx, ONCE_SENT_SIZE);
> +=09if (IS_ERR(shm)) {
> +=09=09dev_info(hw->dev, "Failed to allocate shared memory size %d\n",
> +=09=09=09 ONCE_SENT_SIZE);
> +=09=09ret =3D PTR_ERR(shm);
> +=09=09goto out;
> +=09}
> +
> +=09shm_va =3D tee_shm_get_va(shm, 0);
> +=09if (IS_ERR(shm_va)) {
> +=09=09dev_info(hw->dev, "Failed to get VA for shared memory\n");
> +=09=09ret =3D PTR_ERR(shm_va);
> +=09=09goto free_shm;
> +=09}
> +
> +=09/* Open session */
> +=09memcpy(sess_arg.uuid, uuid.b, TEE_IOCTL_UUID_LEN);
> +=09sess_arg.clnt_login =3D TEE_IOCTL_LOGIN_PUBLIC;
> +=09sess_arg.num_params =3D TEE_PARAM_NUM;
> +=09ret =3D tee_client_open_session(ctx, &sess_arg, param_init);
> +=09if (ret < 0 || sess_arg.ret !=3D TEEC_SUCCESS) {
> +=09=09dev_info(hw->dev,
> +=09=09=09 "%s open session failed, cmd =3D %u, ret =3D %d, res =3D 0x%x,=
 origin =3D 0x%x\n",
> +=09=09=09 __func__, cmd, ret, sess_arg.ret, sess_arg.ret_origin);
> +=09=09if (!ret)
> +=09=09=09ret =3D sess_arg.ret;
> +=09=09goto free_shm;
> +=09}
> +
> +=09inv_arg.func =3D cmd;
> +=09inv_arg.session =3D sess_arg.session;
> +=09inv_arg.num_params =3D TEE_PARAM_NUM;
> +
> +=09while (sent_size < fw_size) {
> +=09=09memset(shm_va, 0, ONCE_SENT_SIZE);
> +=09=09if (fw_size - sent_size > ONCE_SENT_SIZE) {
> +=09=09=09memcpy(shm_va, (firmware_data + sent_size),
> +=09=09=09       ONCE_SENT_SIZE);
> +=09=09=09param_invoke[0].u.memref.size =3D ONCE_SENT_SIZE;
> +=09=09} else {
> +=09=09=09memcpy(shm_va, (firmware_data + sent_size),
> +=09=09=09       fw_size - sent_size);
> +=09=09=09param_invoke[0].u.memref.size =3D (fw_size - sent_size);
> +=09=09}
> +=09=09param_invoke[0].u.memref.shm =3D shm;
> +=09=09ret =3D tee_client_invoke_func(ctx, &inv_arg, param_invoke);
> +=09=09if (ret < 0 || (inv_arg.ret !=3D TEEC_SUCCESS && inv_arg.ret !=3D =
TEEC_ERROR_BUSY)) {
> +=09=09=09dev_info(hw->dev,
> +=09=09=09=09 "%s invoke func failed, cmd =3D %u, ret=3D %d, res =3D 0x%x=
, origin =3D 0x%x\n",
> +=09=09=09=09 __func__, cmd, ret, inv_arg.ret,
> +=09=09=09=09 inv_arg.ret_origin);
> +=09=09=09if (!ret)
> +=09=09=09=09ret =3D inv_arg.ret;
> +=09=09=09goto close_session;
> +=09=09}
> +=09=09sent_size +=3D param_invoke[0].u.memref.size;
> +=09}
> +close_session:
> +=09tee_client_close_session(ctx, sess_arg.session);
> +free_shm:
> +=09tee_shm_free(shm);
> +out:
> +=09return ret;
> +}
> +
> +int load_firmware(struct aml_vdec_hw *hw, u32 type)
> +{
> +=09int ret =3D -1;
> +=09struct aml_tee_fw *video_fw;
> +
> +=09if (type >=3D CODEC_TYPE_FRAME) {
> +=09=09dev_info(hw->dev, "codec type %d invalid\n", type);
> +=09=09return ret;
> +=09}
> +=09video_fw =3D &firmware[type];
> +
> +=09meson_sm_call(hw->sec_fw, SM_LOAD_VIDEO_FW, &ret,
> +=09=09      video_fw->fw_format, video_fw->core,
> +=09=09      video_fw->is_swap, 0, 0);
> +=09if (ret < 0)
> +=09=09dev_err(hw->dev, "loading fw type %d core %d, ret %x\n",
> +=09=09=09video_fw->fw_format, video_fw->core, ret);
> +
> +=09return ret;
> +}
> +
> +static int get_firmware(struct device *dev, const char *path,
> +=09=09=09void **data, size_t *size)
> +{
> +=09const struct firmware *fw =3D NULL;
> +=09int ret;
> +=09void *buf;
> +
> +=09ret =3D request_firmware(&fw, path, dev);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09if (fw->size <=3D UCODE_HEADER_SIZE) {
> +=09=09release_firmware(fw);
> +=09=09return -EINVAL;
> +=09}
> +
> +=09/* get rid of the first 32K bytes plaintext */
> +=09*size =3D fw->size - UCODE_HEADER_SIZE;
> +=09buf =3D kvzalloc(*size, GFP_KERNEL);
> +=09if (!buf) {
> +=09=09release_firmware(fw);
> +=09=09return -ENOMEM;
> +=09}
> +
> +=09memcpy(buf, fw->data + UCODE_HEADER_SIZE, *size);
> +=09release_firmware(fw);
> +
> +=09*data =3D buf;
> +
> +=09return 0;
> +}
> +
> +static int pass_firmware_to_tee(struct aml_vdec_hw *hw)
> +{
> +=09int ret;
> +=09struct tee_context *ctx =3D NULL;
> +=09uuid_t uuid =3D PTA_LOAD_FW;
> +=09struct tee_param param_init[TEE_PARAM_NUM];
> +=09struct tee_param param_invoke[TEE_PARAM_NUM];
> +=09void *firmware_data;
> +=09size_t firmware_size;
> +
> +=09ret =3D get_firmware(hw->dev, FIRMWARE_PATH,
> +=09=09=09   &firmware_data, &firmware_size);
> +=09if (ret) {
> +=09=09dev_info(hw->dev, "Failed get firmware %s from FS\n",
> +=09=09=09 FIRMWARE_PATH);
> +=09=09return ret;
> +=09}
> +
> +=09ctx =3D tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
> +=09if (IS_ERR(ctx)) {
> +=09=09dev_info(hw->dev, "Failed to open TEE context\n");
> +=09=09ret =3D PTR_ERR(ctx);
> +=09=09goto free_firmware;
> +=09}
> +
> +=09prepare_tee_grgs(firmware_size, param_init, param_invoke);
> +
> +=09ret =3D tee_pta_invoke_cmd(hw, ctx, uuid, FIRMWARE_CMD_PROCESS,
> +=09=09=09=09 firmware_data, param_init, param_invoke);
> +=09if (ret)
> +=09=09dev_info(hw->dev, "TEE firmware processing failed, ret =3D %d\n",
> +=09=09=09 ret);
> +
> +=09tee_client_close_context(ctx);
> +free_firmware:
> +=09kvfree(firmware_data);
> +=09return ret;
> +}
> +
> +int aml_tee_fw_preload(struct aml_vdec_hw *hw)
> +{
> +=09int ret;
> +
> +=09ret =3D pass_firmware_to_tee(hw);
> +=09if (ret)
> +=09=09dev_err(hw->dev, "Failed to preload firmware via TEE\n");
> +
> +=09return ret;
> +}
> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h b/driv=
ers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h
> new file mode 100644
> index 000000000000..04b47e8f8654
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#ifndef AML_VDEC_TEE_FW_H_
> +#define AML_VDEC_TEE_FW_H_
> +
> +#include "aml_vdec_hw.h"
> +
> +/**
> + * struct aml_tee_fw - specify the firmware format for each dec type
> + * @fw_format: Specify firmware format for current decoder.
> + * @core: Specify which hardware core is needed.
> + * @is_swap: Specify if the swap memory is needed.
> + */
> +struct aml_tee_fw {
> +=09u32 fw_format;
> +=09u32 core;
> +=09u32 is_swap;
> +};
> +
> +int aml_tee_fw_preload(struct aml_vdec_hw *hw);
> +int load_firmware(struct aml_vdec_hw *hw, u32 type);
> +
> +#endif
> +
> diff --git a/drivers/media/platform/amlogic/vdec/h264.c b/drivers/media/p=
latform/amlogic/vdec/h264.c
> new file mode 100644
> index 000000000000..7ec7af73d44c
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/h264.c
> @@ -0,0 +1,2209 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#include <media/v4l2-h264.h>
> +#include <linux/vmalloc.h>
> +#include <linux/overflow.h>
> +#include "aml_vdec.h"
> +#include "aml_vdec_hw.h"
> +#include "h264.h"
> +
> +#define INVALID_POC 0xffffffff
> +
> +#define H264_SLICE_HEADER_DONE=09=090x1
> +#define H264_SLICE_DATA_DONE=09=090x2
> +
> +#define H264_MAX_COL_BUF=09=09=0932
> +#define H264_MAX_CANVAS_POS=09=09=0926
> +
> +#define DECODER_TIMEOUT_MS=09=09=09500
> +
> +#define COL_BUFFER_MARGIN=09=09=092
> +#define COL_SIZE_FOR_ONE_MB=09=09=0996
> +
> +struct vdec_h264_stateless_ctrl_ref {
> +=09const struct v4l2_ctrl_h264_decode_params *decode;
> +=09const struct v4l2_ctrl_h264_scaling_matrix *scaling;
> +=09const struct v4l2_ctrl_h264_sps *sps;
> +=09const struct v4l2_ctrl_h264_pps *pps;
> +};
> +
> +enum SliceType {
> +=09P_SLICE =3D 0,
> +=09B_SLICE =3D 1,
> +=09I_SLICE =3D 2,
> +=09SP_SLICE =3D 3,
> +=09SI_SLICE =3D 4,
> +=09MAX_SLICE_TYPES =3D 5
> +};
> +
> +#define I_Slice                               2
> +#define P_Slice                               5
> +#define B_Slice                               6
> +#define P_Slice_0                             0
> +#define B_Slice_1                             1
> +#define I_Slice_7                             7
> +
> +/* Used by firmware */

Mind making a dedicated firmware interface header and using a namspec for
clarity?

> +union param {
> +=09struct {
> +=09=09unsigned short data[RPM_END - RPM_BEGIN];
> +=09} l;
> +=09struct {
> +=09=09unsigned short dump[DPB_OFFSET];
> +=09=09unsigned short dpb_base[FRAME_IN_DPB << 3];
> +
> +=09=09unsigned short dpb_max_buffer_frame;
> +=09=09unsigned short actual_dpb_size;
> +
> +=09=09unsigned short colocated_buf_status;
> +
> +=09=09unsigned short num_forward_short_term_reference_pic;
> +=09=09unsigned short num_short_term_reference_pic;
> +=09=09unsigned short num_reference_pic;
> +
> +=09=09unsigned short current_dpb_index;
> +=09=09unsigned short current_decoded_frame_num;
> +=09=09unsigned short current_reference_frame_num;
> +
> +=09=09unsigned short l0_size;
> +=09=09unsigned short l1_size;
> +=09=09/**
> +=09=09 * [6:5] : nal_ref_idc
> +=09=09 * [4:0] : nal_unit_type
> +=09=09 */
> +=09=09unsigned short NAL_info_mmco;
> +=09=09/**
> +=09=09 * [1:0] : 00 - top field, 01 - bottom field,
> +=09=09 *         10 - frame, 11 - mbaff frame
> +=09=09 */
> +=09=09unsigned short picture_structure_mmco;
> +=09=09unsigned short frame_num;
> +=09=09unsigned short pic_order_cnt_lsb;
> +
> +=09=09unsigned short num_ref_idx_l0_active_minus1;
> +=09=09unsigned short num_ref_idx_l1_active_minus1;
> +
> +=09=09unsigned short PrevPicOrderCntLsb;
> +=09=09unsigned short PreviousFrameNum;
> +
> +=09=09/* 32 bits variables */
> +=09=09unsigned short delta_pic_order_cnt_bottom[2];
> +=09=09unsigned short delta_pic_order_cnt_0[2];
> +=09=09unsigned short delta_pic_order_cnt_1[2];
> +
> +=09=09unsigned short PrevPicOrderCntMsb[2];
> +=09=09unsigned short PrevFrameNumOffset[2];
> +
> +=09=09unsigned short frame_pic_order_cnt[2];
> +=09=09unsigned short top_field_pic_order_cnt[2];
> +=09=09unsigned short bottom_field_pic_order_cnt[2];
> +
> +=09=09unsigned short colocated_mv_addr_start[2];
> +=09=09unsigned short colocated_mv_addr_end[2];
> +=09=09unsigned short colocated_mv_wr_addr[2];
> +=09} dpb;
> +=09struct {
> +=09=09unsigned short dump[MMCO_OFFSET];
> +
> +=09=09/* array base address for offset_for_ref_frame */
> +=09=09unsigned short offset_for_ref_frame_base[128];
> +
> +=09=09/**
> +=09=09 * 0 - Index in DPB
> +=09=09 * 1 - Picture Flag
> +=09=09 *  [2] : 0 - short term reference,
> +=09=09 *=09=09=091 - long term reference
> +=09=09 *  [1] : bottom field
> +=09=09 *  [0] : top field
> +=09=09 * 2 - Picture Number (short term or long term) low 16 bits
> +=09=09 * 3 - Picture Number (short term or long term) high 16 bits
> +=09=09 */
> +=09=09unsigned short reference_base[128];
> +
> +=09=09/* command and parameter, until command is 3 */
> +=09=09unsigned short l0_reorder_cmd[REORDER_CMD_MAX];
> +=09=09unsigned short l1_reorder_cmd[REORDER_CMD_MAX];
> +
> +=09=09/* command and parameter, until command is 0 */
> +=09=09unsigned short mmco_cmd[44];
> +
> +=09=09unsigned short l0_base[40];
> +=09=09unsigned short l1_base[40];
> +=09} mmco;
> +=09struct {
> +=09=09/* from ucode lmem, do not change this struct */
> +=09} p;
> +};
> +
> +struct h264_canvas {
> +=09int canvas_pos;
> +=09int poc;
> +};
> +
> +struct h264_decode_buf_spec {
> +=09struct v4l2_h264_dpb_entry *dpb;
> +=09int canvas_pos;
> +=09u32 dpb_index;
> +=09int poc;
> +=09int col_buf_index;
> +=09u8 y_canvas_index;
> +=09u8 u_canvas_index;
> +=09u8 v_canvas_index;
> +=09u8 used;
> +=09u8 long_term_flag;
> +=09u8 canvas_allocated;
> +=09u8 valid;
> +=09dma_addr_t y_dma_addr;
> +=09dma_addr_t c_dma_addr;
> +};
> +
> +#define REORDERING_COMMAND_MAX_SIZE=0933
> +struct slice {
> +=09int frame_num;
> +=09/*modification */
> +=09int slice_type;
> +=09int num_ref_idx_l0;
> +=09int num_ref_idx_l1;
> +=09int first_mb_in_slice;
> +=09int ref_pic_list_reordering_flag[2];
> +=09int modification_of_pic_nums_idc[2][REORDERING_COMMAND_MAX_SIZE];
> +=09int abs_diff_pic_num_minus1[2][REORDERING_COMMAND_MAX_SIZE];
> +=09int long_term_pic_idx[2][REORDERING_COMMAND_MAX_SIZE];
> +=09unsigned char dec_ref_pic_marking_buffer_valid;
> +};
> +
> +struct aml_h264_ctx {
> +=09struct aml_vdec_ctx *v4l2_ctx;
> +=09u8 init_flag;
> +=09u8 new_pic_flag;
> +=09u8 mc_cpu_loaded;
> +=09u8 param_set;
> +=09u8 colocated_buf_num;
> +=09u8 reg_iqidct_control_init_flag;
> +=09u32 reg_iqidct_control;
> +=09u32 reg_vcop_ctrl_reg;
> +=09u32 reg_rv_ai_mb_count;
> +=09u32 vld_dec_control;
> +=09u32 save_avscratch_f;
> +=09u32 seq_info;
> +=09u32 decode_pic_count;
> +=09union param dpb_param;
> +=09u32 dec_status;
> +=09struct slice mslice;
> +=09struct h264_decode_buf_spec curr_spec;
> +=09struct h264_decode_buf_spec ref_list0[V4L2_H264_NUM_DPB_ENTRIES + 1];
> +=09struct h264_decode_buf_spec ref_list1[V4L2_H264_NUM_DPB_ENTRIES + 1];
> +=09struct h264_decode_buf_spec ref_list0_unreordered[V4L2_H264_NUM_DPB_E=
NTRIES + 1];
> +=09struct h264_decode_buf_spec ref_list1_unreordered[V4L2_H264_NUM_DPB_E=
NTRIES + 1];
> +=09u8 list_size[2];
> +=09u32 canvas_pos_map;
> +=09struct h264_canvas ref_canvas[V4L2_H264_NUM_DPB_ENTRIES + 1];
> +=09dma_addr_t lmem_phy_addr;
> +=09void *lmem_addr;
> +=09dma_addr_t mc_cpu_paddr;
> +=09void *mc_cpu_vaddr;
> +=09dma_addr_t cma_alloc_addr;
> +=09void *cma_alloc_vaddr;
> +=09dma_addr_t collated_cma_addr;
> +=09dma_addr_t collated_cma_addr_end;
> +=09void *collated_cma_vaddr;
> +=09dma_addr_t workspace_offset;
> +=09void *workspace_vaddr;
> +=09u32 col_buf_alloc_size;
> +=09u32 one_col_buf_size;
> +=09u32 colocated_buf_map;
> +=09int colocated_buf_poc[H264_MAX_COL_BUF];
> +
> +=09u32 frame_width;
> +=09u32 frame_height;
> +=09u32 mb_width;
> +=09u32 mb_height;
> +=09u32 mb_total;
> +=09u32 max_num_ref_frames;
> +
> +=09struct vdec_h264_stateless_ctrl_ref ctrl_ref;
> +};
> +
> +static inline int get_flag(u32 flag, u32 mask)
> +{
> +=09return (flag & mask) ? 1 : 0;
> +}
> +
> +static inline void write_lmem(unsigned short *base, u32 offset, u32 valu=
e)
> +{
> +=09base[offset] =3D value;
> +}
> +
> +static inline uint32_t spec2canvas(struct h264_decode_buf_spec *buf_spec=
)
> +{
> +=09return (buf_spec->v_canvas_index << 16) |
> +=09=09(buf_spec->u_canvas_index << 8) |
> +=09=09(buf_spec->y_canvas_index << 0);
> +}
> +
> +static int h264_prepare_input(struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +=09struct vb2_v4l2_buffer *src;
> +=09struct vb2_buffer *vb;
> +=09dma_addr_t src_dma;
> +=09u32 payload_size;
> +=09int dummy;
> +
> +=09src =3D v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
> +=09if (!src) {
> +=09=09dev_info(hw->dev, "no input buffer available!\n");
> +=09=09return -1;
> +=09}
> +=09vb =3D &src->vb2_buf;
> +=09payload_size =3D vb2_get_plane_payload(vb, 0);
> +=09src_dma =3D vb2_dma_contig_plane_dma_addr(vb, 0);
> +
> +=09if (payload_size > vb2_plane_size(vb, 0))
> +=09=09payload_size =3D vb2_plane_size(vb, 0);
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0);
> +=09/* reset VLD fifo for all vdec */
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0,
> +=09=09     (1 << 5) | (1 << 4) | (1 << 3));
> +=09regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
> +=09regmap_write(hw->map[DOS_BUS], POWER_CTL_VLD, 1 << 4);
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_START_PTR, src_dma);
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_END_PTR,
> +=09=09     (src_dma + payload_size));
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CURR_PTR,
> +=09=09     round_down(src_dma, VDEC_FIFO_ALIGN));
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 1);
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0);
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 2);
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_RP,
> +=09=09     round_down(src_dma, VDEC_FIFO_ALIGN));
> +
> +=09dummy =3D min_t(unsigned long, payload_size + VLD_PADDING_SIZE,
> +=09=09      vb2_plane_size(vb, 0));
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_WP,
> +=09=09     round_down((src_dma + dummy), VDEC_FIFO_ALIGN));
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 3);
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 2);
> +
> +=09regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL,
> +=09=09     (0x11 << 16) | (1 << 10) | (7 << 3));
> +
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_1, 0x0);
> +=09regmap_write(hw->map[DOS_BUS], H264_DECODE_INFO, (1 << 13));
> +=09regmap_write(hw->map[DOS_BUS], H264_DECODE_SIZE, payload_size);
> +=09regmap_write(hw->map[DOS_BUS], VIFF_BIT_CNT, payload_size * 8);
> +
> +=09return 0;
> +}
> +
> +static int config_sps_params(struct aml_h264_ctx *h264_ctx,
> +=09=09=09     unsigned short *sps_base,
> +=09=09=09     const struct v4l2_ctrl_h264_sps *sps)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +=09u32 cfg_tmp =3D 0;
> +=09u32 frame_size;
> +=09u32 offset =3D 0;
> +=09unsigned short data_tmp[0x100];
> +=09int i, ii;
> +
> +=09memset(sps_base, 0, 0x100);
> +=09memset(data_tmp, 0, sizeof(data_tmp));
> +
> +=09h264_ctx->frame_width =3D (sps->pic_width_in_mbs_minus1 + 1) << 4;
> +=09h264_ctx->frame_height =3D (sps->pic_height_in_map_units_minus1 + 1) =
<< 4;
> +
> +=09/*
> +=09 * The bitstream is untrusted: make sure the frame size derived
> +=09 * from the SPS fits the resolution configured on the capture
> +=09 * queue, otherwise the hardware would write decoded frames
> +=09 * out of the bounds of the DMA buffers.
> +=09 */
> +=09if (h264_ctx->frame_width > ctx->pix_fmt[AML_FMT_DST].width ||
> +=09    h264_ctx->frame_height > ctx->pix_fmt[AML_FMT_DST].height) {
> +=09=09dev_info(&ctx->dev->plat_dev->dev,
> +=09=09=09 "SPS dimensions %ux%u exceed capture format %ux%u\n",
> +=09=09=09 h264_ctx->frame_width, h264_ctx->frame_height,
> +=09=09=09 ctx->pix_fmt[AML_FMT_DST].width,
> +=09=09=09 ctx->pix_fmt[AML_FMT_DST].height);
> +=09=09return -EINVAL;
> +=09}
> +
> +=09data_tmp[offset] =3D PARAM_BASE_VAL;
> +=09offset +=3D 2;
> +
> +=09data_tmp[offset++] =3D GET_SPS_PROFILE_IDC(sps->profile_idc);
> +
> +=09data_tmp[offset++] =3D GET_SPS_SEQ_PARAM_SET_ID(sps->seq_parameter_se=
t_id) |
> +=09    GET_SPS_LEVEL_IDC(sps->level_idc);
> +
> +=09if (sps->profile_idc >=3D 100) {
> +=09=09data_tmp[offset++] =3D GET_SPS_CHROMA_FORMAT_IDC(sps->chroma_forma=
t_idc);
> +
> +=09=09data_tmp[offset++] =3D ((sps->chroma_format_idc ^ 1) << 1);
> +
> +=09=09data_tmp[offset++] =3D sps->bit_depth_luma_minus8;
> +
> +=09=09data_tmp[offset++] =3D sps->bit_depth_chroma_minus8;
> +=09}
> +
> +=09data_tmp[offset++] =3D GET_SPS_LOG2_MAX_FRAME_NUM(sps->log2_max_frame=
_num_minus4);
> +=09data_tmp[offset++] =3D GET_SPS_PIC_ORDER_TYPE(sps->pic_order_cnt_type=
);
> +
> +=09if (sps->pic_order_cnt_type =3D=3D 0) {
> +=09=09data_tmp[offset++] =3D
> +=09=09=09GET_SPS_PIC_ORDER_CNT_LSB(sps->log2_max_pic_order_cnt_lsb_minus=
4);
> +=09} else if (sps->pic_order_cnt_type =3D=3D 1) {
> +=09=09data_tmp[offset++] =3D
> +=09=09=09get_flag(sps->flags,
> +=09=09=09=09 V4L2_H264_SPS_FLAG_DELTA_PIC_ORDER_ALWAYS_ZERO);
> +=09=09data_tmp[offset++] =3D
> +=09=09=09GET_SPS_OFFSET_FOR_NONREF_PIC_LOW(sps->offset_for_non_ref_pic);
> +=09=09data_tmp[offset++] =3D
> +=09=09=09GET_SPS_OFFSET_FOR_NONREF_PIC_HIGH(sps->offset_for_non_ref_pic)=
;
> +=09=09data_tmp[offset++] =3D
> +=09=09=09GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_LOW(sps->offset_for_top_to_bot=
tom_field);
> +=09=09data_tmp[offset++] =3D
> +=09=09=09GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_HIGH(sps->offset_for_top_to_bo=
ttom_field);
> +=09=09data_tmp[offset++] =3D sps->num_ref_frames_in_pic_order_cnt_cycle;
> +=09}
> +
> +=09data_tmp[offset++] =3D GET_SPS_NUM_REF_FRAMES(sps->max_num_ref_frames=
) |
> +=09    GET_SPS_GAPS_ALLOWED_FLAG(get_flag(sps->flags,
> +=09=09=09=09=09       V4L2_H264_SPS_FLAG_GAPS_IN_FRAME_NUM_VALUE_ALLOWED=
));
> +
> +=09data_tmp[offset++] =3D GET_SPS_PIC_WIDTH_IN_MBS(sps->pic_width_in_mbs=
_minus1);
> +
> +=09data_tmp[offset++] =3D GET_SPS_PIC_HEIGHT_IN_MBS(sps->pic_height_in_m=
ap_units_minus1);
> +=09data_tmp[offset++] =3D
> +=09=09GET_SPS_DIRECT_8X8_FLAGS
> +=09=09=09=09(get_flag(sps->flags,
> +=09=09=09=09=09  V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE)) |
> +=09    GET_SPS_MB_ADAPTIVE_FRAME_FIELD_FLAGS
> +=09=09=09=09(get_flag(sps->flags,
> +=09=09=09=09=09  V4L2_H264_SPS_FLAG_MB_ADAPTIVE_FRAME_FIELD)) |
> +=09    GET_SPS_FRAME_MBS_ONLY_FLAGS(get_flag(sps->flags,
> +=09=09=09=09=09=09  V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY));
> +
> +=09for (i =3D 0; i < 0x100; i +=3D 4) {
> +=09=09for (ii =3D 0; ii < 4; ii++)
> +=09=09=09sps_base[i + 3 - ii] =3D data_tmp[i + ii];
> +=09}
> +
> +=09frame_size =3D (sps->pic_width_in_mbs_minus1 + 1) * (sps->pic_height_=
in_map_units_minus1 + 1);
> +=09cfg_tmp =3D (get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) =
<< 31) |
> +=09=09=09=09(sps->max_num_ref_frames << 24) | (frame_size << 8) |
> +=09=09=09=09(sps->pic_width_in_mbs_minus1 + 1);
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_1, cfg_tmp);
> +=09h264_ctx->seq_info =3D cfg_tmp;
> +
> +=09cfg_tmp =3D 0;
> +=09cfg_tmp =3D (get_flag(sps->flags, V4L2_H264_SPS_FLAG_DIRECT_8X8_INFER=
ENCE) << 15) |
> +=09=09=09=09(sps->chroma_format_idc);
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_2, cfg_tmp);
> +
> +=09cfg_tmp =3D 0;
> +=09cfg_tmp =3D (sps->max_num_ref_frames << 8) | (sps->level_idc);
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_B, cfg_tmp);
> +
> +=09cfg_tmp =3D ((sps->level_idc & 0xff) << 7) |
> +=09    (get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) << 2);
> +=09regmap_write(hw->map[DOS_BUS], NAL_SEARCH_CTL,
> +=09=09     read_dos_reg(hw, NAL_SEARCH_CTL) | cfg_tmp);
> +
> +=09h264_ctx->mb_width =3D (sps->pic_width_in_mbs_minus1 + 4) & 0xfffffff=
c;
> +=09h264_ctx->mb_height =3D (sps->pic_height_in_map_units_minus1 + 4) & 0=
xfffffffc;
> +
> +=09h264_ctx->mb_total =3D h264_ctx->mb_width * h264_ctx->mb_height;
> +
> +=09/* Multiple mb_total by 2 for interlaced/mbaff streams,
> +=09 * the col buffer is allocated per frame
> +=09 */
> +=09if (!get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY))
> +=09=09h264_ctx->mb_total *=3D 2;
> +
> +=09h264_ctx->max_num_ref_frames =3D clamp(sps->max_num_ref_frames,
> +=09=09=09=09=09     0, V4L2_H264_NUM_DPB_ENTRIES);
> +
> +=09return 0;
> +}
> +
> +static void config_pps_params(struct aml_h264_ctx *h264_ctx,
> +=09=09=09      unsigned short *pps_base,
> +=09=09=09      const struct v4l2_ctrl_h264_pps *pps)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +=09u32 offset =3D 0;
> +=09unsigned short data_tmp[0x100];
> +=09u32 max_reference_size =3D V4L2_H264_NUM_DPB_ENTRIES;
> +=09u32 max_list_size;
> +=09int i, ii;
> +
> +=09memset(pps_base, 0, 0x100);
> +=09memset(data_tmp, 0, sizeof(data_tmp));
> +
> +=09data_tmp[offset++] =3D PARAM_BASE_VAL;
> +
> +=09data_tmp[offset++] =3D
> +=09=09GET_PPS_PIC_PARAM_SET_ID(pps->pic_parameter_set_id) |
> +=09    GET_PPS_SEQ_PARAM_SET_ID(pps->seq_parameter_set_id) |
> +=09    GET_PPS_ENTROPY_CODING_MODE_FLAG
> +=09=09=09(get_flag(pps->flags,
> +=09=09=09=09  V4L2_H264_PPS_FLAG_ENTROPY_CODING_MODE)) |
> +=09    GET_PPS_PIC_ORDER_PRESENT_FLAG
> +=09=09=09(get_flag(pps->flags,
> +=09=09=09=09  V4L2_H264_PPS_FLAG_BOTTOM_FIELD_PIC_ORDER_IN_FRAME_PRESENT=
));
> +
> +=09data_tmp[offset++] =3D
> +=09=09GET_PPS_WEIGHTED_BIPRED_IDC(pps->weighted_bipred_idc) |
> +=09=09GET_PPS_WEIGHTED_PRED_FLAG(get_flag(pps->flags,
> +=09=09=09=09=09=09    V4L2_H264_PPS_FLAG_WEIGHTED_PRED)) |
> +=09=09GET_PPS_NUM_IDX_REF_L1_MINUS1(pps->num_ref_idx_l1_default_active_m=
inus1) |
> +=09=09GET_PPS_NUM_IDX_REF_L0_MINUS1(pps->num_ref_idx_l0_default_active_m=
inus1);
> +
> +=09data_tmp[offset++] =3D GET_PPS_INIT_QS_MINUS26(pps->pic_init_qs_minus=
26) |
> +=09    GET_PPS_INIT_QP_MINUS26(pps->pic_init_qp_minus26);
> +
> +=09data_tmp[offset] =3D
> +=09    GET_PPS_CHROMA_QP_INDEX_OFFSET(pps->chroma_qp_index_offset) |
> +=09    GET_PPS_DEBLOCK_FILTER_CTRL_PRESENT_FLAG
> +=09=09=09=09(get_flag(pps->flags,
> +=09=09=09=09=09  V4L2_H264_PPS_FLAG_DEBLOCKING_FILTER_CONTROL_PRESENT)) =
|
> +=09    GET_PPS_CONSTRAIN_INTRA_PRED_FLAG
> +=09=09=09=09(get_flag(pps->flags,
> +=09=09=09=09=09  V4L2_H264_PPS_FLAG_CONSTRAINED_INTRA_PRED)) |
> +=09    GET_PPS_REDUNDANT_PIC_CNT_PRESENT_FLAG
> +=09    (get_flag(pps->flags,
> +=09=09      V4L2_H264_PPS_FLAG_REDUNDANT_PIC_CNT_PRESENT));
> +=09if (get_flag(pps->flags, V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE |
> +=09     V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT))
> +=09=09data_tmp[offset] |=3D (1 << 11);
> +=09offset++;
> +
> +=09data_tmp[offset++] =3D
> +=09=09GET_PPS_SCALING_MATRIX_PRESENT_FLAG(get_flag
> +=09=09=09=09=09=09    (pps->flags,
> +=09=09=09=09=09=09    V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT)) |
> +=09=09GET_PPS_TRANSFORM_8X8_FLAG(get_flag(pps->flags,
> +=09=09=09=09=09=09    V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE));
> +
> +=09data_tmp[offset++] =3D
> +=09=09GET_PPS_GET_SECOND_CHROMA_QP_OFFSET(pps->second_chroma_qp_index_of=
fset);
> +
> +=09max_list_size =3D (pps->num_ref_idx_l1_default_active_minus1 + 1) +
> +=09    (pps->num_ref_idx_l0_default_active_minus1 + 1);
> +
> +=09h264_ctx->max_num_ref_frames =3D max_list_size > h264_ctx->max_num_re=
f_frames ?
> +=09=09=09=09=09=09max_list_size : h264_ctx->max_num_ref_frames;
> +
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_0,
> +=09=09     ((h264_ctx->max_num_ref_frames + 1) << 24) |
> +=09=09     (max_reference_size << 16) | (max_reference_size << 8));
> +
> +=09for (i =3D 0; i < 0x100; i +=3D 4) {
> +=09=09for (ii =3D 0; ii < 4; ii++)
> +=09=09=09pps_base[i + 3 - ii] =3D data_tmp[i + ii];
> +=09}
> +}
> +
> +static int h264_config_params(struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09unsigned short *p_sps_base, *p_pps_base;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09const struct v4l2_ctrl_h264_sps *sps =3D ctrls->sps;
> +=09const struct v4l2_ctrl_h264_pps *pps =3D ctrls->pps;
> +=09int ret;
> +
> +=09p_sps_base =3D (unsigned short *)(h264_ctx->workspace_vaddr +
> +=09=09MEM_SPS_BASE + sps->seq_parameter_set_id * 0x400);
> +=09p_pps_base =3D (unsigned short *)(h264_ctx->workspace_vaddr +
> +=09=09MEM_PPS_BASE + pps->pic_parameter_set_id * 0x200);
> +
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s sps id %d, pps id %d\n",
> +=09=09__func__, sps->seq_parameter_set_id, pps->pic_parameter_set_id);
> +
> +=09ret =3D config_sps_params(h264_ctx, p_sps_base, sps);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09config_pps_params(h264_ctx, p_pps_base, pps);
> +
> +=09return 0;
> +}
> +
> +static int config_decode_canvas(struct aml_vdec_hw *hw,
> +=09=09=09=09struct h264_decode_buf_spec *buf_spec,
> +=09=09=09=09u32 mb_width, u32 mb_height)
> +{
> +=09int blkmode =3D 0x0;
> +=09int ret;
> +
> +=09ret =3D meson_canvas_alloc(hw->canvas, &buf_spec->y_canvas_index);
> +=09if (ret) {
> +=09=09dev_err(hw->dev, "failed to alloc y canvas (%d)\n", ret);
> +=09=09return ret;
> +=09}
> +
> +=09ret =3D meson_canvas_alloc(hw->canvas, &buf_spec->u_canvas_index);
> +=09if (ret) {
> +=09=09dev_err(hw->dev, "failed to alloc u canvas (%d)\n", ret);
> +=09=09meson_canvas_free(hw->canvas, buf_spec->y_canvas_index);
> +=09=09return ret;
> +=09}
> +=09buf_spec->v_canvas_index =3D buf_spec->u_canvas_index;
> +=09buf_spec->canvas_allocated =3D 1;
> +
> +=09/* config y canvas */
> +=09meson_canvas_config(hw->canvas,
> +=09=09=09    buf_spec->y_canvas_index, buf_spec->y_dma_addr,
> +=09=09=09    mb_width << 4, mb_height << 4,
> +=09=09=09    MESON_CANVAS_WRAP_NONE, MESON_CANVAS_BLKMODE_LINEAR,
> +=09=09=09    MESON_CANVAS_ENDIAN_SWAP64);
> +=09regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_CANVAS_BLK32,
> +=09=09     (1 << 11) | /* canvas_blk32_wr */
> +=09=09     (blkmode << 10) |=09/* canvas_blk32 */
> +=09=09     (1 << 8) |=09/* canvas_index_wr */
> +=09=09     (buf_spec->y_canvas_index << 0)=09/* canvas index */
> +=09    );
> +
> +=09/* config uv canvas */
> +=09meson_canvas_config(hw->canvas,
> +=09=09=09    buf_spec->u_canvas_index, buf_spec->c_dma_addr,
> +=09=09=09    mb_width << 4, mb_height << 3,
> +=09=09=09    MESON_CANVAS_WRAP_NONE, MESON_CANVAS_BLKMODE_LINEAR,
> +=09=09=09    MESON_CANVAS_ENDIAN_SWAP64);
> +=09regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_CANVAS_BLK32,
> +=09=09     (1 << 11) | /* canvas_blk32_wr */
> +=09=09     (blkmode << 10) |=09/* canvas_blk32 */
> +=09=09     (1 << 8) |=09/* canvas_index_wr */
> +=09=09     (buf_spec->u_canvas_index << 0)=09/* canvas index */
> +=09    );
> +
> +=09if (buf_spec->canvas_pos < 0) {
> +=09=09dev_err(hw->dev, "invalid canvas_pos, skip ANC canvas config\n");
> +=09=09meson_canvas_free(hw->canvas, buf_spec->y_canvas_index);
> +=09=09meson_canvas_free(hw->canvas, buf_spec->u_canvas_index);
> +=09=09buf_spec->canvas_allocated =3D 0;
> +=09=09return -EINVAL;
> +=09}
> +=09regmap_write(hw->map[DOS_BUS], ANC0_CANVAS_ADDR + (buf_spec->canvas_p=
os << 2),
> +=09=09     spec2canvas(buf_spec));
> +
> +=09return 0;
> +}
> +
> +static int allocate_colocate_buf(struct aml_h264_ctx *h264_ctx, int poc)
> +{
> +=09int i;
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +
> +=09for (i =3D 0; i < h264_ctx->colocated_buf_num; i++) {
> +=09=09if (((h264_ctx->colocated_buf_map >> i) & 0x1) =3D=3D 0) {
> +=09=09=09h264_ctx->colocated_buf_map |=3D (1U << i);
> +=09=09=09break;
> +=09=09}
> +=09}
> +
> +=09if (i =3D=3D h264_ctx->colocated_buf_num)
> +=09=09return -1;
> +
> +=09h264_ctx->colocated_buf_poc[i] =3D poc;
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s colocated_buf_index %d poc %d\n=
",
> +=09=09__func__, i, h264_ctx->colocated_buf_poc[i]);
> +
> +=09return i;
> +}
> +
> +static void release_colocate_buf(struct aml_h264_ctx *h264_ctx, int inde=
x)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +
> +=09if (index >=3D 0) {
> +=09=09if (index >=3D h264_ctx->colocated_buf_num) {
> +=09=09=09dev_dbg
> +=09=09=09    (&ctx->dev->plat_dev->dev,
> +=09=09=09=09 "%s error, index %d is bigger than buf count %d\n",
> +=09=09=09     __func__, index, h264_ctx->max_num_ref_frames);
> +=09=09} else {
> +=09=09=09if (((h264_ctx->colocated_buf_map >> index) & 0x1) =3D=3D 0x1) =
{
> +=09=09=09=09h264_ctx->colocated_buf_map &=3D (~(1U << index));
> +=09=09=09=09dev_dbg
> +=09=09=09=09    (&ctx->dev->plat_dev->dev,
> +=09=09=09=09     "%s colocated_buf_index %d released poc %d\n",
> +=09=09=09=09     __func__, index,
> +=09=09=09=09     h264_ctx->colocated_buf_poc[index]);
> +=09=09=09}
> +=09=09=09h264_ctx->colocated_buf_poc[index] =3D INVALID_POC;
> +=09=09}
> +=09}
> +}
> +
> +static int get_col_buf_index_by_poc(struct aml_h264_ctx *h264_ctx, int p=
oc)
> +{
> +=09int idx;
> +
> +=09for (idx =3D 0; idx < h264_ctx->colocated_buf_num; idx++) {
> +=09=09if (((h264_ctx->colocated_buf_map >> idx) & 0x1) &&
> +=09=09    h264_ctx->colocated_buf_poc[idx] =3D=3D poc)
> +=09=09=09break;
> +=09}
> +
> +=09if (idx =3D=3D h264_ctx->colocated_buf_num)
> +=09=09idx =3D -1;
> +
> +=09return idx;
> +}
> +
> +static int alloc_colocate_cma(struct aml_h264_ctx *h264_ctx,
> +=09=09=09      struct aml_vdec_ctx *ctx)
> +{
> +=09int alloc_size =3D 0;
> +=09int i;
> +=09struct aml_vdec_hw *hw;
> +=09gfp_t gfp =3D GFP_KERNEL | GFP_DMA32;
> +
> +=09if (h264_ctx->collated_cma_vaddr) {
> +=09=09/*
> +=09=09 * The buffer was allocated with the per-MB size derived from
> +=09=09 * the first-seen resolution, but the hardware writes colocated
> +=09=09 * data for the *current* resolution. A mid-stream resolution
> +=09=09 * growth without streamoff and streamon would overflow the
> +=09=09 * allocation
> +=09=09 */
> +=09=09if (h264_ctx->mb_total * 96 > h264_ctx->one_col_buf_size) {
> +=09=09=09dev_err(&ctx->dev->plat_dev->dev,
> +=09=09=09=09"resolution grew beyond the allocated colocate buffer\n");
> +=09=09=09return -1;
> +=09=09}
> +=09=09return 0;
> +=09}
> +
> +=09hw =3D vdec_get_hw(ctx->dev);
> +=09if (!hw)
> +=09=09return -1;
> +
> +=09/* 96 :col buf size for each mb */
> +=09h264_ctx->one_col_buf_size =3D h264_ctx->mb_total * 96;
> +
> +=09if (check_mul_overflow(h264_ctx->one_col_buf_size,
> +=09=09=09       (h264_ctx->max_num_ref_frames + COL_BUFFER_MARGIN),
> +=09=09=09       &alloc_size)) {
> +=09=09dev_err(&ctx->dev->plat_dev->dev,
> +=09=09=09"param for col cma is invalid!\n");
> +=09=09return -1;
> +=09}
> +=09alloc_size =3D PAGE_ALIGN(alloc_size);
> +
> +=09/* The dma addr here needs be limited to 32 bit
> +=09 * since it will be given to a 32 bit registers
> +=09 */
> +=09h264_ctx->collated_cma_vaddr =3D dma_alloc_coherent(hw->dev, alloc_si=
ze,
> +=09=09=09=09=09=09=09  &h264_ctx->collated_cma_addr, gfp);
> +=09if (!h264_ctx->collated_cma_vaddr)
> +=09=09return -ENOMEM;
> +
> +=09dev_dbg
> +=09    (&ctx->dev->plat_dev->dev,
> +=09    "collated_cma_addr =3D %pad, one_col_buf_size =3D %x alloc_size =
=3D %x\n",
> +=09     &h264_ctx->collated_cma_addr, h264_ctx->one_col_buf_size,
> +=09     alloc_size);
> +=09h264_ctx->collated_cma_addr_end =3D
> +=09    h264_ctx->collated_cma_addr + alloc_size;
> +=09memset(h264_ctx->collated_cma_vaddr, 0, alloc_size);
> +=09h264_ctx->col_buf_alloc_size =3D alloc_size;
> +=09h264_ctx->colocated_buf_map =3D 0;
> +=09h264_ctx->colocated_buf_num =3D min_t(u32,
> +=09=09=09=09=09    h264_ctx->max_num_ref_frames + COL_BUFFER_MARGIN,
> +=09=09=09=09=09    H264_MAX_COL_BUF);
> +
> +=09for (i =3D 0; i < H264_MAX_COL_BUF; i++)
> +=09=09h264_ctx->colocated_buf_poc[i] =3D INVALID_POC;
> +
> +=09return 0;
> +}
> +
> +static void config_p_reflist(struct aml_h264_ctx *h264_ctx,
> +=09=09=09     struct v4l2_h264_reference *v4l2_p0_reflist,
> +=09=09=09     u32 list_size)
> +{
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09struct v4l2_ctrl_h264_decode_params *decode =3D
> +=09    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
> +=09struct v4l2_h264_dpb_entry *dpb =3D decode->dpb;
> +=09u8 index;
> +=09int i;
> +
> +=09for (i =3D 0; i < list_size; i++) {
> +=09=09index =3D v4l2_p0_reflist[i].index;
> +=09=09h264_ctx->ref_list0[i].used =3D 1;
> +=09=09h264_ctx->ref_list0[i].dpb =3D &dpb[index];
> +=09=09h264_ctx->ref_list0[i].poc =3D dpb[index].top_field_order_cnt;
> +=09=09h264_ctx->ref_list0[i].long_term_flag =3D
> +=09=09    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true :=
 false;
> +=09=09h264_ctx->ref_list0[i].dpb_index =3D index;
> +=09}
> +=09h264_ctx->list_size[0] =3D list_size;
> +}
> +
> +static void config_b_reflist(struct aml_h264_ctx *h264_ctx,
> +=09=09=09     struct v4l2_h264_reference *v4l2_b0_reflist,
> +=09=09=09     struct v4l2_h264_reference *v4l2_b1_reflist,
> +=09=09=09     u32 list_size)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09struct v4l2_ctrl_h264_decode_params *decode =3D
> +=09    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
> +=09struct v4l2_h264_dpb_entry *dpb =3D decode->dpb;
> +=09u8 index;
> +=09int i, j;
> +
> +=09h264_ctx->list_size[0] =3D list_size;
> +=09for (i =3D 0; i < list_size; i++) {
> +=09=09index =3D v4l2_b0_reflist[i].index;
> +=09=09h264_ctx->ref_list0[i].used =3D 1;
> +=09=09h264_ctx->ref_list0[i].dpb =3D &dpb[index];
> +=09=09h264_ctx->ref_list0[i].poc =3D dpb[index].top_field_order_cnt;
> +=09=09h264_ctx->ref_list0[i].long_term_flag =3D
> +=09=09    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true :=
 false;
> +=09=09h264_ctx->ref_list0[i].col_buf_index =3D
> +=09=09    get_col_buf_index_by_poc(h264_ctx, dpb[index].top_field_order_=
cnt);
> +=09=09h264_ctx->ref_list0[i].dpb_index =3D index;
> +=09}
> +
> +=09h264_ctx->list_size[1] =3D list_size;
> +=09for (j =3D 0; j < list_size; j++) {
> +=09=09index =3D v4l2_b1_reflist[j].index;
> +=09=09h264_ctx->ref_list1[j].used =3D 1;
> +=09=09h264_ctx->ref_list1[j].dpb =3D &dpb[index];
> +=09=09h264_ctx->ref_list1[j].poc =3D dpb[index].top_field_order_cnt;
> +=09=09h264_ctx->ref_list1[j].long_term_flag =3D
> +=09=09    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true :=
 false;
> +=09=09h264_ctx->ref_list1[j].col_buf_index =3D
> +=09=09=09get_col_buf_index_by_poc(h264_ctx, dpb[index].top_field_order_c=
nt);
> +=09=09h264_ctx->ref_list1[j].dpb_index =3D index;
> +=09}
> +
> +=09if ((h264_ctx->list_size[1] + h264_ctx->list_size[0]) < list_size)
> +=09=09dev_info(&ctx->dev->plat_dev->dev, "ref list incorrect list0 %d li=
st0 %d list_size%d\n",
> +=09=09=09 h264_ctx->list_size[0], h264_ctx->list_size[1], list_size);
> +}
> +
> +static int poc_is_in_dpb(int poc, const struct v4l2_h264_dpb_entry *dpb)
> +{
> +=09int i;
> +=09int ret =3D 0;
> +
> +=09for (i =3D 0; i < V4L2_H264_NUM_DPB_ENTRIES; i++) {
> +=09=09if (poc =3D=3D dpb[i].top_field_order_cnt) {
> +=09=09=09ret =3D 1;
> +=09=09=09break;
> +=09=09}
> +=09}
> +
> +=09return ret;
> +}
> +
> +static int get_ref_list_size(struct aml_h264_ctx *h264_ctx, int cur_list=
)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09unsigned short override_flag =3D h264_ctx->dpb_param.l.data[REF_IDC_O=
VERRIDE_FLAG];
> +=09int num_ref_idx_lx_active_minus1;
> +
> +=09if (cur_list =3D=3D 0) {
> +=09=09num_ref_idx_lx_active_minus1 =3D
> +=09=09=09h264_ctx->ctrl_ref.pps->num_ref_idx_l0_default_active_minus1;
> +=09=09if (override_flag)
> +=09=09=09num_ref_idx_lx_active_minus1 =3D
> +=09=09=09=09h264_ctx->dpb_param.dpb.num_ref_idx_l0_active_minus1;
> +=09} else {
> +=09=09num_ref_idx_lx_active_minus1 =3D
> +=09=09=09h264_ctx->ctrl_ref.pps->num_ref_idx_l1_default_active_minus1;
> +=09=09if (override_flag)
> +=09=09=09num_ref_idx_lx_active_minus1 =3D
> +=09=09=09    h264_ctx->dpb_param.dpb.num_ref_idx_l1_active_minus1;
> +=09}
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s get list %d size %d\n",
> +=09=09__func__, cur_list, num_ref_idx_lx_active_minus1 + 1);
> +
> +=09return num_ref_idx_lx_active_minus1 + 1;
> +}
> +
> +static int get_refidx_by_picnum(struct aml_h264_ctx *h264_ctx, int pic_n=
um,
> +=09=09=09=09int curr_list)
> +{
> +=09int i;
> +=09struct h264_decode_buf_spec *ref_list;
> +
> +=09if (curr_list =3D=3D 0)
> +=09=09ref_list =3D &h264_ctx->ref_list0[0];
> +=09else
> +=09=09ref_list =3D &h264_ctx->ref_list1[0];
> +
> +=09for (i =3D 0; ref_list[i].dpb; i++) {
> +=09=09if (pic_num =3D=3D ref_list[i].dpb->pic_num)
> +=09=09=09return i;
> +=09}
> +
> +=09return -1;
> +}
> +
> +static struct h264_decode_buf_spec *get_st_refpic_by_num(struct aml_h264=
_ctx *h264_ctx,
> +=09=09=09=09=09=09=09 int pic_num, int curr_list)
> +{
> +=09int i;
> +=09struct h264_decode_buf_spec *ref_list;
> +
> +=09if (curr_list =3D=3D 0)
> +=09=09ref_list =3D &h264_ctx->ref_list0_unreordered[0];
> +=09else
> +=09=09ref_list =3D &h264_ctx->ref_list1_unreordered[0];
> +
> +=09for (i =3D 0; ref_list[i].dpb; i++) {
> +=09=09if (pic_num =3D=3D ref_list[i].dpb->pic_num && ref_list[i].long_te=
rm_flag =3D=3D 0)
> +=09=09=09return &ref_list[i];
> +=09}
> +
> +=09return NULL;
> +}
> +
> +static struct h264_decode_buf_spec *get_lt_refpic_by_num(struct aml_h264=
_ctx *h264_ctx,
> +=09=09=09=09=09=09=09 int pic_num, int curr_list)
> +{
> +=09int i;
> +=09struct h264_decode_buf_spec *ref_list;
> +
> +=09if (curr_list =3D=3D 0)
> +=09=09ref_list =3D &h264_ctx->ref_list0_unreordered[0];
> +=09else
> +=09=09ref_list =3D &h264_ctx->ref_list1_unreordered[0];
> +
> +=09for (i =3D 0; ref_list[i].dpb; i++) {
> +=09=09if (pic_num =3D=3D ref_list[i].dpb->pic_num && ref_list[i].long_te=
rm_flag =3D=3D 1)
> +=09=09=09return &ref_list[i];
> +=09}
> +
> +=09return NULL;
> +}
> +
> +static void reorder_short_term(struct slice *curr_slice, int cur_list,
> +=09=09=09       int pic_num_lx, int *ref_idx_lx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D
> +=09    container_of(curr_slice, struct aml_h264_ctx, mslice);
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09int c_idx, n_idx;
> +=09int num_ref_idx_lx_active;
> +=09struct h264_decode_buf_spec *pic_lx =3D NULL;
> +=09struct h264_decode_buf_spec *ref_list_reordered;
> +
> +=09if (cur_list =3D=3D 0)
> +=09=09ref_list_reordered =3D &h264_ctx->ref_list0[0];
> +=09else
> +=09=09ref_list_reordered =3D &h264_ctx->ref_list1[0];
> +
> +=09num_ref_idx_lx_active =3D get_ref_list_size(h264_ctx, cur_list);
> +=09if (num_ref_idx_lx_active > V4L2_H264_NUM_DPB_ENTRIES) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value st num_ref_idx_=
lx_active %d\n",
> +=09=09=09num_ref_idx_lx_active);
> +=09=09return;
> +=09}
> +
> +=09if (*ref_idx_lx > V4L2_H264_NUM_DPB_ENTRIES) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value st ref_idx_lx %=
d\n",
> +=09=09=09*ref_idx_lx);
> +=09=09return;
> +=09}
> +
> +=09/* find short-term ref frame with pic_num is pic_num_lx */
> +=09pic_lx =3D get_st_refpic_by_num(h264_ctx, pic_num_lx, cur_list);
> +=09if (!pic_lx) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "cannot find st pic_lx for %d\n"=
, pic_num_lx);
> +=09=09return;
> +=09}
> +
> +=09if (*ref_idx_lx =3D=3D get_refidx_by_picnum(h264_ctx, pic_num_lx, cur=
_list)) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "no need to move pic lx %d\n", *=
ref_idx_lx);
> +=09=09*ref_idx_lx =3D *ref_idx_lx + 1;
> +=09=09return;
> +=09}
> +
> +=09for (c_idx =3D num_ref_idx_lx_active; c_idx > *ref_idx_lx; c_idx--)
> +=09=09memcpy(&ref_list_reordered[c_idx], &ref_list_reordered[c_idx - 1],
> +=09=09       sizeof(struct h264_decode_buf_spec));
> +
> +=09memcpy(&ref_list_reordered[*ref_idx_lx], pic_lx, sizeof(struct h264_d=
ecode_buf_spec));
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s : RefPicListX[%d ] =3D pic %p p=
ic_num(%d)\n", __func__,
> +=09=09*ref_idx_lx, pic_lx, ref_list_reordered[*ref_idx_lx].dpb->pic_num)=
;
> +=09*ref_idx_lx =3D *ref_idx_lx + 1;
> +
> +=09n_idx =3D *ref_idx_lx;
> +=09for (c_idx =3D *ref_idx_lx; c_idx <=3D num_ref_idx_lx_active; c_idx++=
) {
> +=09=09if (ref_list_reordered[c_idx].long_term_flag || !ref_list_reordere=
d[c_idx].dpb ||
> +=09=09    ref_list_reordered[c_idx].dpb->pic_num !=3D pic_num_lx)
> +=09=09=09memcpy(&ref_list_reordered[n_idx++], &ref_list_reordered[c_idx]=
,
> +=09=09=09       sizeof(struct h264_decode_buf_spec));
> +=09}
> +
> +=09h264_ctx->list_size[cur_list] =3D num_ref_idx_lx_active;
> +}
> +
> +static void reorder_long_term(struct slice *curr_slice, int cur_list,
> +=09=09=09      int lt_pic_num, int *ref_idx_lx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D
> +=09    container_of(curr_slice, struct aml_h264_ctx, mslice);
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09int num_ref_idx_lx_active;
> +=09int c_idx, n_idx;
> +=09struct h264_decode_buf_spec *ref_list;
> +=09struct h264_decode_buf_spec *pic_lt =3D NULL;
> +
> +=09if (cur_list =3D=3D 0)
> +=09=09ref_list =3D &h264_ctx->ref_list0[0];
> +=09else
> +=09=09ref_list =3D &h264_ctx->ref_list1[0];
> +
> +=09num_ref_idx_lx_active =3D get_ref_list_size(h264_ctx, cur_list);
> +=09if (num_ref_idx_lx_active > V4L2_H264_NUM_DPB_ENTRIES) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value lt num_ref_idx_=
lx_active %d\n",
> +=09=09=09num_ref_idx_lx_active);
> +=09=09return;
> +=09}
> +
> +=09if (*ref_idx_lx > V4L2_H264_NUM_DPB_ENTRIES) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value lt ref_idx_lx %=
d\n",
> +=09=09=09*ref_idx_lx);
> +=09=09return;
> +=09}
> +
> +=09/* find long-term ref frame with pic_num is lt_pic_num */
> +=09pic_lt =3D get_lt_refpic_by_num(h264_ctx, lt_pic_num, cur_list);
> +=09if (!pic_lt) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "cannot find lt pic_lx for %d\n"=
, lt_pic_num);
> +=09=09return;
> +=09}
> +
> +=09if (*ref_idx_lx =3D=3D get_refidx_by_picnum(h264_ctx, lt_pic_num, cur=
_list)) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev, "no need to move pic lx %d\n", *=
ref_idx_lx);
> +=09=09*ref_idx_lx =3D *ref_idx_lx + 1;
> +=09=09return;
> +=09}
> +
> +=09for (c_idx =3D num_ref_idx_lx_active; c_idx > *ref_idx_lx; c_idx--)
> +=09=09memcpy(&ref_list[c_idx], &ref_list[c_idx - 1], sizeof(struct h264_=
decode_buf_spec));
> +
> +=09memcpy(&ref_list[*ref_idx_lx], pic_lt, sizeof(struct h264_decode_buf_=
spec));
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s : RefPicListX[%d ] =3D pic %p p=
ic_num(%d)\n", __func__,
> +=09=09*ref_idx_lx, pic_lt, ref_list[*ref_idx_lx].dpb->pic_num);
> +=09*ref_idx_lx =3D *ref_idx_lx + 1;
> +
> +=09n_idx =3D *ref_idx_lx;
> +=09/* Pointer dpb is NULL means this is a dummy frame store */
> +=09for (c_idx =3D *ref_idx_lx; c_idx <=3D num_ref_idx_lx_active; c_idx++=
) {
> +=09=09if (!ref_list[c_idx].long_term_flag || !ref_list[c_idx].dpb ||
> +=09=09    ref_list[c_idx].dpb->pic_num !=3D lt_pic_num)
> +=09=09=09memcpy(&ref_list[n_idx++], &ref_list[c_idx],
> +=09=09=09       sizeof(struct h264_decode_buf_spec));
> +=09}
> +
> +=09h264_ctx->list_size[cur_list] =3D num_ref_idx_lx_active;
> +}
> +
> +static void get_modification_cmd(unsigned short *reorder_cmd,
> +=09=09=09=09 struct slice *curr_slice, int list)
> +{
> +=09int i, j, val;
> +
> +=09val =3D curr_slice->ref_pic_list_reordering_flag[list];
> +=09if (val) {
> +=09=09i =3D 0;
> +=09=09j =3D 0;
> +=09=09do {
> +=09=09=09curr_slice->modification_of_pic_nums_idc[list][i] =3D
> +=09=09=09    reorder_cmd[j++];
> +=09=09=09if (j >=3D REORDER_CMD_MAX) {
> +=09=09=09=09curr_slice->modification_of_pic_nums_idc[list][i] =3D 0;
> +=09=09=09=09break;
> +=09=09=09}
> +
> +=09=09=09val =3D curr_slice->modification_of_pic_nums_idc[list][i];
> +=09=09=09if (val =3D=3D 0 || val =3D=3D 1)
> +=09=09=09=09curr_slice->abs_diff_pic_num_minus1[list][i] =3D reorder_cmd=
[j++];
> +=09=09=09else if (val =3D=3D 2)
> +=09=09=09=09curr_slice->long_term_pic_idx[list][i] =3D reorder_cmd[j++];
> +
> +=09=09=09i++;
> +
> +=09=09=09if (i >=3D REORDERING_COMMAND_MAX_SIZE) {
> +=09=09=09=09curr_slice->ref_pic_list_reordering_flag[list] =3D 0;
> +=09=09=09=09break;
> +=09=09=09};
> +=09=09=09if (j >=3D REORDER_CMD_MAX) {
> +=09=09=09=09curr_slice->ref_pic_list_reordering_flag[list] =3D 0;
> +=09=09=09=09break;
> +=09=09=09};
> +=09=09} while (val !=3D 3);
> +=09}
> +}
> +
> +static void reorder_pics(struct aml_h264_ctx *h264_ctx,
> +=09=09=09 struct slice *curr_slice, int cur_list)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09int *modification_of_pic_nums_idc =3D
> +=09=09curr_slice->modification_of_pic_nums_idc[cur_list];
> +=09int *abs_diff_pic_num_minus1 =3D
> +=09=09curr_slice->abs_diff_pic_num_minus1[cur_list];
> +=09int *long_term_pic_idx =3D curr_slice->long_term_pic_idx[cur_list];
> +=09int pic_num_lx_nowarp, pic_num_lx_pred, pic_num_lx;
> +=09int curr_pic_num =3D curr_slice->frame_num;
> +=09int max_pic_num =3D
> +=09    1 << (4 + h264_ctx->ctrl_ref.sps->log2_max_frame_num_minus4);
> +=09int ref_idx_lx =3D 0;
> +=09int nowarp_tmp =3D 0;
> +=09int i;
> +
> +=09pic_num_lx_pred =3D curr_pic_num;
> +=09for (i =3D 0; i < REORDERING_COMMAND_MAX_SIZE && modification_of_pic_=
nums_idc[i] !=3D 3; i++) {
> +=09=09if (modification_of_pic_nums_idc[i] > 3) {
> +=09=09=09dev_info(&ctx->dev->plat_dev->dev, "error, Invalid modification=
_of_pic_nums_idc command\n");
> +=09=09=09break;
> +=09=09}
> +
> +=09=09if (modification_of_pic_nums_idc[i] < 2) {
> +=09=09=09if (modification_of_pic_nums_idc[i] =3D=3D 0) {
> +=09=09=09=09nowarp_tmp =3D pic_num_lx_pred - (abs_diff_pic_num_minus1[i]=
 + 1);
> +=09=09=09=09pic_num_lx_nowarp =3D nowarp_tmp + (nowarp_tmp < 0 ? max_pic=
_num : 0);
> +=09=09=09} else if (modification_of_pic_nums_idc[i] =3D=3D 1) {
> +=09=09=09=09nowarp_tmp =3D pic_num_lx_pred + (abs_diff_pic_num_minus1[i]=
 + 1);
> +=09=09=09=09pic_num_lx_nowarp =3D nowarp_tmp -
> +=09=09=09=09=09(nowarp_tmp > max_pic_num ? max_pic_num : 0);
> +=09=09=09}
> +=09=09=09pic_num_lx_pred =3D pic_num_lx_nowarp;
> +=09=09=09if (pic_num_lx_nowarp > curr_pic_num)
> +=09=09=09=09pic_num_lx =3D pic_num_lx_nowarp - max_pic_num;
> +=09=09=09else
> +=09=09=09=09pic_num_lx =3D pic_num_lx_nowarp;
> +
> +=09=09=09reorder_short_term(curr_slice, cur_list, pic_num_lx, &ref_idx_l=
x);
> +=09=09} else {
> +=09=09=09reorder_long_term(curr_slice, cur_list, long_term_pic_idx[i], &=
ref_idx_lx);
> +=09=09}
> +=09}
> +}
> +
> +static void copy_ref_list(struct aml_h264_ctx *h264_ctx, int curr_list)
> +{
> +=09if (curr_list =3D=3D 0)
> +=09=09memcpy(h264_ctx->ref_list0_unreordered, h264_ctx->ref_list0,
> +=09=09       sizeof(h264_ctx->ref_list0));
> +=09else
> +=09=09memcpy(h264_ctx->ref_list1_unreordered, h264_ctx->ref_list1,
> +=09=09       sizeof(h264_ctx->ref_list1));
> +}
> +
> +static void h264_reorder_reflists(struct aml_h264_ctx *h264_ctx)
> +{
> +=09unsigned short *reorder_cmd;
> +=09struct slice *curr_slice =3D &h264_ctx->mslice;
> +
> +=09if (curr_slice->slice_type !=3D I_SLICE && curr_slice->slice_type !=
=3D SI_SLICE) {
> +=09=09reorder_cmd =3D &h264_ctx->dpb_param.mmco.l0_reorder_cmd[0];
> +=09=09/* 3:parsed by ucode, means no reorder needed */
> +=09=09if (reorder_cmd[0] !=3D 3)
> +=09=09=09curr_slice->ref_pic_list_reordering_flag[0] =3D 1;
> +=09=09else
> +=09=09=09curr_slice->ref_pic_list_reordering_flag[0] =3D 0;
> +
> +=09=09get_modification_cmd(reorder_cmd, curr_slice, 0);
> +=09}
> +
> +=09if (curr_slice->slice_type =3D=3D B_SLICE) {
> +=09=09reorder_cmd =3D &h264_ctx->dpb_param.mmco.l1_reorder_cmd[0];
> +=09=09/* 3:parsed by ucode, means no reorder needed */
> +=09=09if (reorder_cmd[0] !=3D 3)
> +=09=09=09curr_slice->ref_pic_list_reordering_flag[1] =3D 1;
> +=09=09else
> +=09=09=09curr_slice->ref_pic_list_reordering_flag[1] =3D 0;
> +
> +=09=09get_modification_cmd(reorder_cmd, curr_slice, 1);
> +=09}
> +
> +=09if (curr_slice->slice_type !=3D I_SLICE &&
> +=09    curr_slice->slice_type !=3D SI_SLICE &&
> +=09    curr_slice->ref_pic_list_reordering_flag[0] !=3D 0) {
> +=09=09copy_ref_list(h264_ctx, 0);
> +=09=09reorder_pics(h264_ctx, curr_slice, 0);
> +=09}
> +
> +=09if (curr_slice->slice_type =3D=3D B_SLICE &&
> +=09    curr_slice->ref_pic_list_reordering_flag[1] !=3D 0) {
> +=09=09copy_ref_list(h264_ctx, 1);
> +=09=09reorder_pics(h264_ctx, curr_slice, 1);
> +=09}
> +}
> +
> +static void h264_config_ref_lists(struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09struct v4l2_ctrl_h264_decode_params *decode =3D
> +=09    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
> +=09struct v4l2_ctrl_h264_sps *sps =3D
> +=09    (struct v4l2_ctrl_h264_sps *)ctrls->sps;
> +=09const struct v4l2_h264_dpb_entry *dpb =3D decode->dpb;
> +=09struct v4l2_h264_reflist_builder builder;
> +=09struct v4l2_h264_reference v4l2_p0_reflist[V4L2_H264_REF_LIST_LEN];
> +=09struct v4l2_h264_reference v4l2_b0_reflist[V4L2_H264_REF_LIST_LEN];
> +=09struct v4l2_h264_reference v4l2_b1_reflist[V4L2_H264_REF_LIST_LEN];
> +=09struct slice *curr_slice =3D &h264_ctx->mslice;
> +
> +=09if (decode->flags =3D=3D V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC)
> +=09=09return;
> +
> +=09v4l2_h264_init_reflist_builder(&builder, decode, sps, dpb);
> +=09dev_dbg(&ctx->dev->plat_dev->dev, "%s num_valid =3D %d", __func__,
> +=09=09builder.num_valid);
> +
> +=09if (curr_slice->slice_type =3D=3D P_SLICE &&
> +=09    (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_PFRAME)) {
> +=09=09v4l2_h264_build_p_ref_list(&builder, v4l2_p0_reflist);
> +=09=09config_p_reflist(h264_ctx, v4l2_p0_reflist, builder.num_valid);
> +=09} else if (curr_slice->slice_type =3D=3D B_SLICE &&
> +=09=09  (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_BFRAME)) {
> +=09=09v4l2_h264_build_b_ref_lists(&builder, v4l2_b0_reflist, v4l2_b1_ref=
list);
> +=09=09config_b_reflist(h264_ctx, v4l2_b0_reflist, v4l2_b1_reflist,
> +=09=09=09=09 builder.num_valid);
> +=09}
> +}
> +
> +static int allocate_canvas_pos(struct aml_h264_ctx *h264_ctx, int poc)
> +{
> +=09int i;
> +=09int ret =3D -1;
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +
> +=09for (i =3D 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
> +=09=09if (((h264_ctx->canvas_pos_map >> i) & 0x1) =3D=3D 0) {
> +=09=09=09h264_ctx->canvas_pos_map |=3D (1 << i);
> +=09=09=09h264_ctx->ref_canvas[i].poc =3D poc;
> +=09=09=09h264_ctx->ref_canvas[i].canvas_pos =3D i;
> +=09=09=09ret =3D i;
> +
> +=09=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09=09"%s i %d pos_poc %d\n", __func__, i,
> +=09=09=09=09h264_ctx->ref_canvas[i].poc);
> +=09=09=09break;
> +=09=09}
> +=09}
> +
> +=09return ret;
> +}
> +
> +static void release_canvas_pos(struct aml_h264_ctx *h264_ctx, int index)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +
> +=09if (index >=3D 0) {
> +=09=09if (index > V4L2_H264_NUM_DPB_ENTRIES) {
> +=09=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09=09"%s error, index %d is bigger than buf count %d\n",
> +=09=09=09=09__func__, index, h264_ctx->max_num_ref_frames);
> +=09=09} else {
> +=09=09=09if (((h264_ctx->canvas_pos_map >> index) & 0x1) =3D=3D
> +=09=09=09    0x1) {
> +=09=09=09=09h264_ctx->canvas_pos_map &=3D (~(1 << index));
> +=09=09=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09=09=09"%s canvas_pos index %d released poc %d, canvas_pos_map 0=
x%x\n",
> +=09=09=09=09=09__func__, index, h264_ctx->ref_canvas[index].poc,
> +=09=09=09=09=09h264_ctx->canvas_pos_map);
> +=09=09=09=09h264_ctx->ref_canvas[index].poc =3D INVALID_POC;
> +=09=09=09=09h264_ctx->ref_canvas[index].canvas_pos =3D -1;
> +=09=09=09}
> +=09=09}
> +=09}
> +}
> +
> +static int get_canvas_pos_by_poc(struct aml_h264_ctx *h264_ctx, int poc)
> +{
> +=09int i;
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09int ret_pos =3D -1;
> +
> +=09for (i =3D 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
> +=09=09if (((h264_ctx->canvas_pos_map >> i) & 0x1) &&
> +=09=09    h264_ctx->ref_canvas[i].poc =3D=3D poc) {
> +=09=09=09ret_pos =3D h264_ctx->ref_canvas[i].canvas_pos;
> +=09=09=09dev_dbg(&ctx->dev->plat_dev->dev, "%s canvas_pos %d\n",
> +=09=09=09=09__func__, ret_pos);
> +=09=09=09return ret_pos;
> +=09=09}
> +=09}
> +
> +=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09"%s error, no find canvas pos %d, poc %d\n", __func__, ret_pos, po=
c);
> +
> +=09return ret_pos;
> +}
> +
> +static void clear_unused_col_buf(struct aml_h264_ctx *h264_ctx,
> +=09=09=09=09 struct v4l2_ctrl_h264_decode_params *decode)
> +{
> +=09int i, col_poc;
> +
> +=09/* flush all col buffers when IDR */
> +=09if (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC) {
> +=09=09/* 32 : max index of co-locate buffer */
> +=09=09for (i =3D 0; i < 32; i++)
> +=09=09=09release_colocate_buf(h264_ctx, i);
> +=09=09for (i =3D 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++)
> +=09=09=09release_canvas_pos(h264_ctx, i);
> +=09=09return;
> +=09}
> +
> +=09for (i =3D 0; i < h264_ctx->colocated_buf_num; i++) {
> +=09=09if (!((h264_ctx->colocated_buf_map >> i) & 0x1))
> +=09=09=09continue;
> +=09=09col_poc =3D h264_ctx->colocated_buf_poc[i];
> +=09=09if (poc_is_in_dpb(col_poc, decode->dpb) !=3D 1)
> +=09=09=09release_colocate_buf(h264_ctx, i);
> +=09}
> +
> +=09for (i =3D 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
> +=09=09if (!((h264_ctx->canvas_pos_map >> i) & 0x1))
> +=09=09=09continue;
> +=09=09col_poc =3D h264_ctx->ref_canvas[i].poc;
> +=09=09if (poc_is_in_dpb(col_poc, decode->dpb) !=3D 1)
> +=09=09=09release_canvas_pos(h264_ctx, i);
> +=09}
> +}
> +
> +static int h264_config_ref_spec(struct aml_h264_ctx *h264_ctx,
> +=09=09=09=09struct aml_vdec_ctx *ctx, struct vb2_queue *vq,
> +=09=09=09=09struct h264_decode_buf_spec *buf_spec)
> +{
> +=09struct v4l2_h264_dpb_entry *dpb =3D buf_spec->dpb;
> +=09struct vb2_buffer *vb;
> +
> +=09if (!dpb || !(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09"reference entry without active DPB picture\n");
> +=09=09return -1;
> +=09}
> +
> +=09buf_spec->canvas_pos =3D
> +=09    get_canvas_pos_by_poc(h264_ctx, dpb->top_field_order_cnt);
> +=09if (buf_spec->canvas_pos < 0) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09"canvas_pos %d error\n", buf_spec->canvas_pos);
> +=09=09buf_spec->valid =3D 0;
> +=09=09return -1;
> +=09}
> +
> +=09vb =3D vb2_find_buffer(vq, dpb->reference_ts);
> +=09if (!vb) {
> +=09=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09=09"ref pic for ts %llu lost\n", dpb->reference_ts);
> +=09=09buf_spec->valid =3D 0;
> +=09=09return -1;
> +=09}
> +
> +=09buf_spec->y_dma_addr =3D vb2_dma_contig_plane_dma_addr(vb, 0);
> +=09if (ctx->pix_fmt[AML_FMT_DST].num_planes > 1)
> +=09=09buf_spec->c_dma_addr =3D vb2_dma_contig_plane_dma_addr(vb, 1);
> +=09else
> +=09=09buf_spec->c_dma_addr =3D
> +=09=09    buf_spec->y_dma_addr + ctx->pic_info.fb_size[0];
> +
> +=09dev_dbg(&ctx->dev->plat_dev->dev,
> +=09=09"config canvas for poc %d canvas %d y_dma_addr %pad c_dma_addr %pa=
d\n",
> +=09=09dpb->top_field_order_cnt, buf_spec->canvas_pos,
> +=09=09&buf_spec->y_dma_addr, &buf_spec->c_dma_addr);
> +=09buf_spec->valid =3D 1;
> +
> +=09return 0;
> +}
> +
> +static int h264_config_decode_spec(struct aml_vdec_hw *hw, struct aml_vd=
ec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)hw->curr_ctx=
;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09struct v4l2_ctrl_h264_decode_params *decode =3D
> +=09    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
> +=09struct vb2_buffer *vb;
> +=09struct vb2_v4l2_buffer *vb2_v4l2;
> +=09struct vb2_queue *vq;
> +=09int i;
> +
> +=09clear_unused_col_buf(h264_ctx, decode);
> +
> +=09vb2_v4l2 =3D v4l2_m2m_next_dst_buf(ctx->m2m_ctx);
> +=09if (!vb2_v4l2) {
> +=09=09dev_err(&ctx->dev->plat_dev->dev,
> +=09=09=09"no capture buffer available for current frame\n");
> +=09=09return -1;
> +=09}
> +=09vb =3D &vb2_v4l2->vb2_buf;
> +
> +=09h264_ctx->curr_spec.y_dma_addr =3D vb2_dma_contig_plane_dma_addr(vb, =
0);
> +=09if (ctx->pix_fmt[AML_FMT_DST].num_planes > 1)
> +=09=09h264_ctx->curr_spec.c_dma_addr =3D
> +=09=09    vb2_dma_contig_plane_dma_addr(vb, 1);
> +=09else
> +=09=09h264_ctx->curr_spec.c_dma_addr =3D
> +=09=09    h264_ctx->curr_spec.y_dma_addr + ctx->pic_info.fb_size[0];
> +=09h264_ctx->curr_spec.canvas_pos =3D
> +=09    allocate_canvas_pos(h264_ctx, decode->top_field_order_cnt);
> +=09if (h264_ctx->curr_spec.canvas_pos < 0) {
> +=09=09dev_err(&ctx->dev->plat_dev->dev, "curr_spec.canvas error\n");
> +=09=09return -1;
> +=09}
> +
> +=09if (decode->nal_ref_idc)
> +=09=09h264_ctx->curr_spec.col_buf_index =3D
> +=09=09    allocate_colocate_buf(h264_ctx,
> +=09=09=09=09=09  decode->top_field_order_cnt);
> +=09else
> +=09=09h264_ctx->curr_spec.col_buf_index =3D -1;
> +=09h264_ctx->curr_spec.poc =3D decode->top_field_order_cnt;
> +
> +=09h264_config_ref_lists(ctx);
> +
> +=09vq =3D v4l2_m2m_get_vq(ctx->m2m_ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLA=
NE);
> +
> +=09/*
> +=09 * Iterate the reference lists entry by entry rather than by DPB
> +=09 * slot: the same DPB entry may appear multiple times in a list and
> +=09 * every occurrence must be programmed with fresh DMA addresses.
> +=09 */
> +=09for (i =3D 0; i < h264_ctx->list_size[0]; i++) {
> +=09=09if (h264_config_ref_spec(h264_ctx, ctx, vq,
> +=09=09=09=09=09 &h264_ctx->ref_list0[i]))
> +=09=09=09continue;
> +=09}
> +
> +=09for (i =3D 0; i < h264_ctx->list_size[1]; i++) {
> +=09=09if (h264_config_ref_spec(h264_ctx, ctx, vq,
> +=09=09=09=09=09 &h264_ctx->ref_list1[i]))
> +=09=09=09continue;
> +=09}
> +
> +=09return 0;
> +}
> +
> +static int get_poc_by_canvas_pos(struct aml_h264_ctx *h264_ctx, int canv=
as_pos)
> +{
> +=09int i;
> +
> +=09for (i =3D 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
> +=09=09if (((h264_ctx->canvas_pos_map >> i) & 0x1) &&
> +=09=09    h264_ctx->ref_canvas[i].canvas_pos =3D=3D canvas_pos)
> +=09=09=09return h264_ctx->ref_canvas[i].poc;
> +=09}
> +=09return -1;
> +}
> +
> +static struct v4l2_h264_dpb_entry *get_dpb_by_poc(struct v4l2_ctrl_h264_=
decode_params *decode,
> +=09=09=09=09=09=09  int poc)
> +{
> +=09int i;
> +
> +=09for (i =3D 0; i < V4L2_H264_NUM_DPB_ENTRIES; i++) {
> +=09=09if (decode->dpb[i].top_field_order_cnt =3D=3D poc)
> +=09=09=09return &decode->dpb[i];
> +=09}
> +=09return NULL;
> +}
> +
> +static int h264_config_decode_buf(struct aml_vdec_hw *hw,
> +=09=09=09=09  struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)hw->curr_ctx=
;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +=09struct v4l2_ctrl_h264_decode_params *decode =3D
> +=09    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
> +=09unsigned int canvas_adr;
> +=09unsigned int ref_cfg;
> +=09unsigned int ref_cfg_once =3D 0;
> +=09struct slice *curr_slice =3D &h264_ctx->mslice;
> +=09unsigned int type_cfg =3D 0x3;=09/* 0x3: frame type */
> +=09unsigned int colocate_adr_offset =3D 0;
> +=09unsigned int colocate_wr_adr;
> +=09unsigned int info0;
> +=09unsigned int info1;
> +=09unsigned int info2;
> +=09int i, j;
> +=09int h264_buffer_info_data_write_count =3D 0;
> +=09u8 canvas_pos;
> +=09u8 use_mode_8x8_flag;
> +=09u32 reg_val;
> +
> +=09regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC_IDX_RESET, 0);
> +=09regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->top_field_or=
der_cnt);
> +=09regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->top_field_or=
der_cnt);
> +=09regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->bottom_field=
_order_cnt);
> +=09regmap_write(hw->map[DOS_BUS], CURR_CANVAS_CTRL, h264_ctx->curr_spec.=
canvas_pos << 24);
> +=09regmap_read(hw->map[DOS_BUS], CURR_CANVAS_CTRL, &canvas_adr);
> +=09canvas_adr &=3D 0xffffff;
> +=09dev_dbg(hw->dev, "canvas_pos =3D %d canvas_adr 0x%x\n",
> +=09=09h264_ctx->curr_spec.canvas_pos, canvas_adr);
> +
> +=09regmap_write(hw->map[DOS_BUS], REC_CANVAS_ADDR, canvas_adr);
> +=09regmap_write(hw->map[DOS_BUS], DBKR_CANVAS_ADDR, canvas_adr);
> +=09regmap_write(hw->map[DOS_BUS], DBKW_CANVAS_ADDR, canvas_adr);
> +
> +=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 16);
> +
> +=09for (j =3D 0; j < (V4L2_H264_NUM_DPB_ENTRIES + 1); j++) {
> +=09=09int poc;
> +=09=09struct v4l2_h264_dpb_entry *dpb =3D NULL;
> +
> +=09=09info0 =3D 0;
> +=09=09info1 =3D 0;
> +=09=09info2 =3D 0;
> +
> +=09=09poc =3D get_poc_by_canvas_pos(h264_ctx, j);
> +=09=09if (poc =3D=3D decode->top_field_order_cnt) {
> +=09=09=09info0 =3D 0xf480 | 0xf;
> +=09=09=09info1 =3D decode->top_field_order_cnt;
> +=09=09=09info2 =3D decode->bottom_field_order_cnt;
> +=09=09=09if (decode->bottom_field_order_cnt <
> +=09=09=09    decode->top_field_order_cnt)
> +=09=09=09=09info0 |=3D 0x100;
> +=09=09} else {
> +=09=09=09dpb =3D get_dpb_by_poc(decode, poc);
> +=09=09=09if (dpb && (dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
> +=09=09=09=09info0 =3D 0xf480;
> +=09=09=09=09if (dpb->bottom_field_order_cnt <
> +=09=09=09=09    dpb->top_field_order_cnt)
> +=09=09=09=09=09info0 |=3D 0x100;
> +=09=09=09=09info1 =3D dpb->top_field_order_cnt;
> +=09=09=09=09info2 =3D dpb->bottom_field_order_cnt;
> +=09=09=09=09if (dpb->flags &
> +=09=09=09=09    V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM)
> +=09=09=09=09=09info0 |=3D ((1 << 5) | (1 << 4));
> +=09=09=09}
> +=09=09}
> +
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info0);
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info1);
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info2);
> +=09}
> +
> +=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 0);
> +=09/* when frame width <=3D 256, Disable DDR_BYTE64_CACHE */
> +=09if (ctx->pic_info.coded_width <=3D 256) {
> +=09=09regmap_update_bits(hw->map[DOS_BUS], IQIDCT_CONTROL, (1 << 16), (1=
 << 16));
> +=09=09regmap_write(hw->map[DOS_BUS], DCAC_DDR_BYTE64_CTL,
> +=09=09=09     (read_dos_reg(hw, DCAC_DDR_BYTE64_CTL) & (~0xf)) | 0xa);
> +=09} else {
> +=09=09regmap_update_bits(hw->map[DOS_BUS], IQIDCT_CONTROL, (1 << 16), 0)=
;
> +=09=09regmap_write(hw->map[DOS_BUS], DCAC_DDR_BYTE64_CTL,
> +=09=09=09     (read_dos_reg(hw, DCAC_DDR_BYTE64_CTL) & (~0xf)));
> +=09}
> +
> +=09ref_cfg =3D 0;
> +=09j =3D 0;
> +
> +=09for (i =3D 0; i < h264_ctx->list_size[0]; i++) {
> +=09=09if (!h264_ctx->ref_list0[i].valid)
> +=09=09=09continue;
> +=09=09canvas_pos =3D h264_ctx->ref_list0[i].canvas_pos;
> +=09=09/* bit 0:3 canvas_pos bit 5:6 frame struct cfg */
> +=09=09ref_cfg_once =3D (canvas_pos & 0x1f) | (type_cfg << 5);
> +=09=09ref_cfg <<=3D 8;
> +=09=09ref_cfg |=3D ref_cfg_once;
> +=09=09j++;
> +
> +=09=09if (j =3D=3D 4) {
> +=09=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA,
> +=09=09=09=09     ref_cfg);
> +=09=09=09dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n",
> +=09=09=09=09ref_cfg);
> +=09=09=09h264_buffer_info_data_write_count++;
> +=09=09=09j =3D 0;
> +=09=09}
> +=09}
> +
> +=09if (j !=3D 0) {
> +=09=09while (j !=3D 4) {
> +=09=09=09ref_cfg <<=3D 8;
> +=09=09=09ref_cfg |=3D ref_cfg_once;
> +=09=09=09j++;
> +=09=09}
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
> +=09=09dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
> +=09=09h264_buffer_info_data_write_count++;
> +=09}
> +=09ref_cfg =3D (ref_cfg_once << 24) | (ref_cfg_once << 16) |
> +=09    (ref_cfg_once << 8) | ref_cfg_once;
> +=09for (j =3D h264_buffer_info_data_write_count; j < 8; j++) {
> +=09=09dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
> +=09}
> +
> +=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 8);
> +=09j =3D 0;
> +=09ref_cfg =3D 0;
> +
> +=09for (i =3D 0; i < h264_ctx->list_size[1]; i++) {
> +=09=09if (!h264_ctx->ref_list1[i].valid)
> +=09=09=09continue;
> +=09=09canvas_pos =3D h264_ctx->ref_list1[i].canvas_pos;
> +=09=09ref_cfg_once =3D (canvas_pos & 0x1f) | (type_cfg << 5);
> +=09=09ref_cfg <<=3D 8;
> +=09=09ref_cfg |=3D ref_cfg_once;
> +=09=09j++;
> +
> +=09=09if (j =3D=3D 4) {
> +=09=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
> +=09=09=09dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
> +=09=09=09j =3D 0;
> +=09=09}
> +=09}
> +
> +=09if (j !=3D 0) {
> +=09=09while (j !=3D 4) {
> +=09=09=09ref_cfg <<=3D 8;
> +=09=09=09ref_cfg |=3D ref_cfg_once;
> +=09=09=09j++;
> +=09=09}
> +=09=09dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
> +=09=09regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
> +=09}
> +
> +=09if (get_flag(ctrls->sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) &&
> +=09    get_flag(ctrls->sps->flags, V4L2_H264_SPS_FLAG_DIRECT_8X8_INFEREN=
CE))
> +=09=09use_mode_8x8_flag =3D 1;
> +=09else
> +=09=09use_mode_8x8_flag =3D 0;
> +
> +=09read_poll_timeout(read_dos_reg, reg_val,
> +=09=09=09  !(reg_val & 0x800),
> +=09=09=09  10, 0, true, hw, H264_CO_MB_RW_CTL);
> +
> +=09/* col buf for curr frame */
> +=09colocate_adr_offset =3D COL_SIZE_FOR_ONE_MB;
> +=09if (use_mode_8x8_flag)
> +=09=09colocate_adr_offset >>=3D 2;
> +=09colocate_adr_offset *=3D curr_slice->first_mb_in_slice;
> +
> +=09if (h264_ctx->curr_spec.col_buf_index >=3D 0 &&
> +=09    h264_ctx->curr_spec.col_buf_index < h264_ctx->colocated_buf_num) =
{
> +=09    /* collated_cma_addr is limited to 32bit by flag GFP_DMA32 when a=
llocated */
> +=09=09colocate_wr_adr =3D (unsigned int)h264_ctx->collated_cma_addr +
> +=09=09    ((h264_ctx->one_col_buf_size *
> +=09=09      h264_ctx->curr_spec.col_buf_index) >> (use_mode_8x8_flag ? 2=
 : 0));
> +=09=09if (colocate_adr_offset > h264_ctx->one_col_buf_size ||
> +=09=09    colocate_wr_adr + h264_ctx->one_col_buf_size >
> +=09=09    (unsigned int)h264_ctx->collated_cma_addr_end) {
> +=09=09=09dev_err(hw->dev,
> +=09=09=09=09"Error, colocate buf is not enough, index is %d\n",
> +=09=09=09=09h264_ctx->curr_spec.col_buf_index);
> +=09=09=09return -1;
> +=09=09}
> +=09=09regmap_write(hw->map[DOS_BUS], H264_CO_MB_WR_ADDR,
> +=09=09=09     (colocate_wr_adr + colocate_adr_offset));
> +=09=09dev_dbg(hw->dev, "col buffer addr =3D 0x%x col_buf_index %d\n",
> +=09=09=09(colocate_wr_adr + colocate_adr_offset),
> +=09=09=09h264_ctx->curr_spec.col_buf_index);
> +=09} else {
> +=09=09regmap_write(hw->map[DOS_BUS], H264_CO_MB_WR_ADDR, 0xffffffff);
> +=09=09dev_dbg(hw->dev, "col buffer addr =3D 0xffffffff\n");
> +=09}
> +
> +=09if (h264_ctx->list_size[1] > 0) {
> +=09=09struct h264_decode_buf_spec *colocate_pic =3D
> +=09=09    &h264_ctx->ref_list1[0];
> +=09=09struct h264_decode_buf_spec *curr_pic =3D &h264_ctx->curr_spec;
> +=09=09int l10_structure =3D 2;=09/* for pic struct =3D=3D FRAME, default=
 to 2 */
> +=09=09int cur_colocate_ref_type;
> +=09=09unsigned int colocate_rd_adr;
> +=09=09unsigned int colocate_rd_adr_offset =3D 0;
> +=09=09unsigned int val;
> +
> +=09=09cur_colocate_ref_type =3D
> +=09=09    (abs(curr_pic->poc - colocate_pic->dpb->top_field_order_cnt) <
> +=09=09     abs(curr_pic->poc - colocate_pic->dpb->bottom_field_order_cnt=
)) ? 0 : 1;
> +=09=09colocate_rd_adr_offset =3D COL_SIZE_FOR_ONE_MB;
> +=09=09if (use_mode_8x8_flag)
> +=09=09=09colocate_rd_adr_offset >>=3D 2;
> +
> +=09=09colocate_rd_adr_offset *=3D curr_slice->first_mb_in_slice;
> +=09=09if (colocate_pic->col_buf_index >=3D 0 &&
> +=09=09    colocate_pic->col_buf_index < h264_ctx->colocated_buf_num) {
> +=09=09    /* collated_cma_addr is limited to 32bit by flag GFP_DMA32 whe=
n allocated */
> +=09=09=09colocate_rd_adr =3D (unsigned int)h264_ctx->collated_cma_addr +
> +=09=09=09    ((h264_ctx->one_col_buf_size *
> +=09=09=09      colocate_pic->col_buf_index) >> (use_mode_8x8_flag
> +=09=09=09=09=09=09=09       ? 2 : 0));
> +=09=09=09if (colocate_rd_adr_offset > h264_ctx->one_col_buf_size ||
> +=09=09=09    colocate_rd_adr + h264_ctx->one_col_buf_size >
> +=09=09=09    (unsigned int)h264_ctx->collated_cma_addr_end) {
> +=09=09=09=09dev_err(hw->dev,
> +=09=09=09=09=09"Error, colocate rd buf is not enough, index is %d\n",
> +=09=09=09=09=09colocate_pic->col_buf_index);
> +=09=09=09=09return -1;
> +=09=09=09}
> +=09=09=09val  =3D ((colocate_rd_adr_offset + colocate_rd_adr) >> 3) |
> +=09=09=09=09(cur_colocate_ref_type << 29) |
> +=09=09=09=09(l10_structure << 30);
> +=09=09=09regmap_write(hw->map[DOS_BUS], H264_CO_MB_RD_ADDR, val);
> +=09=09} else {
> +=09=09=09dev_err
> +=09=09=09    (hw->dev,
> +=09=09=09     "Error, reference pic has no colocated buf poc %d\n",
> +=09=09=09     curr_pic->poc);
> +=09=09=09return -1;
> +=09=09}
> +=09}
> +
> +=09return 0;
> +}
> +
> +static int get_canvas_index(struct aml_vdec_hw *hw, struct aml_vdec_ctx =
*ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)hw->curr_ctx=
;
> +=09int i, ret;
> +=09struct h264_decode_buf_spec *buf;
> +
> +=09ret =3D config_decode_canvas(hw, &h264_ctx->curr_spec,
> +=09=09=09=09   h264_ctx->mb_width, h264_ctx->mb_height);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09if (h264_ctx->list_size[0] > 0) {
> +=09=09for (i =3D 0; i < h264_ctx->list_size[0]; i++) {
> +=09=09=09buf =3D &h264_ctx->ref_list0[i];
> +=09=09=09ret =3D config_decode_canvas(hw, buf, h264_ctx->mb_width,
> +=09=09=09=09=09=09   h264_ctx->mb_height);
> +=09=09=09if (ret) {
> +=09=09=09=09buf->valid =3D 0;
> +=09=09=09=09continue;
> +=09=09=09}
> +=09=09}
> +=09}
> +
> +=09if (h264_ctx->list_size[1] > 0) {
> +=09=09for (i =3D 0; i < h264_ctx->list_size[1]; i++) {
> +=09=09=09buf =3D &h264_ctx->ref_list1[i];
> +=09=09=09ret =3D config_decode_canvas(hw, buf, h264_ctx->mb_width,
> +=09=09=09=09=09=09   h264_ctx->mb_height);
> +=09=09=09if (ret) {
> +=09=09=09=09buf->valid =3D 0;
> +=09=09=09=09continue;
> +=09=09=09}
> +=09=09}
> +=09}
> +
> +=09return 0;
> +}
> +
> +static void release_canvas_index(struct aml_vdec_hw *hw,
> +=09=09=09=09 struct h264_decode_buf_spec *buf)
> +{
> +=09if (!buf->canvas_allocated)
> +=09=09return;
> +
> +=09dev_dbg(hw->dev, "free y_canvas %d uv_canvas %d\n",
> +=09=09buf->y_canvas_index, buf->u_canvas_index);
> +=09meson_canvas_free(hw->canvas, buf->y_canvas_index);
> +=09meson_canvas_free(hw->canvas, buf->u_canvas_index);
> +=09buf->canvas_allocated =3D 0;
> +}
> +
> +static void h264_release_decode_spec(struct aml_vdec_hw *hw, struct aml_=
vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)hw->curr_ctx=
;
> +=09int i;
> +=09struct h264_decode_buf_spec *buf;
> +
> +=09release_canvas_index(hw, &h264_ctx->curr_spec);
> +=09if (h264_ctx->list_size[0] > 0) {
> +=09=09for (i =3D 0; i < h264_ctx->list_size[0]; i++) {
> +=09=09=09buf =3D &h264_ctx->ref_list0[i];
> +=09=09=09buf->valid =3D 0;
> +=09=09=09if (buf->used) {
> +=09=09=09=09buf->dpb =3D NULL;
> +=09=09=09=09release_canvas_index(hw, buf);
> +=09=09=09=09buf->used =3D 0;
> +=09=09=09}
> +=09=09}
> +=09=09h264_ctx->list_size[0] =3D 0;
> +=09}
> +
> +=09if (h264_ctx->list_size[1] > 0) {
> +=09=09for (i =3D 0; i < h264_ctx->list_size[1]; i++) {
> +=09=09=09buf =3D &h264_ctx->ref_list1[i];
> +=09=09=09buf->valid =3D 0;
> +=09=09=09if (buf->used) {
> +=09=09=09=09buf->dpb =3D NULL;
> +=09=09=09=09release_canvas_index(hw, buf);
> +=09=09=09=09buf->used =3D 0;
> +=09=09=09}
> +=09=09}
> +=09=09h264_ctx->list_size[1] =3D 0;
> +=09}
> +}
> +
> +static void save_reg_status(struct aml_h264_ctx *h264_ctx)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +
> +=09regmap_read(hw->map[DOS_BUS], IQIDCT_CONTROL, &h264_ctx->reg_iqidct_c=
ontrol);
> +=09h264_ctx->reg_iqidct_control_init_flag =3D 1;
> +=09regmap_read(hw->map[DOS_BUS], VCOP_CTRL_REG, &h264_ctx->reg_vcop_ctrl=
_reg);
> +=09regmap_read(hw->map[DOS_BUS], RV_AI_MB_COUNT, &h264_ctx->reg_rv_ai_mb=
_count);
> +=09regmap_read(hw->map[DOS_BUS], VLD_DECODE_CONTROL, &h264_ctx->vld_dec_=
control);
> +}
> +
> +static void h264_get_slice_params(struct aml_h264_ctx *h264_ctx)
> +{
> +=09struct slice *curr_slice =3D &h264_ctx->mslice;
> +
> +=09memset(curr_slice, 0, sizeof(struct slice));
> +=09/* parsed by ucode */
> +=09switch (h264_ctx->dpb_param.l.data[SLICE_TYPE]) {
> +=09case I_Slice:
> +=09=09curr_slice->slice_type =3D I_SLICE;
> +=09=09break;
> +=09case P_Slice:
> +=09=09curr_slice->slice_type =3D P_SLICE;
> +=09=09break;
> +=09case B_Slice:
> +=09=09curr_slice->slice_type =3D B_SLICE;
> +=09=09break;
> +=09default:
> +=09=09curr_slice->slice_type =3D MAX_SLICE_TYPES;
> +=09=09break;
> +=09}
> +
> +=09curr_slice->first_mb_in_slice =3D
> +=09    h264_ctx->dpb_param.l.data[FIRST_MB_IN_SLICE];
> +=09curr_slice->num_ref_idx_l0 =3D
> +=09    h264_ctx->dpb_param.dpb.num_ref_idx_l0_active_minus1 + 1;
> +=09curr_slice->num_ref_idx_l1 =3D
> +=09    h264_ctx->dpb_param.dpb.num_ref_idx_l1_active_minus1 + 1;
> +=09curr_slice->frame_num =3D h264_ctx->ctrl_ref.decode->frame_num;
> +}
> +
> +static inline void error_handle_threaded_isr(struct aml_vdec_ctx *ctx,
> +=09=09=09=09=09     struct aml_vdec_hw *hw,
> +=09=09=09=09=09     bool buf_allocated)
> +{
> +=09if (buf_allocated)
> +=09=09h264_release_decode_spec(hw, ctx);
> +
> +=09ctx->int_cond =3D 1;
> +=09ctx->curr_frm_err_flag =3D 1;
> +=09aml_stop_vdec_hw(hw);
> +=09wake_up_interruptible(&ctx->queue);
> +}
> +
> +static irqreturn_t h264_isr(int irq, void *priv)
> +{
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +
> +=09regmap_write(dev->dec_hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_CLR_REG, 1)=
;
> +
> +=09return IRQ_WAKE_THREAD;
> +}
> +
> +static irqreturn_t h264_threaded_isr_func(int irq, void *priv)
> +{
> +=09u32 dec_status;
> +=09struct aml_vdec_dev *dev =3D (struct aml_vdec_dev *)priv;
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)dev->dec_hw-=
>curr_ctx;
> +=09struct aml_vdec_ctx *ctx =3D (struct aml_vdec_ctx *)h264_ctx->v4l2_ct=
x;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(dev);
> +=09unsigned short *p =3D (unsigned short *)h264_ctx->lmem_addr;
> +=09int i, ii;
> +
> +=09regmap_read(hw->map[DOS_BUS], DPB_STATUS_REG, &dec_status);
> +=09h264_ctx->dec_status =3D dec_status;
> +=09dev_dbg
> +=09    (&dev->plat_dev->dev,
> +=09     "%s, dec_status 0x%x VIFF_BIT_CNT 0x%x MBY_MBX 0x%x VLD_SHIFT_ST=
ATUS 0x%x\n",
> +=09     __func__, dec_status, read_dos_reg(hw, VIFF_BIT_CNT),
> +=09     read_dos_reg(hw, MBY_MBX), read_dos_reg(hw, VLD_SHIFT_STATUS));
> +
> +=09regmap_read(hw->map[DOS_BUS], AV_SCRATCH_F, &h264_ctx->save_avscratch=
_f);
> +
> +=09switch (dec_status) {
> +=09case H264_SLICE_HEADER_DONE:
> +=09=09for (i =3D 0; i < 0x400; i +=3D 4)
> +=09=09=09for (ii =3D 0; ii < 4; ii++)
> +=09=09=09=09h264_ctx->dpb_param.l.data[i + ii] =3D p[i + 3 - ii];
> +=09=09save_reg_status(h264_ctx);
> +=09=09h264_get_slice_params(h264_ctx);
> +=09=09if (h264_ctx->mslice.first_mb_in_slice !=3D 0)
> +=09=09=09h264_release_decode_spec(hw, ctx);
> +
> +=09=09if (h264_config_decode_spec(hw, ctx) < 0) {
> +=09=09=09error_handle_threaded_isr(ctx, hw, false);
> +=09=09=09goto irq_handled;
> +=09=09}
> +
> +=09=09h264_reorder_reflists(h264_ctx);
> +=09=09if (get_canvas_index(hw, ctx) < 0) {
> +=09=09=09error_handle_threaded_isr(ctx, hw, true);
> +=09=09=09goto irq_handled;
> +=09=09}
> +
> +=09=09if (h264_config_decode_buf(hw, ctx) < 0) {
> +=09=09=09error_handle_threaded_isr(ctx, hw, true);
> +=09=09=09goto irq_handled;
> +=09=09}
> +=09=09if (h264_ctx->new_pic_flag =3D=3D 1) {
> +=09=09=09regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_DECO=
DE_NEWPIC);
> +=09=09=09dev_dbg(&dev->plat_dev->dev, "action decode new pic\n");
> +=09=09=09h264_ctx->new_pic_flag =3D 0;
> +=09=09} else {
> +=09=09=09regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_DECO=
DE_SLICE);
> +=09=09=09dev_dbg(&dev->plat_dev->dev, "action decode new slice\n");
> +=09=09}
> +=09=09break;
> +=09case H264_SLICE_DATA_DONE:
> +=09=09h264_release_decode_spec(hw, ctx);
> +=09=09h264_ctx->decode_pic_count++;
> +=09=09ctx->int_cond =3D 1;
> +=09=09aml_stop_vdec_hw(hw);
> +=09=09wake_up_interruptible(&ctx->queue);
> +=09=09break;
> +=09default:
> +=09=09error_handle_threaded_isr(ctx, hw, true);
> +=09=09break;
> +=09}
> +irq_handled:
> +=09return IRQ_HANDLED;
> +}
> +
> +static int h264_restore_hw_ctx(struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +
> +=09regmap_write(hw->map[DOS_BUS], POWER_CTL_VLD,
> +=09=09     (read_dos_reg(hw, POWER_CTL_VLD) | (0 << 10) | (1 << 9) | (1 =
<< 6)));
> +
> +=09regmap_write(hw->map[DOS_BUS], PSCALE_CTRL, 0);
> +
> +=09/* clear mailbox interrupt */
> +=09regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_CLR_REG, 1);
> +
> +=09/* enable mailbox interrupt */
> +=09regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_MASK, 1);
> +
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 17), (1 =
<< 17));
> +=09if (ctx->dec_fmt[AML_FMT_DST].fourcc =3D=3D V4L2_PIX_FMT_NV21 ||
> +=09    ctx->dec_fmt[AML_FMT_DST].fourcc =3D=3D V4L2_PIX_FMT_NV21M)
> +=09=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL,
> +=09=09=09=09   (1 << 16), (1 << 16));
> +=09else
> +=09=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 16), =
0);
> +
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL,
> +=09=09=09   (0xbf << 24), (0xbf << 24));
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (0xbf << 24), =
0);
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 31), 0);
> +
> +=09regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_MUX_CTRL, (1 << 31),=
 0);
> +=09regmap_write(hw->map[DOS_BUS], MDEC_EXTIF_CFG1, 0);
> +=09regmap_write(hw->map[DOS_BUS], MDEC_PIC_DC_THRESH, 0x404038aa);
> +
> +=09regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, 0);
> +
> +=09regmap_write(hw->map[DOS_BUS], LMEM_DUMP_ADR, h264_ctx->lmem_phy_addr=
);
> +=09regmap_write(hw->map[DOS_BUS], FRAME_COUNTER_REG, h264_ctx->decode_pi=
c_count);
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_8, h264_ctx->workspace_offs=
et);
> +
> +=09regmap_write(hw->map[DOS_BUS], AV_SCRATCH_F,
> +=09=09     ((h264_ctx->save_avscratch_f & 0xffffffc3) | (1 << 4)));
> +=09regmap_update_bits(hw->map[DOS_BUS], AV_SCRATCH_F, (1 << 6), 0);
> +
> +=09regmap_write(hw->map[DOS_BUS], MDEC_PIC_DC_THRESH, 0x404038aa);
> +
> +=09if (h264_ctx->reg_iqidct_control_init_flag =3D=3D 0)
> +=09=09regmap_write(hw->map[DOS_BUS], IQIDCT_CONTROL, 0x200);
> +
> +=09if (h264_ctx->reg_iqidct_control)
> +=09=09regmap_write(hw->map[DOS_BUS], IQIDCT_CONTROL, h264_ctx->reg_iqidc=
t_control);
> +
> +=09if (h264_ctx->reg_vcop_ctrl_reg)
> +=09=09regmap_write(hw->map[DOS_BUS], VCOP_CTRL_REG, h264_ctx->reg_vcop_c=
trl_reg);
> +
> +=09if (h264_ctx->vld_dec_control)
> +=09=09regmap_write(hw->map[DOS_BUS], VLD_DECODE_CONTROL, h264_ctx->vld_d=
ec_control);
> +
> +=09dev_dbg
> +=09    (hw->dev,
> +=09     "IQIDCT_CONTROL =3D 0x%x, VCOP_CTRL_REG 0x%x VLD_DECODE_CONTROL =
0x%x\n",
> +=09     read_dos_reg(hw, IQIDCT_CONTROL), read_dos_reg(hw, VCOP_CTRL_REG=
),
> +=09     read_dos_reg(hw, VLD_DECODE_CONTROL));
> +
> +=09return 0;
> +}
> +
> +static void *aml_h264_get_ctrl(struct v4l2_ctrl_handler *hdl, u32 id)
> +{
> +=09struct v4l2_ctrl *ctrl;
> +
> +=09ctrl =3D v4l2_ctrl_find(hdl, id);
> +=09return ctrl ? ctrl->p_cur.p : NULL;
> +}
> +
> +static int aml_h264_get_stateless_ctrl_ref(struct aml_h264_ctx *h264_ctx=
)
> +{
> +=09struct aml_vdec_ctx *ctx =3D h264_ctx->v4l2_ctx;
> +=09struct vdec_h264_stateless_ctrl_ref *ctrls =3D &h264_ctx->ctrl_ref;
> +
> +=09ctrls->sps =3D
> +=09=09(struct v4l2_ctrl_h264_sps *)aml_h264_get_ctrl(&ctx->ctrl_handler,
> +=09=09=09V4L2_CID_STATELESS_H264_SPS);
> +=09if (WARN_ON(!ctrls->sps))
> +=09=09return -EINVAL;
> +
> +=09ctrls->pps =3D
> +=09=09(struct v4l2_ctrl_h264_pps *)aml_h264_get_ctrl(&ctx->ctrl_handler,
> +=09=09=09V4L2_CID_STATELESS_H264_PPS);
> +=09if (WARN_ON(!ctrls->pps))
> +=09=09return -EINVAL;
> +
> +=09ctrls->decode =3D
> +=09=09(struct v4l2_ctrl_h264_decode_params *)aml_h264_get_ctrl(&ctx->ctr=
l_handler,
> +=09=09=09V4L2_CID_STATELESS_H264_DECODE_PARAMS);
> +=09if (WARN_ON(!ctrls->decode))
> +=09=09return -EINVAL;
> +
> +=09ctrls->scaling =3D
> +=09=09(struct v4l2_ctrl_h264_scaling_matrix *)aml_h264_get_ctrl(&ctx->ct=
rl_handler,
> +=09=09=09V4L2_CID_STATELESS_H264_SCALING_MATRIX);
> +=09if (WARN_ON(!ctrls->scaling))
> +=09=09return -EINVAL;
> +
> +=09return 0;
> +}
> +
> +int aml_h264_init(void *priv)
> +{
> +=09struct aml_vdec_ctx *ctx =3D (struct aml_vdec_ctx *)priv;
> +=09struct aml_vdec_hw *dec_hw;
> +=09struct aml_h264_ctx *h264_ctx;
> +=09int ret =3D 0;
> +
> +=09h264_ctx =3D kzalloc_obj(*h264_ctx, GFP_KERNEL);
> +=09if (!h264_ctx)
> +=09=09return -ENOMEM;
> +
> +=09h264_ctx->v4l2_ctx =3D ctx;
> +=09dec_hw =3D vdec_get_hw(ctx->dev);
> +=09if (!dec_hw) {
> +=09=09ret =3D -1;
> +=09=09goto err_alloc_lmem;
> +=09}
> +
> +=09h264_ctx->mc_cpu_loaded =3D false;
> +=09dec_hw->hw_ops.irq_handler =3D h264_isr;
> +=09dec_hw->hw_ops.irq_threaded_func =3D h264_threaded_isr_func;
> +
> +=09h264_ctx->lmem_addr =3D dma_alloc_coherent(dec_hw->dev, LMEM_DUMP_SIZ=
E,
> +=09=09=09=09=09=09 &h264_ctx->lmem_phy_addr,
> +=09=09=09=09=09=09 GFP_KERNEL);
> +=09if (!h264_ctx->lmem_addr) {
> +=09=09ret =3D -ENOMEM;
> +=09=09goto err_alloc_lmem;
> +=09}
> +
> +=09h264_ctx->cma_alloc_vaddr =3D
> +=09    dma_alloc_coherent(dec_hw->dev, V_BUF_ADDR_OFFSET,
> +=09=09=09       &h264_ctx->cma_alloc_addr, GFP_KERNEL);
> +=09if (!h264_ctx->cma_alloc_vaddr) {
> +=09=09ret =3D -ENOMEM;
> +=09=09goto err_alloc_workspace;
> +=09}
> +
> +=09h264_ctx->workspace_offset =3D h264_ctx->cma_alloc_addr + DCAC_READ_M=
ARGIN;
> +=09h264_ctx->workspace_vaddr =3D h264_ctx->cma_alloc_vaddr + DCAC_READ_M=
ARGIN;
> +
> +=09ctx->codec_priv =3D h264_ctx;
> +=09h264_ctx->col_buf_alloc_size =3D 0;
> +=09h264_ctx->init_flag =3D 0;
> +=09h264_ctx->new_pic_flag =3D 0;
> +=09h264_ctx->param_set =3D 0;
> +=09h264_ctx->reg_iqidct_control_init_flag =3D 0;
> +=09h264_ctx->decode_pic_count =3D 0;
> +
> +=09return 0;
> +
> +err_alloc_workspace:
> +=09dma_free_coherent(dec_hw->dev, LMEM_DUMP_SIZE,
> +=09=09=09  h264_ctx->lmem_addr, h264_ctx->lmem_phy_addr);
> +err_alloc_lmem:
> +=09kfree(h264_ctx);
> +
> +=09return ret;
> +}
> +
> +void aml_h264_exit(void *priv)
> +{
> +=09struct aml_vdec_ctx *ctx =3D (struct aml_vdec_ctx *)priv;
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09struct aml_vdec_hw *dec_hw;
> +
> +=09if (!h264_ctx) {
> +=09=09dev_info(&ctx->dev->plat_dev->dev,
> +=09=09=09 "h264 decoder is already destroyed or not created!\n");
> +=09=09return;
> +=09}
> +=09dec_hw =3D vdec_get_hw(ctx->dev);
> +=09h264_ctx->param_set =3D 0;
> +
> +=09synchronize_irq(dec_hw->dec_irq);
> +=09mutex_lock(&dec_hw->ctx_mutex);
> +=09if (ctx->dos_clk_en && !dec_hw->init_ctx &&
> +=09    (!dec_hw->curr_ctx || dec_hw->curr_ctx =3D=3D h264_ctx))
> +=09=09aml_stop_vdec_hw(dec_hw);
> +=09mutex_unlock(&dec_hw->ctx_mutex);
> +
> +=09if (h264_ctx->collated_cma_vaddr) {
> +=09=09dma_free_coherent(dec_hw->dev, h264_ctx->col_buf_alloc_size,
> +=09=09=09=09  h264_ctx->collated_cma_vaddr,
> +=09=09=09=09  h264_ctx->collated_cma_addr);
> +=09=09h264_ctx->col_buf_alloc_size =3D 0;
> +=09}
> +
> +=09if (h264_ctx->mc_cpu_vaddr) {
> +=09=09dma_free_coherent(dec_hw->dev, MC_TOTAL_SIZE,
> +=09=09=09=09  h264_ctx->mc_cpu_vaddr,
> +=09=09=09=09  h264_ctx->mc_cpu_paddr);
> +=09=09h264_ctx->mc_cpu_loaded =3D false;
> +=09}
> +
> +=09if (h264_ctx->lmem_addr)
> +=09=09dma_free_coherent(dec_hw->dev, LMEM_DUMP_SIZE,
> +=09=09=09=09  h264_ctx->lmem_addr, h264_ctx->lmem_phy_addr);
> +
> +=09if (h264_ctx->cma_alloc_vaddr)
> +=09=09dma_free_coherent(dec_hw->dev, V_BUF_ADDR_OFFSET,
> +=09=09=09=09  h264_ctx->cma_alloc_vaddr,
> +=09=09=09=09  h264_ctx->cma_alloc_addr);
> +
> +=09kfree(ctx->codec_priv);
> +=09ctx->codec_priv =3D NULL;
> +}
> +
> +static void config_decode_mode(struct aml_vdec_ctx *ctx)
> +{
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09struct aml_vdec_hw *hw =3D vdec_get_hw(ctx->dev);
> +
> +=09regmap_write(hw->map[DOS_BUS], H264_DECODE_MODE, 0x1);=09/*decode mod=
e framebase */
> +=09regmap_write(hw->map[DOS_BUS], HEAD_PADDING_REG, 0);
> +=09regmap_write(hw->map[DOS_BUS], H264_DECODE_SEQINFO, h264_ctx->seq_inf=
o);
> +=09regmap_write(hw->map[DOS_BUS], INIT_FLAG_REG, 1);
> +}
> +
> +int aml_h264_dec_run(void *priv)
> +{
> +=09struct aml_vdec_ctx *ctx =3D (struct aml_vdec_ctx *)priv;
> +=09struct aml_h264_ctx *h264_ctx =3D (struct aml_h264_ctx *)ctx->codec_p=
riv;
> +=09struct aml_vdec_hw *dec_hw =3D vdec_get_hw(ctx->dev);
> +=09int ret =3D -1;
> +=09int i;
> +
> +=09aml_vdec_set_curr_ctx(dec_hw, h264_ctx);
> +
> +=09ret =3D aml_h264_get_stateless_ctrl_ref(h264_ctx);
> +=09if (ret < 0) {
> +=09=09dev_err(&ctx->dev->plat_dev->dev, "not ctrl ref for h264 decoder\n=
");
> +=09=09goto err_clear_ctx;
> +=09}
> +
> +=09h264_ctx->new_pic_flag =3D 1;
> +=09ret =3D h264_config_params(ctx);
> +=09if (ret < 0)
> +=09=09goto err_clear_ctx;
> +
> +=09ret =3D h264_prepare_input(ctx);
> +=09if (ret < 0)
> +=09=09goto err_clear_ctx;
> +
> +=09ret =3D alloc_colocate_cma(h264_ctx, ctx);
> +=09if (ret < 0)
> +=09=09goto err_clear_ctx;
> +
> +=09h264_restore_hw_ctx(ctx);
> +
> +=09config_decode_mode(ctx);
> +=09/* enable stream input hardware */
> +=09regmap_update_bits(dec_hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0x6,=
 0x6);
> +=09/* enable hardware timer */
> +=09regmap_write(dec_hw->map[DOS_BUS], NAL_SEARCH_CTL,
> +=09=09     read_dos_reg(dec_hw, NAL_SEARCH_CTL) | (1 << 16));
> +=09regmap_write(dec_hw->map[DOS_BUS], MDEC_EXTIF_CFG2,
> +=09=09     read_dos_reg(dec_hw, MDEC_EXTIF_CFG2) | 0x20);
> +=09regmap_write(dec_hw->map[DOS_BUS], NAL_SEARCH_CTL,
> +=09=09     read_dos_reg(dec_hw, NAL_SEARCH_CTL) & (~0x2));
> +=09regmap_update_bits(dec_hw->map[DOS_BUS], VDEC_ASSIST_MMC_CTRL1,
> +=09=09=09   (1 << 3), 0);
> +
> +=09ctx->int_cond =3D 0;
> +=09aml_start_vdec_hw(dec_hw);
> +=09h264_ctx->init_flag =3D 1;
> +
> +=09regmap_write(dec_hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_SEARCH=
_HEAD);
> +
> +=09ret =3D wait_event_interruptible_timeout(ctx->queue, ctx->int_cond,
> +=09=09=09=09=09       msecs_to_jiffies(DECODER_TIMEOUT_MS));
> +
> +=09if (!ret) {
> +=09=09ret =3D -1;
> +=09=09dev_err(&ctx->dev->plat_dev->dev, "dec timeout=3D%u\n", DECODER_TI=
MEOUT_MS);
> +=09=09for (i =3D 0; i < 16; i++) {=09/* 16 : show ucode PC 16 times when=
 timeout */
> +=09=09=09dev_dbg(&ctx->dev->plat_dev->dev, "decoder timeout, pc 0x%x\n",
> +=09=09=09=09read_dos_reg(dec_hw, MPC_E));
> +=09=09=09usleep_range(10, 20);
> +=09=09}
> +=09=09mutex_lock(&dec_hw->ctx_mutex);
> +=09=09aml_stop_vdec_hw(dec_hw);
> +=09=09h264_release_decode_spec(dec_hw, ctx);
> +=09=09dec_hw->curr_ctx =3D NULL;
> +=09=09mutex_unlock(&dec_hw->ctx_mutex);
> +=09=09synchronize_irq(dec_hw->dec_irq);
> +=09} else if (-ERESTARTSYS =3D=3D ret) {
> +=09=09ret =3D -1;
> +=09=09mutex_lock(&dec_hw->ctx_mutex);
> +=09=09aml_stop_vdec_hw(dec_hw);
> +=09=09h264_release_decode_spec(dec_hw, ctx);
> +=09=09dec_hw->curr_ctx =3D NULL;
> +=09=09mutex_unlock(&dec_hw->ctx_mutex);
> +=09=09synchronize_irq(dec_hw->dec_irq);
> +=09=09dev_err(&ctx->dev->plat_dev->dev, "dec inter fail\n");
> +=09}
> +
> +=09h264_ctx->init_flag =3D 0;
> +=09aml_vdec_set_curr_ctx(dec_hw, NULL);
> +
> +=09return ret;
> +
> +err_clear_ctx:
> +=09/*
> +=09 * Do not leave a stale curr_ctx behind: the threaded IRQ
> +=09 * handler dereferences it whenever it is non-NULL.
> +=09 */
> +=09aml_vdec_set_curr_ctx(dec_hw, NULL);
> +=09return ret;
> +}
> diff --git a/drivers/media/platform/amlogic/vdec/h264.h b/drivers/media/p=
latform/amlogic/vdec/h264.h
> new file mode 100644
> index 000000000000..830ab3241a1e
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/h264.h
> @@ -0,0 +1,299 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +#ifndef _H264_H_
> +#define _H264_H_
> +
> +#define RPM_BEGIN           0x0
> +#define FRAME_IN_DPB        24
> +#define RPM_END             0x400
> +#define DPB_OFFSET          0x100
> +#define MMCO_OFFSET         0x200
> +#define SPS_OFFSET          0x100
> +#define PPS_OFFSET          0x300
> +#define PARAM_BASE_VAL      0x414d
> +#define MEM_MMCO_BASE       0x01c3000
> +#define MEM_SPS_BASE        0x01c3c00
> +#define MEM_PPS_BASE        0x01cbc00
> +#define MC_TOTAL_SIZE       ((20 + 16) * SZ_1K)
> +#define MC_SWAP_SIZE        (4 * SZ_1K)
> +#define LMEM_DUMP_SIZE      4096
> +#define V_BUF_ADDR_OFFSET   (0x200000 + 0x8000 + 0x20000 + 0x1000)
> +#define DCAC_READ_MARGIN    (64 * 1024)
> +#define MC_OFFSET_HEADER    0x0000
> +#define MC_OFFSET_DATA      0x1000
> +#define MC_OFFSET_MMCO      0x2000
> +#define MC_OFFSET_LIST      0x3000
> +#define MC_OFFSET_SLICE     0x4000
> +#define MC_OFFSET_MAIN      0x5000
> +
> +/* Rename the dos regs */
> +#define H264_DECODE_INFO    M4_CONTROL_REG
> +#define INIT_FLAG_REG       AV_SCRATCH_2
> +#define HEAD_PADDING_REG     AV_SCRATCH_3
> +#define UCODE_WATCHDOG_REG   AV_SCRATCH_7
> +#define LMEM_DUMP_ADR       AV_SCRATCH_L
> +#define DEBUG_REG1          AV_SCRATCH_M
> +#define DEBUG_REG2          AV_SCRATCH_N
> +#define FRAME_COUNTER_REG       AV_SCRATCH_I
> +#define RPM_CMD_REG          AV_SCRATCH_A
> +#define H264_DECODE_SIZE    AV_SCRATCH_E
> +#define H264_DECODE_MODE    AV_SCRATCH_4
> +#define H264_DECODE_SEQINFO    AV_SCRATCH_5
> +/**
> + * NAL_SEARCH_CTL: bit 0, enable itu_t35
> + * NAL_SEARCH_CTL: bit 1, enable mmu
> + * NAL_SEARCH_CTL: bit 2, detect frame_mbs_only_flag whether switch reso=
lution
> + * NAL_SEARCH_CTL: bit 3, recover the correct sps pps
> + * NAL_SEARCH_CTL: bit 7-14,level_idc
> + * NAL_SEARCH_CTL: bit 15,bitstream_restriction_flag
> + */
> +#define NAL_SEARCH_CTL      AV_SCRATCH_9
> +#define DPB_STATUS_REG      AV_SCRATCH_J
> +#define ERROR_STATUS_REG    AV_SCRATCH_9
> +
> +#define H264_BUFFER_INFO_INDEX      PMV3_X=09/* 0xc24 */
> +#define H264_BUFFER_INFO_DATA       PMV2_X=09/* 0xc22 */
> +#define H264_CURRENT_POC_IDX_RESET  LAST_SLICE_MV_ADDR=09/* 0xc30 */
> +#define H264_CURRENT_POC            LAST_MVY=09/* 0xc32 shared with conc=
eal MV */
> +#define H264_CO_MB_WR_ADDR          VLD_C38
> +#define H264_CO_MB_RD_ADDR          VLD_C39
> +#define H264_CO_MB_RW_CTL           VLD_C3D
> +#define MBY_MBX                     MB_MOTION_MODE
> +
> +#define H264_ACTION_SEARCH_HEAD     0xf0
> +#define H264_ACTION_DECODE_SLICE    0xf1
> +#define H264_ACTION_CONFIG_DONE     0xf2
> +#define H264_ACTION_DECODE_NEWPIC   0xf3
> +#define H264_ACTION_DECODE_START    0xff
> +
> +/* RPM memory definition */
> +#define FIXED_FRAME_RATE_FLAG=09=09=09=09=09=090X21
> +#define OFFSET_DELIMITER_LO=09=09=09=09=09=090x2f
> +#define OFFSET_DELIMITER_HI=09=09=09=09=09=090x30
> +#define SLICE_IPONLY_BREAK=09=09=09=09=09=090X5C
> +#define PREV_MAX_REFERENCE_FRAME_NUM=09=09=09=09=090X5D
> +#define EOS=09=09=09=09=09=09=09=090X5E
> +#define FRAME_PACKING_TYPE=09=09=09=09=09=090X5F
> +#define OLD_POC_PAR_1=09=09=09=09=09=09=090X60
> +#define OLD_POC_PAR_2=09=09=09=09=09=09=090X61
> +#define PREV_MBX=09=09=09=09=09=09=090X62
> +#define PREV_MBY=09=09=09=09=09=09=090X63
> +#define ERROR_SKIP_MB_NUM=09=09=09=09=09=090X64
> +#define ERROR_MB_STATUS=09=09=09=09=09=09=090X65
> +#define L0_PIC0_STATUS=09=09=09=09=09=09=090X66
> +#define TIMEOUT_COUNTER=09=09=09=09=09=09=090X67
> +#define BUFFER_SIZE=09=09=09=09=09=09=090X68
> +#define BUFFER_SIZE_HI=09=09=09=09=09=09=090X69
> +#define CROPPING_LEFT_RIGHT=09=09=09=09=09=090X6A
> +#define CROPPING_TOP_BOTTOM=09=09=09=09=09=090X6B
> +/**
> + * sps_flags2:
> + * bit 3, bitstream_restriction_flag
> + * bit 2, pic_struct_present_flag
> + * bit 1, vcl_hrd_parameters_present_flag
> + * bit 0, nal_hrd_parameters_present_flag
> + */
> +#define SPS_FLAGS2=09=09=09=09=09=09=090x6C
> +#define NUM_REORDER_FRAMES=09=09=09=09=09=090x6D
> +#define MAX_BUFFER_FRAME=09=09=09=09=09=090X6E
> +
> +#define NON_CONFORMING_STREAM=09=09=09=09=09=090X70
> +#define RECOVERY_POINT=09=09=09=09=09=09=090X71
> +#define POST_CANVAS=09=09=09=09=09=09=090X72
> +#define POST_CANVAS_H=09=09=09=09=09=09=090X73
> +#define SKIP_PIC_COUNT=09=09=09=09=09=09=090X74
> +#define TARGET_NUM_SCALING_LIST=09=09=09=09=09=090X75
> +#define FF_POST_ONE_FRAME=09=09=09=09=09=090X76
> +#define PREVIOUS_BIT_CNT=09=09=09=09=09=090X77
> +#define MB_NOT_SHIFT_COUNT=09=09=09=09=09=090X78
> +#define PIC_STATUS=09=09=09=09=09=09=090X79
> +#define FRAME_COUNTER=09=09=09=09=09=09=090X7A
> +#define NEW_SLICE_TYPE=09=09=09=09=09=09=090X7B
> +#define NEW_PICTURE_STRUCTURE=09=09=09=09=09=090X7C
> +#define NEW_FRAME_NUM=09=09=09=09=09=09=090X7D
> +#define NEW_IDR_PIC_ID=09=09=09=09=09=09=090X7E
> +#define IDR_PIC_ID=09=09=09=09=09=09=090X7F
> +
> +/* h264 LOCAL */
> +#define NAL_UNIT_TYPE=09=09=09=09=09=09=090X80
> +#define NAL_REF_IDC=09=09=09=09=09=09=090X81
> +#define SLICE_TYPE=09=09=09=09=09=09=090X82
> +#define LOG2_MAX_FRAME_NUM=09=09=09=09=09=090X83
> +#define FRAME_MBS_ONLY_FLAG=09=09=09=09=09=090X84
> +#define PIC_ORDER_CNT_TYPE=09=09=09=09=09=090X85
> +#define LOG2_MAX_PIC_ORDER_CNT_LSB=09=09=09=09=090X86
> +#define PIC_ORDER_PRESENT_FLAG=09=09=09=09=09=090X87
> +#define REDUNDANT_PIC_CNT_PRESENT_FLAG=09=09=09=09=090X88
> +#define PIC_INIT_QP_MINUS26=09=09=09=09=09=090X89
> +#define DEBLOCKING_FILTER_CONTROL_PRESENT_FLAG=09=09=09=090X8A
> +#define NUM_SLICE_GROUPS_MINUS1=09=09=09=09=09=090X8B
> +#define MODE_8X8_FLAGS=09=09=09=09=09=09=090X8C
> +#define ENTROPY_CODING_MODE_FLAG=09=09=09=09=090X8D
> +#define SLICE_QUANT=09=09=09=09=09=09=090X8E
> +#define TOTAL_MB_HEIGHT=09=09=09=09=09=09=090X8F
> +#define PICTURE_STRUCTURE=09=09=09=09=09=090X90
> +#define TOP_INTRA_TYPE=09=09=09=09=09=09=090X91
> +#define RV_AI_STATUS=09=09=09=09=09=09=090X92
> +#define AI_READ_START=09=09=09=09=09=09=090X93
> +#define AI_WRITE_START=09=09=09=09=09=09=090X94
> +#define AI_CUR_BUFFER=09=09=09=09=09=09=090X95
> +#define AI_DMA_BUFFER=09=09=09=09=09=09=090X96
> +#define AI_READ_OFFSET=09=09=09=09=09=09=090X97
> +#define AI_WRITE_OFFSET=09=09=09=09=09=09=090X98
> +#define AI_WRITE_OFFSET_SAVE=09=09=09=09=09=090X99
> +#define RV_AI_BUFF_START=09=09=09=09=09=090X9A
> +#define I_PIC_MB_COUNT=09=09=09=09=09=09=090X9B
> +#define AI_WR_DCAC_DMA_CTRL=09=09=09=09=09=090X9C
> +#define SLICE_MB_COUNT=09=09=09=09=09=09=090X9D
> +#define PICTYPE=09=09=09=09=09=09=09=090X9E
> +#define SLICE_GROUP_MAP_TYPE=09=09=09=09=09=090X9F
> +#define MB_TYPE=09=09=09=09=09=09=09=090XA0
> +#define MB_AFF_ADDED_DMA=09=09=09=09=09=090XA1
> +#define PREVIOUS_MB_TYPE=09=09=09=09=09=090XA2
> +#define WEIGHTED_PRED_FLAG=09=09=09=09=09=090XA3
> +#define WEIGHTED_BIPRED_IDC=09=09=09=09=09=090XA4
> +/* bit 3:2 - PICTURE_STRUCTURE
> + * bit 1 - MB_ADAPTIVE_FRAME_FIELD_FLAG
> + * bit 0 - FRAME_MBS_ONLY_FLAG
> + */
> +#define MBFF_INFO=09=09=09=09=09=09=090XA5
> +#define TOP_INTRA_TYPE_TOP=09=09=09=09=09=090XA6
> +#define RV_AI_BUFF_INC=09=09=09=09=09=09=090xA7
> +#define DEFAULT_MB_INFO_LO=09=09=09=09=09=090xA8
> +/* 0 -- no need to read
> + * 1 -- need to wait Left
> + * 2 -- need to read Intra
> + * 3 -- need to read back MV
> + */
> +#define NEED_READ_TOP_INFO=09=09=09=09=09=090xA9
> +/* 0 -- idle
> + * 1 -- wait Left
> + * 2 -- reading top Intra
> + * 3 -- reading back MV
> + */
> +#define READ_TOP_INFO_STATE=09=09=09=09=09=090xAA
> +#define DCAC_MBX=09=09=09=09=09=09=090xAB
> +#define TOP_MB_INFO_OFFSET=09=09=09=09=09=090xAC
> +#define TOP_MB_INFO_RD_IDX=09=09=09=09=09=090xAD
> +#define TOP_MB_INFO_WR_IDX=09=09=09=09=09=090xAE
> +
> +#define VLD_NO_WAIT=09 0
> +#define VLD_WAIT_BUFFER 1
> +#define VLD_WAIT_HOST   2
> +#define VLD_WAIT_GAP=093
> +
> +#define VLD_WAITING=09=09=09=09=09=09=090xAF
> +
> +#define MB_X_NUM=09=09=09=09=09=09=090xB0
> +#define MB_HEIGHT=09=09=09=09=09=09=090xB2
> +#define MBX=09=09=09=09=09=09=09=090xB3
> +#define TOTAL_MBY=09=09=09=09=09=09=090xB4
> +#define INTR_MSK_SAVE=09=09=09=09=09=09=090xB5
> +#define NEED_DISABLE_PPE=09=09=09=09=09=090xB6
> +#define IS_NEW_PICTURE=09=09=09=09=09=09=090XB7
> +#define PREV_NAL_REF_IDC=09=09=09=09=09=090XB8
> +#define PREV_NAL_UNIT_TYPE=09=09=09=09=09=090XB9
> +#define FRAME_MB_COUNT=09=09=09=09=09=09=090XBA
> +#define REF_IDC_OVERRIDE_FLAG=09=09=09=09=090XBB
> +#define SLICE_GROUP_CHANGE_RATE=09=09=09=09=09=090XBC
> +#define SLICE_GROUP_CHANGE_CYCLE_LEN=09=09=09=09=090XBD
> +#define DELAY_LENGTH=09=09=09=09=09=09=090XBE
> +#define PICTURE_STRUCT=09=09=09=09=09=09=090XBF
> +#define DCAC_PREVIOUS_MB_TYPE=09=09=09=09=09=090xC1
> +
> +#define TIME_STAMP=09=09=09=09=09=09=090XC2
> +#define H_TIME_STAMP=09=09=09=09=09=09=090XC3
> +#define VPTS_MAP_ADDR=09=09=09=09=09=09=090XC4
> +#define H_VPTS_MAP_ADDR=09=09=09=09=09=09=090XC5
> +#define PIC_INSERT_FLAG=09=09=09=09=09=09=090XC7
> +#define TIME_STAMP_START=09=09=09=09=09=090XC8
> +#define TIME_STAMP_END=09=09=09=09=09=09=090XDF
> +#define OFFSET_FOR_NON_REF_PIC=09=09=09=09=09=090XE0
> +#define OFFSET_FOR_TOP_TO_BOTTOM_FIELD=09=09=09=09=090XE2
> +#define MAX_REFERENCE_FRAME_NUM=09=09=09=09=09=090XE4
> +#define FRAME_NUM_GAP_ALLOWED=09=09=09=09=09=090XE5
> +#define NUM_REF_FRAMES_IN_PIC_ORDER_CNT_CYCLE=09=09=09=090XE6
> +#define PROFILE_IDC_MMCO=09=09=09=09=09=090XE7
> +#define LEVEL_IDC_MMCO=09=09=09=09=09=09=090XE8
> +#define FRAME_SIZE_IN_MB=09=09=09=09=09=090XE9
> +#define DELTA_PIC_ORDER_ALWAYS_ZERO_FLAG=09=09=09=090XEA
> +#define PPS_NUM_REF_IDX_L0_ACTIVE_MINUS1=09=09=09=090XEB
> +#define PPS_NUM_REF_IDX_L1_ACTIVE_MINUS1=09=09=09=090XEC
> +#define CURRENT_SPS_ID=09=09=09=09=09=09=090XED
> +#define CURRENT_PPS_ID=09=09=09=09=09=09=090XEE
> +/* bit 0 - sequence parameter set may change
> + * bit 1 - picture parameter set may change
> + * bit 2 - new dpb just inited
> + * bit 3 - IDR picture not decoded yet
> + * bit 5:4 - 0: mb level code loaded 1: picture
> + * level code loaded 2: slice level code loaded
> + */
> +#define DECODE_STATUS=09=09=09=09=09=09=090XEF
> +#define FIRST_MB_IN_SLICE=09=09=09=09=09=090XF0
> +#define PREV_MB_WIDTH=09=09=09=09=09=09=090XF1
> +#define PREV_FRAME_SIZE_IN_MB=09=09=09=09=09=090XF2
> +/* bit 0 - aspect_ratio_info_present_flag
> + * bit 1 - timing_info_present_flag
> + * bit 2 - nal_hrd_parameters_present_flag
> + * bit 3 - vcl_hrd_parameters_present_flag
> + * bit 4 - pic_struct_present_flag
> + * bit 5 - bitstream_restriction_flag
> + */
> +#define VUI_STATUS=09=09=09=09=09=09=090XF4
> +#define ASPECT_RATIO_IDC=09=09=09=09=09=090XF5
> +#define ASPECT_RATIO_SAR_WIDTH=09=09=09=09=09=090XF6
> +#define ASPECT_RATIO_SAR_HEIGHT=09=09=09=09=09=090XF7
> +#define NUM_UNITS_IN_TICK=09=09=09=09=09=090XF8
> +#define TIME_SCALE=09=09=09=09=09=09=090XFA
> +#define CURRENT_PIC_INFO=09=09=09=09=09=090XFC
> +#define DPB_BUFFER_INFO=09=09=09=09=09=09=090XFD
> +#define REFERENCE_POOL_INFO=09=09=09=09=09=090XFE
> +#define REFERENCE_LIST_INFO=09=09=09=09=09=090XFF
> +
> +#define REORDER_CMD_MAX             66
> +
> +/* config parameters to DDR lmem */
> +#define GET_SPS_PROFILE_IDC(x)       (((x) & 0xff) << 8)
> +#define GET_SPS_LEVEL_IDC(x)         ((x) & 0xff)
> +#define GET_SPS_SEQ_PARAM_SET_ID(x)       (((x) & 0x1f) << 8)
> +#define GET_SPS_CHROMA_FORMAT_IDC(x)      ((x) << 8)
> +#define GET_SPS_NUM_REF_FRAMES(x)         ((x) & 0xff)
> +#define GET_SPS_GAPS_ALLOWED_FLAG(x)      ((x) << 8)
> +#define GET_SPS_LOG2_MAX_FRAME_NUM(x)     ((x) + 4)
> +#define GET_SPS_PIC_ORDER_CNT_LSB(x)      ((x) + 4)
> +#define GET_SPS_PIC_ORDER_TYPE(x)         (x)
> +#define GET_SPS_OFFSET_FOR_NONREF_PIC_HIGH(x)      (((x) & 0xffff0000) >=
> 16)
> +#define GET_SPS_OFFSET_FOR_NONREF_PIC_LOW(x)         ((x) & 0xffff)
> +#define GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_HIGH(x)      (((x) & 0xffff0000=
) >> 16)
> +#define GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_LOW(x)         ((x) & 0xffff)
> +#define GET_SPS_PIC_WIDTH_IN_MBS(x)       ((x) + 1)
> +#define GET_SPS_PIC_HEIGHT_IN_MBS(x)      ((x) + 1)
> +#define GET_SPS_DIRECT_8X8_FLAGS(x)       (((x) & 0x1) << 2)
> +#define GET_SPS_MB_ADAPTIVE_FRAME_FIELD_FLAGS(x)       (((x) & 0x1) << 1=
)
> +#define GET_SPS_FRAME_MBS_ONLY_FLAGS(x)   ((x) & 0x1)
> +
> +#define GET_PPS_PIC_PARAM_SET_ID(x)       ((x) & 0xff)
> +#define GET_PPS_SEQ_PARAM_SET_ID(x)       (((x) & 0x1f) << 8)
> +#define GET_PPS_ENTROPY_CODING_MODE_FLAG(x)  (((x) & 0x1) << 13)
> +#define GET_PPS_PIC_ORDER_PRESENT_FLAG(x)    (((x) & 0x1) << 14)
> +#define GET_PPS_NUM_IDX_REF_L0_MINUS1(x)       ((x) & 0x1f)
> +#define GET_PPS_NUM_IDX_REF_L1_MINUS1(x)       (((x) & 0x1f) << 5)
> +#define GET_PPS_WEIGHTED_PRED_FLAG(x)         (((x) & 0x1) << 10)
> +#define GET_PPS_WEIGHTED_BIPRED_IDC(x)        (((x) & 0x3) << 11)
> +#define GET_PPS_INIT_QS_MINUS26(x)           (((x) & 0xff) << 8)
> +#define GET_PPS_INIT_QP_MINUS26(x)           ((x) & 0xff)
> +#define GET_PPS_CHROMA_QP_INDEX_OFFSET(x)   ((x) & 0xff)
> +#define GET_PPS_DEBLOCK_FILTER_CTRL_PRESENT_FLAG(x)   (((x) & 0x1) << 8)
> +#define GET_PPS_CONSTRAIN_INTRA_PRED_FLAG(x)          (((x) & 0x1) << 9)
> +#define GET_PPS_REDUNDANT_PIC_CNT_PRESENT_FLAG(x)     (((x) & 0x1) << 10=
)
> +#define GET_PPS_SCALING_MATRIX_PRESENT_FLAG(x)        (((x) & 0x1) << 1)
> +#define GET_PPS_TRANSFORM_8X8_FLAG(x)                 ((x) & 0x1)
> +#define GET_PPS_GET_SECOND_CHROMA_QP_OFFSET(x)        (x)
> +
> +int aml_h264_init(void *priv);
> +void aml_h264_exit(void *priv);
> +int aml_h264_dec_run(void *priv);
> +
> +#endif
> diff --git a/drivers/media/platform/amlogic/vdec/reg_defines.h b/drivers/=
media/platform/amlogic/vdec/reg_defines.h
> new file mode 100644
> index 000000000000..ea50018a078d
> --- /dev/null
> +++ b/drivers/media/platform/amlogic/vdec/reg_defines.h
> @@ -0,0 +1,177 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
> + */
> +
> +#ifndef _REG_DEFINES_H_
> +#define _REG_DEFINES_H_
> +
> +#define REG_ALIGN(x) ((x) << 2)
> +
> +#define VDEC_ASSIST_MMC_CTRL0        REG_ALIGN(0x0001)
> +#define VDEC_ASSIST_MMC_CTRL1        REG_ALIGN(0x0002)
> +
> +#define VDEC_ASSIST_CANVAS_BLK32     REG_ALIGN(0x0005)
> +
> +#define VDEC_ASSIST_MBOX1_CLR_REG    REG_ALIGN(0x0075)
> +#define VDEC_ASSIST_MBOX1_MASK       REG_ALIGN(0x0076)
> +
> +#define MPSR                         REG_ALIGN(0x0301)
> +#define MPC_P                        REG_ALIGN(0x0306)
> +#define MPC_D                        REG_ALIGN(0x0307)
> +#define MPC_E                        REG_ALIGN(0x0308)
> +#define MPC_W                        REG_ALIGN(0x0309)
> +#define CPSR                         REG_ALIGN(0x0321)
> +#define IMEM_DMA_CTRL                REG_ALIGN(0x0340)
> +#define IMEM_DMA_ADR                 REG_ALIGN(0x0341)
> +#define IMEM_DMA_COUNT               REG_ALIGN(0x0342)
> +#define WRRSP_IMEM                   REG_ALIGN(0x0343)
> +#define LMEM_DMA_CTRL                REG_ALIGN(0x0350)
> +#define WRRSP_LMEM                   REG_ALIGN(0x0353)
> +
> +#define PSCALE_CTRL                  REG_ALIGN(0x0911)
> +#define GCLK_EN                      REG_ALIGN(0x0983)
> +#define MDEC_PIC_DC_CTRL             REG_ALIGN(0x098e)
> +#define MDEC_PIC_DC_MUX_CTRL         REG_ALIGN(0x098d)
> +#define ANC0_CANVAS_ADDR             REG_ALIGN(0x0990)
> +#define ANC1_CANVAS_ADDR             REG_ALIGN(0x0991)
> +#define ANC2_CANVAS_ADDR             REG_ALIGN(0x0992)
> +#define ANC3_CANVAS_ADDR             REG_ALIGN(0x0993)
> +#define ANC4_CANVAS_ADDR             REG_ALIGN(0x0994)
> +#define ANC5_CANVAS_ADDR             REG_ALIGN(0x0995)
> +#define ANC6_CANVAS_ADDR             REG_ALIGN(0x0996)
> +#define ANC7_CANVAS_ADDR             REG_ALIGN(0x0997)
> +#define ANC8_CANVAS_ADDR             REG_ALIGN(0x0998)
> +#define ANC9_CANVAS_ADDR             REG_ALIGN(0x0999)
> +#define ANC10_CANVAS_ADDR            REG_ALIGN(0x099a)
> +#define ANC11_CANVAS_ADDR            REG_ALIGN(0x099b)
> +#define ANC12_CANVAS_ADDR            REG_ALIGN(0x099c)
> +#define ANC13_CANVAS_ADDR            REG_ALIGN(0x099d)
> +#define ANC14_CANVAS_ADDR            REG_ALIGN(0x099e)
> +#define ANC15_CANVAS_ADDR            REG_ALIGN(0x099f)
> +#define ANC16_CANVAS_ADDR            REG_ALIGN(0x09a0)
> +#define ANC17_CANVAS_ADDR            REG_ALIGN(0x09a1)
> +#define ANC18_CANVAS_ADDR            REG_ALIGN(0x09a2)
> +#define ANC19_CANVAS_ADDR            REG_ALIGN(0x09a3)
> +#define ANC20_CANVAS_ADDR            REG_ALIGN(0x09a4)
> +#define ANC21_CANVAS_ADDR            REG_ALIGN(0x09a5)
> +#define ANC22_CANVAS_ADDR            REG_ALIGN(0x09a6)
> +#define ANC23_CANVAS_ADDR            REG_ALIGN(0x09a7)
> +#define ANC24_CANVAS_ADDR            REG_ALIGN(0x09a8)
> +#define ANC25_CANVAS_ADDR            REG_ALIGN(0x09a9)
> +#define ANC26_CANVAS_ADDR            REG_ALIGN(0x09aa)
> +#define ANC27_CANVAS_ADDR            REG_ALIGN(0x09ab)
> +#define ANC28_CANVAS_ADDR            REG_ALIGN(0x09ac)
> +#define ANC29_CANVAS_ADDR            REG_ALIGN(0x09ad)
> +#define ANC30_CANVAS_ADDR            REG_ALIGN(0x09ae)
> +#define ANC31_CANVAS_ADDR            REG_ALIGN(0x09af)
> +#define DBKR_CANVAS_ADDR             REG_ALIGN(0x09b0)
> +#define DBKW_CANVAS_ADDR             REG_ALIGN(0x09b1)
> +#define REC_CANVAS_ADDR              REG_ALIGN(0x09b2)
> +#define CURR_CANVAS_CTRL             REG_ALIGN(0x09b3)
> +#define MDEC_PIC_DC_THRESH           REG_ALIGN(0x09b8)
> +#define AV_SCRATCH_0                 REG_ALIGN(0x09c0)
> +#define AV_SCRATCH_1                 REG_ALIGN(0x09c1)
> +#define AV_SCRATCH_2                 REG_ALIGN(0x09c2)
> +#define AV_SCRATCH_3                 REG_ALIGN(0x09c3)
> +#define AV_SCRATCH_4                 REG_ALIGN(0x09c4)
> +#define AV_SCRATCH_5                 REG_ALIGN(0x09c5)
> +#define AV_SCRATCH_6                 REG_ALIGN(0x09c6)
> +#define AV_SCRATCH_7                 REG_ALIGN(0x09c7)
> +#define AV_SCRATCH_8                 REG_ALIGN(0x09c8)
> +#define AV_SCRATCH_9                 REG_ALIGN(0x09c9)
> +#define AV_SCRATCH_A                 REG_ALIGN(0x09ca)
> +#define AV_SCRATCH_B                 REG_ALIGN(0x09cb)
> +#define AV_SCRATCH_C                 REG_ALIGN(0x09cc)
> +#define AV_SCRATCH_D                 REG_ALIGN(0x09cd)
> +#define AV_SCRATCH_E                 REG_ALIGN(0x09ce)
> +#define AV_SCRATCH_F                 REG_ALIGN(0x09cf)
> +#define AV_SCRATCH_G                 REG_ALIGN(0x09d0)
> +#define AV_SCRATCH_H                 REG_ALIGN(0x09d1)
> +#define AV_SCRATCH_I                 REG_ALIGN(0x09d2)
> +#define AV_SCRATCH_J                 REG_ALIGN(0x09d3)
> +#define AV_SCRATCH_K                 REG_ALIGN(0x09d4)
> +#define AV_SCRATCH_L                 REG_ALIGN(0x09d5)
> +#define AV_SCRATCH_M                 REG_ALIGN(0x09d6)
> +#define AV_SCRATCH_N                 REG_ALIGN(0x09d7)
> +#define WRRSP_VLD                    REG_ALIGN(0x09da)
> +#define MDEC_DOUBLEW_CFG0            REG_ALIGN(0x09db)
> +#define MDEC_DOUBLEW_CFG1            REG_ALIGN(0x09dc)
> +#define MDEC_DOUBLEW_CFG2            REG_ALIGN(0x09dd)
> +#define MDEC_DOUBLEW_CFG3            REG_ALIGN(0x09de)
> +#define MDEC_DOUBLEW_CFG4            REG_ALIGN(0x09df)
> +#define MDEC_DOUBLEW_CFG5            REG_ALIGN(0x09e0)
> +#define MDEC_DOUBLEW_CFG6            REG_ALIGN(0x09e1)
> +#define MDEC_DOUBLEW_CFG7            REG_ALIGN(0x09e2)
> +#define MDEC_DOUBLEW_STATUS          REG_ALIGN(0x09e3)
> +#define MDEC_EXTIF_CFG0              REG_ALIGN(0x09e4)
> +
> +#define MDEC_EXTIF_CFG1              REG_ALIGN(0x09e5)
> +#define MDEC_EXTIF_CFG2              REG_ALIGN(0x09e6)
> +
> +#define POWER_CTL_VLD                REG_ALIGN(0x0c08)
> +#define VLD_DECODE_CONTROL           REG_ALIGN(0x0c18)
> +
> +#define PMV1_X                       REG_ALIGN(0x0c20)
> +#define PMV1_Y                       REG_ALIGN(0x0c21)
> +#define PMV2_X                       REG_ALIGN(0x0c22)
> +#define PMV2_Y                       REG_ALIGN(0x0c23)
> +#define PMV3_X                       REG_ALIGN(0x0c24)
> +#define PMV3_Y                       REG_ALIGN(0x0c25)
> +#define PMV4_X                       REG_ALIGN(0x0c26)
> +#define PMV4_Y                       REG_ALIGN(0x0c27)
> +#define M4_TABLE_SELECT              REG_ALIGN(0x0c28)
> +#define M4_CONTROL_REG               REG_ALIGN(0x0c29)
> +#define BLOCK_NUM                    REG_ALIGN(0x0c2a)
> +#define PATTERN_CODE                 REG_ALIGN(0x0c2b)
> +#define MB_INFO                      REG_ALIGN(0x0c2c)
> +#define VLD_DC_PRED                  REG_ALIGN(0x0c2d)
> +#define VLD_ERROR_MASK               REG_ALIGN(0x0c2e)
> +#define VLD_DC_PRED_C                REG_ALIGN(0x0c2f)
> +#define LAST_SLICE_MV_ADDR           REG_ALIGN(0x0c30)
> +#define LAST_MVX                     REG_ALIGN(0x0c31)
> +#define LAST_MVY                     REG_ALIGN(0x0c32)
> +
> +#define MB_MOTION_MODE               REG_ALIGN(0x0c07)
> +#define VIFF_BIT_CNT                 REG_ALIGN(0x0c1a)
> +#define M4_CONTROL_REG               REG_ALIGN(0x0c29)
> +#define VLD_C38                      REG_ALIGN(0x0c38)
> +#define VLD_C39                      REG_ALIGN(0x0c39)
> +#define VLD_SHIFT_STATUS             REG_ALIGN(0x0c3b)
> +#define VLD_C3D                      REG_ALIGN(0x0c3d)
> +#define VLD_MEM_VIFIFO_START_PTR     REG_ALIGN(0x0c40)
> +#define VLD_MEM_VIFIFO_CURR_PTR      REG_ALIGN(0x0c41)
> +#define VLD_MEM_VIFIFO_END_PTR       REG_ALIGN(0x0c42)
> +#define VLD_MEM_VIFIFO_BYTES_AVAIL   REG_ALIGN(0x0c43)
> +#define VLD_MEM_VIFIFO_CONTROL       REG_ALIGN(0x0c44)
> +#define VLD_MEM_VIFIFO_WP            REG_ALIGN(0x0c45)
> +#define VLD_MEM_VIFIFO_RP            REG_ALIGN(0x0c46)
> +#define VLD_MEM_VIFIFO_LEVEL         REG_ALIGN(0x0c47)
> +#define VLD_MEM_VIFIFO_BUF_CNTL      REG_ALIGN(0x0c48)
> +
> +#define VCOP_CTRL_REG                REG_ALIGN(0x0e00)
> +#define RV_AI_MB_COUNT               REG_ALIGN(0x0e0c)
> +#define IQIDCT_CONTROL               REG_ALIGN(0x0e0e)
> +#define DCAC_DDR_BYTE64_CTL          REG_ALIGN(0x0e1d)
> +
> +#define VDEC2_IMEM_DMA_CTRL          REG_ALIGN(0x2340)
> +#define VDEC2_IMEM_DMA_ADR           REG_ALIGN(0x2341)
> +#define VDEC2_IMEM_DMA_COUNT         REG_ALIGN(0x2342)
> +
> +#define DOS_SW_RESET0                REG_ALIGN(0x3f00)
> +#define DOS_GCLK_EN0                 REG_ALIGN(0x3f01)
> +#define DOS_GCLK_EN1                 REG_ALIGN(0x3f09)
> +#define DOS_GCLK_EN3                 REG_ALIGN(0x3f35)
> +
> +#define DOS_MEM_PD_VDEC              REG_ALIGN(0x3f30)
> +#define DOS_MEM_PD_VDEC2             REG_ALIGN(0x3f31)
> +#define DOS_MEM_PD_HCODEC            REG_ALIGN(0x3f32)
> +/*add from M8M2*/
> +#define DOS_MEM_PD_HEVC              REG_ALIGN(0x3f33)
> +
> +#define DOS_SW_RESET3                REG_ALIGN(0x3f34)
> +#define DOS_GCLK_EN3                 REG_ALIGN(0x3f35)
> +#define DOS_HEVC_INT_EN              REG_ALIGN(0x3f36)
> +
> +#endif
> +


I skipped a lot, you really have to split this up, explain each part and ho=
w you
decided to do X or Y. I can't believe you've reached v12, what was these ve=
rsion
doing? I don't remember seeing much review by anyone other then DT maintain=
ers,
did you do 12 version of DT? Maybe check ARM submission from last week, its=
 not
so good, but well broken down, you can also check the Apple driver from the
Asahi team. I'm sure some of my comment are inaccurate, but its a big blob,=
 not
much to build on. The idea is that you break things in part that are logica=
l,
and so that we can get the lower part review, and at each revision we can f=
ocus
on the next part. Should have been possible in 12 versions really.

Nicolas

--=-MvnsHxhw6dpgJlgtWgYH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw3U3AAKCRDZQZRRKWBy
9CpVAQDDAmUU3TvgqED8ugS7YG+Z4ObEdBXfN2N3CyBFXrZ/LQD/Wtf2VmyXC9l/
rP/vO7IK7lKSGRPcDUrfZ7IkfOkXPQc=
=HDRl
-----END PGP SIGNATURE-----

--=-MvnsHxhw6dpgJlgtWgYH--
