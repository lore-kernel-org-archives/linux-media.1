Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832367;
	b=SeNmIRNwJWgiP9wbrrFmerGLVzf6KA++R7+DqfDp5Xg9DO4qrWRB4kpbX2s5tTULOiwJ
	 C8izcJiyYkJei/qvkkUdLilT2LH3RcXF1Zdy3d7iS55OGSJl8xznthpDLJTgfsO+rN+A9
	 aqkyr2seaUFzzdPqyI9qmSzrPTieEVkDXDKnIHmIeZ1XvtNBJWSfakcY5qtfju2VgeaGK
	 7XH5tHepzJUEmtfE1+ZFpTIVkoRXQwtC16PmhIF10QZ563gaVgxhNpG1eSshhFL+2vnmI
	 Toa1MNQqX0ANJAdwEW3PeQej8K3vBc4SZbeHH+PVgBlzOhMBZ0d2XIs6BxWCPwXkx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832367;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CoPeF8tJRRnioQG6kPer8wWKhbgAuGTzu8D55B9hGOY=;
	b=hxG4/1CLx/oU4MlcWRcUT6AgtHF7kOgWOu7OacQK52C6mxwOW2TsTUVsPbto7JyZZu44
	 Z7iUcxi+6lbHHshIGGamKhzTBYaiYNCbxlqKEjbDWXNmp2MfQTJ7eOKZpycevS5VLYfh+
	 t+UGgO1rt/UD+3bYazpF/7gCdZw5Y13WaQsEEt7HloGO2b4+S7Oeiewb0fQ2vJkGbwhcE
	 19O1fnkCgGL1LAufTg6CeHeX/hqBIxbhqdj4SSmxQZRXkAjFkxT375JVgT0abhspa3E+M
	 4ppPIoMht/UjIz6sxNolmWE/2cZduqOwldZ8GGhjTnpgPJIkjyj9W2BkU3ZvgGn4JAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b="2CjXgY/k";
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2171C606A31F;
	Fri,  1 Jan 2027 19:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2171C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=2CjXgY/k
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id E76A353401E6;
	Fri, 01 Jan 2027 20:39:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1798832357;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=CoPeF8tJRRnioQG6kPer8wWKhbgAuGTzu8D55B9hGOY=;
	b=2CjXgY/kpR/yKrZIj1JZ2UZzy5eOfnr80l98ciNuhUj+hmzuonbyQ+1n9rn9vdzc7sk/ed
	B80fm2eXkx9bRHYk2U9d0f3rvx7swYdtqdi5h3fxSmmpH74GLlS4xUHjmMCIiL6B3/1Ead
	VND5GCKtL/DCIHs2K1sTzS/75HAkB04=
Message-ID: <18a18945-2cfc-47bb-a88d-25a509aa609f@ixit.cz>
Date: Fri, 1 Jan 2027 20:39:16 +0100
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
Subject: Re: [PATCH 0/2] media: i2c: ak7375: Add Asahi Kasei AK7371 VCM
 support
To: edwardjessen@gmail.com, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Tianshu Qiu <tian.shu.qiu@intel.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org
References: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/01/2027 20:25, Edward Jessen via B4 Relay wrote:
> This series adds support for the Asahi Kasei AK7371 10-bit voice coil
> motor (VCM) lens actuator to the existing ak7375 driver and DT binding.
> 
> The AK7371 is used on the Motorola Moto X4 (sdm630-motorola-payton) rear
> main camera (paired with Samsung S5K2L7 via lens-focus) and shares the
> same I2C register layout and active/standby control register as AK7375
> with 10-bit position resolution (0..1023, left-shifted by 6).
> 
> Verification:
> - Tested live on Motorola Moto X4 (XT1900-1, 7.4.0-sdm660+): probes as
>    MEDIA_ENT_F_LENS, links to S5K2L7 via MEDIA_LNK_FL_ANCILLARY_LINK, and
>    passes a full focus_absolute sweep (0..1023) with zero I2C errors.
> - scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
> - make dt_binding_check (dtschema 2026.12, yamllint 1.37.1): clean.
> - make CHECK_DTBS=y qcom/sdm630-motorola-payton-boe.dtb: 0 warnings on
>    ak7371.
> - AK7345 and AK7375 hardware variants were not tested (unchanged).

Except testing on the real hardware, no need to mentioning checkpatch, 
dt_binding_check, nor CHECK_DTBS, these are considered always executed before 
submission. Also no need to mention the untested variants, as it's obvious from 
the code that there is no need for that.

Thank you,

Reviewed-by: David Heidelberg <david@ixit.cz>

> 
> Tool-Generated Content Disclosure:
> - Tools used: Google Antigravity (binding addition, ak7371_cdef table,
>    commit messages, and cover letter drafting), scripts/checkpatch.pl
>    --strict, dt-validate / dt_binding_check, and CHECK_DTBS=y.
> - Scope: Binding, driver table entry, commit messages, and cover letter
>    drafted with AI assistance and reviewed, hardware-tested, and signed
>    off by Edward Jessen.
> - Not tested: AK7345 and AK7375 hardware variants (unchanged).
> 
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
> ---
> Edward Jessen (2):
>        dt-bindings: media: i2c: asahi-kasei,ak7375: Add AK7371
>        media: i2c: ak7375: Add AK7371 VCM support
> 
>   .../devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml |  1 +
>   drivers/media/i2c/ak7375.c                                | 15 +++++++++++++++
>   2 files changed, 16 insertions(+)
