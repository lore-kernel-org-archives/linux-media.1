Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669152;
	b=ZqIaAoSEmHx1PW1bP3FHZVWPTsKqxQDmZidExiqZRwQvSEdSEPbvRL3mbLwILWUVwZgK
	 ISrJWO6Jataiomhce7TSoJR+bUqvRO9Y9fzKpcAtFg5ntIi7SdPOa/dNo3Fw+Aqt9ysfw
	 o4NzPzXkoAKY3bA+3YMVzLiZ7kndk1i2pPeoF3xdkbbFX+UuZTR8gMNJ0FwTFkZZZm+mx
	 yN1PulzHcgiu1v9DpelaVV8ZfOoeoQK8rTAFDqGaLuj/BSayZTxVDRctC4hgg8mceMR1q
	 1JlVYLMvseit/GK5zlV66XCN4O7tBfJYCBhjwN8Pv2PBFZoGq/RQTkt9jP9+KTSQR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669152;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AeeCe9PUTy90j+S2v8Wul/HhtTxdxJUyxZ6PCvSBMMY=;
	b=3LpPffn3yj4jZRBQqbUjVFBTio0dxJkqFb1GDTPBRntcdxBcYW7puo5QW5l5bYJ+1zla
	 mRiQwN00ptaT6F4J/8sLxKoOGqbSJYmhLs+7C4bYKy1xHm59TiDNAZrwJz8P6sdY255jO
	 u528a/0DJfeFs7zfZoSorCnEnF4xLcg8J1ezUxZVVxGbk2MXIfvKVdQvDj3iJt4unugHX
	 6wOi+n25C5W/iE875Q9tEvTeMK5isVLxYEeddNJLQ4BlpR5lJXQ+ZQioqlLyuv45jke8z
	 uebqFYsK62es1w57wVboEOp6g4Qbbfmi/kk8GXGtzFG7prvnRczWgj4f690LXJO/gaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAr9TVqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC29606A33B
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 18:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAr9TVqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D178F1F0093B;
	Mon,  7 Dec 2026 18:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669152;
	bh=AeeCe9PUTy90j+S2v8Wul/HhtTxdxJUyxZ6PCvSBMMY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jAr9TVqNL2Mk9XSkjE18i0lk34wGe1T9kK0cCeEA7g+chDNo3XG/c4XqIckExQsB2
	 1o+tRVKiJ8S3XoWEgKKSaNp8p9u5xg8zuzcVPC15fGDLuQIt8ebR4IMCTff8kYCSkI
	 6zSvXInpFnE7P7K8XcX07QfbDtVaPcJZNq7R62bJI+yXoXUKZVzqaS99iGztlXKj4M
	 KkVsoslaia6u2IO/xUN7j7yk+cWBNtRSAjDAdEVETuYqbMTCZ+eHwKKUXc0gy/8AiW
	 uB7v5XS41vi/oRvOU1Q3v2hHpjPSbIoD2CQfgfeypl/crkL7Si8mxMxtNIEp9y0+cX
	 rWfFTJloJFrCQ==
Message-ID: <0b3139b5-c4a5-4b3e-8009-86514cae7ab0@kernel.org>
Date: Mon, 7 Dec 2026 19:45:49 +0100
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
Subject: Re: [PATCH] media: ipu-bridge: Don't include
 <linux/mod_devicetable.h> in ipu-bridge.h
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Dan Scally <dan.scally@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
References: <20261207144830.711745-2-u.kleine-koenig@baylibre.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207144830.711745-2-u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

On 7-Dec-26 15:48, Uwe Kleine-K=C3=B6nig wrote:
> The consumers of <media/ipu-bridge.h> don't need all the *_device_id
> that are provided by <linux/mod_devicetable.h> but only a handful of
> them:
>=20
> 	$ grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl=
_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_i=
d|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp=
_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|=
mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_devic=
e_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?de=
vice_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_=
device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_=
device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_=
id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_devic=
e_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" include/media/ip=
u-bridge.h $(git grep -l ipu-bridge.h) | sort -u
> 	drivers/media/i2c/cvs/core.c:acpi_device_id
> 	drivers/media/i2c/cvs/core.c:pci_device_id
> 	drivers/media/pci/intel/ipu3/ipu3-cio2.c:pci_device_id
> 	drivers/media/pci/intel/ipu6/ipu6.c:pci_device_id
> 	drivers/media/pci/intel/ipu6/ipu6-isys.c:auxiliary_device_id
> 	drivers/media/pci/intel/ipu-bridge.c:acpi_device_id
> 	drivers/media/pci/intel/ipu-bridge.c:dmi_system_id
> 	drivers/media/pci/intel/ivsc/mei_csi.c:mei_cl_device_id
> 	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c:acpi_device_id=

> 	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c:dmi_system_id
> 	drivers/staging/media/ipu7/ipu7.c:pci_device_id
> 	drivers/staging/media/ipu7/ipu7-isys.c:auxiliary_device_id
>=20
> All these get the structs they use via other headers:
>=20
> 	drivers/media/i2c/cvs/core.c: <linux/pci.h>
> 	drivers/media/pci/intel/ipu-bridge.c: <linux/dmi.h>
> 	drivers/media/pci/intel/ipu3/ipu3-cio2.c: <linux/pci.h>
> 	drivers/media/pci/intel/ipu6/ipu6-isys.c: <linux/auxiliary_bus.h>
> 	drivers/media/pci/intel/ipu6/ipu6.c: linux/pci-ats.h
> 	drivers/media/pci/intel/ivsc/mei_csi.c: <linux/mei_cl_bus.h>
> 	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c: <linux/dmi.h>=
 + <linux/acpi.h>
> 	drivers/staging/media/ipu7/ipu7-isys.c: <linux/auxiliary_bus.h>
> 	drivers/staging/media/ipu7/ipu7.c: <linux/pci.h> (via "ipu7.h")
>=20
> So the include for <linux/mod_devicetable.h> can just be dropped. This
> drops a bunch of build dependencies and gets us one step closer to
> remove <linux/mod_devicetable.h>.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  include/media/ipu-bridge.h | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/include/media/ipu-bridge.h b/include/media/ipu-bridge.h
> index 3ef94c2b7678..c50e43bf8b07 100644
> --- a/include/media/ipu-bridge.h
> +++ b/include/media/ipu-bridge.h
> @@ -3,7 +3,6 @@
>  #ifndef __IPU_BRIDGE_H
>  #define __IPU_BRIDGE_H
> =20
> -#include <linux/mod_devicetable.h>
>  #include <linux/property.h>
>  #include <linux/types.h>
>  #include <media/v4l2-fwnode.h>
>=20
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

