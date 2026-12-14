Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235065;
	b=T0hBpBftgGN/pxhgX7kcYtsXfX0QR6xDGsQG0t2EEMneUTnqK3GRAwqftRXCXAjPZq/F
	 4rVIFonevMR6Q+yj44JV1Kzvgrd7j3g2u/THDKzjT6oZZVIA7RmrXhizDOrrm10St+7aK
	 PiKzf/iUEHSMgpm8vr/Miy703m0RvG+e6bc4oE/bn0knr1lo0OBAsDsX2L23uadXtz68v
	 onMWJAL/PN4Gb2cR66BtoXu6lqP6/v0aztRI9lymFiw+59t+IdoEhxuwcue1M+c1A+Hs3
	 kelfFiXKopP88+pTpXl3Ga9Hwww8kLswI+X+aimQdaBfg+OiWTWlGLisfcEMrERPsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235065;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RYu+/XV/4j4WMA/oRIlVIO5xKtslhtwadHKyozFmZN8=;
	b=UDvwpXF1YKym23FXWWo+tGBtiJ7ICoX3MQnGkbvbx+RSt8g57V591dgjkce4nHSFlheS
	 0GlaJe3OjeEFu/q7b3/VfoK9J1ylcHuMVv7ICH/jvDHTFECcOalXdMGlyRg8eqO64Enqv
	 N6KwIp8+BJNT0HmfdosPreJvsjCXQ15YC2NxGRrOQ81KifvY7eb3FWjQ6fxfzfVLDdU9x
	 zs2LTqWsFKSWcXmt9ac3d9BYB5YWoI+4cgHuRVIQBlGz9kkZr9qMnErPmx2pU9XiA7KQf
	 mJuVMVM6EsSbeBweeX0856GPxWsIjQYNO8IzMv/1zFiB6sQNcEwzpBulEByo6jrjDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsBKAtQz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5AF606A32C
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 07:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsBKAtQz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797235062; x=1828771062;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RYu+/XV/4j4WMA/oRIlVIO5xKtslhtwadHKyozFmZN8=;
  b=hsBKAtQzzS5BZwu/SQG/t0GvKoGQQfves3cR7e/FI1wKGRV/PhE7RpeU
   1vJwY0OtqzE3m6xTsJ9NSopqjUkr70t2NBM81e5BZBynY6qDbb4iNieKS
   8CweEA0bXNrCzJJdHmu9MQXcRAP0SHJeQHAbZ7opOYJjg61x/h1ZL92j3
   N1C0lpZDXWDjv5fUANdmI1w30FDRGhnv3yxrAAvpkTL7ShpuHxPQzNb1E
   Us6hnEOfGiSXIzHW5X72JwkXvPKdVvExfl1vfFUZQ9+VyWl1aEx6LylBl
   1GfK/JPSu91nWZ+0qMNxJPWW//D3bGFLVaK6d3uW+w4PdqnnRKyw39ppH
   w==;
X-CSE-ConnectionGUID: f6Rlh4TxRLufV3dh91ccsA==
X-CSE-MsgGUID: DkR0c4xcTIGX9kjE0d5D0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6241167"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6241167"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:57:41 -0800
X-CSE-ConnectionGUID: iKp/XvPOSaaYm8KqLGV2tg==
X-CSE-MsgGUID: LjMm+bLTTmStDjuFzcTIgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16719699"
Received: from wgawrons-mobl1.ger.corp.intel.com (HELO alaakso-desk) ([10.245.246.146])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:57:41 -0800
Date: Mon, 14 Dec 2026 09:57:36 +0200
From: Antti Laakso <antti.laakso@linux.intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, Miguel Vadillo <miguel.vadillo@intel.com>
Subject: Re: [PATCH 1/1] media: cvs: Drop IPU7 PCI ID table
Message-ID: <ax-hcN2TeCkt2llj@alaakso-desk>
References: <20261211104710.427284-1-sakari.ailus@linux.intel.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211104710.427284-1-sakari.ailus@linux.intel.com>

Hi Sakari,
On Fri, Dec 11, 2026 at 12:47:10PM +0200, Sakari Ailus wrote:
> The IPU7 PCI IDs are now included in ipu6_pci_tbl so the local IPU7 PCI
> IDs and the related table can be now removed. Remove the IPU7 PCI ID table
> and the related code.
> 
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> ---

Reviewed-by: Antti Laakso <antti.laakso@linux.intel.com>

>  drivers/media/i2c/cvs/core.c | 18 ------------------
>  1 file changed, 18 deletions(-)
> 
> diff --git a/drivers/media/i2c/cvs/core.c b/drivers/media/i2c/cvs/core.c
> index dedd79d2dbd7..a7dda4352541 100644
> --- a/drivers/media/i2c/cvs/core.c
> +++ b/drivers/media/i2c/cvs/core.c
> @@ -41,21 +41,6 @@
>  #define ICVS_NVM_MIN_SIZE	SZ_4K
>  #define ICVS_NVM_MAX_SIZE	SZ_4M
>  
> -#define PCI_DEVICE_ID_INTEL_IPU7		0x645d	/* MTL / LNL */
> -#define PCI_DEVICE_ID_INTEL_IPU7P5		0xb05d	/* ARL / PTL */
> -#define PCI_DEVICE_ID_INTEL_IPU8		0xd719	/* NVL */
> -
> -/*
> - * IPU7 PCI device IDs not covered by ipu6_pci_tbl in ipu6-pci-table.h.
> - * Once the IPU6 driver gains support for IPU7, this table can be dropped.
> - */
> -static const struct pci_device_id icvs_ipu7_tbl[] = {
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7) },
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7P5) },
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU8) },
> -	{ }
> -};
> -
>  static const struct acpi_gpio_params gpio_wake = { 0, 0, false };
>  static const struct acpi_gpio_params gpio_rst  = { 1, 0, false };
>  static const struct acpi_gpio_params gpio_req  = { 2, 0, false };
> @@ -1117,9 +1102,6 @@ static int cvs_core_probe(struct device *dev, struct i2c_client *i2c)
>  
>  	/* Locate IPU device */
>  	ipu = ipu_bridge_get_ipu6();
> -	for (unsigned int i = 0; !ipu && icvs_ipu7_tbl[i].vendor; i++)
> -		ipu = pci_get_device(icvs_ipu7_tbl[i].vendor,
> -				     icvs_ipu7_tbl[i].device, NULL);
>  	if (!ipu)
>  		return -ENODEV;
>  
> -- 
> 2.47.3
> 
