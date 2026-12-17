Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=v1P55f3VdtvITnV/vBeDGH9GQQ4WipE0kdMs7/Bk92fd3xE6qHT0ac3WBbllGNz2z3lL
	 qem+jl6NkQDpaRSob1gCTQlfdgUjfdgiOOcWhrWtln86Xo1o2lcqZwEStI3kgHrryhXDF
	 3GkGnx6uEW912u8O7m3DEHKyMwvdsEK3MZmauDyezDoAU+jZ1cJ3HR3so8/OA7PZVf7w8
	 +TyA+kr8Fkj77wXc2WUPoY7lkEcfxHmD7Lfl51x/nSEKg7gEPNiy8zFhvc3OaedYVzfKi
	 fGDmfNzccbjkCiySR6ju8La4BGOSmupiTiy3rJNz8rcRFndp3j9Kd7Ok/jjqAhdhv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=P8ykStgKAYfSP5RChd3ZyQh33vevWIs8YPkCwk5pPQNFfS8Umf+L2RquyuJk6cNT8DcY
	 4gwDJAuHeFGNngCUzYsPhP7CbkrD/svEPJ77Es3+mKL/oTMrRY1MWvznCB5O0Apmf0kZJ
	 ohoO7S3ndH9UYKfJhjMwyvJzwBlG4MdoUN9u1n0CFw2Fn3Nfp9BdJHfa6Kr45UK1/YSlJ
	 NhX+4NgyOR+3PvvEKpPGvv4aGL0ZMp2bmH9d4DhmaQ9CzXXtpO8XQGKfGGodIUkUnlnnC
	 qXd+GYDXOZK0gYxgOqpRVT782my/oL+tO/Qh2gzFdxaqQ97TPiHdd+0MU/7636uDmdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCC606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271458f8f.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=nxSGSPjB8jr5onoXIfLUAAxXqoyKs9Ce/l6xbqLfZGXVn7sEjHl2Yemu1cIwKEdMC8
         RsbjSR8KZdUMRsNbz67esnKe/ancEQQnkJj3QXgZD3t45q8QOAZPVc/ghkBn9Tgty9Dx
         w7revujnwgIJ7cjpBOydJu6ZxFI2l7W8wh4xmraWvUIMotw/BRCo8oRBBWuOe2k0UMWK
         cEwBhcfmR+aDLND6B87stlDcWDuoiy3I/6et3lQI8uEy1ZYo6Rnn+plfa9wmA0NezJf6
         Wb00MYdClUWSTH66HbdOCPP/CRmXmeTpxIigeR1GULttP/y750LZyx3l0EDM1BfBZAde
         Z6jA==
X-Forwarded-Encrypted: i=1; AL+hErE4nPawy/eoOz0xQ55IHTKUJarbJridn3GpQ1ANH3MSSrjfAkJAcXYYqBd6x+tD0sRewgwMRaINGsBZxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/v0nWNicSWq1aRSBxTzfT1hNZdnxvCahs7sfWIGgLB3PUVV2P
	TKQcEXYrTVyvVV6sWblaIikQ34MMscIqAnrDKpiBP8YkhsfsPktG6ZXT
X-Gm-Gg: AZFdTZfFfwNNHnNUc/NanIl0gUx2RNfMWq9o+ZrjDGtmm1INdPln7FGMY8Dw8mMDCvg
	mvsYXH2MgTd7D+Fp/8HiJ+shx/TBNZthVJ+/2L1sS7l3tcslMUiozcMG46h63KmQNyY+MjGfxk1
	+TWhxcVhY77pPu7uce8iGicOXzsfqMHZQ/0Inn1tP/ssC7a/FCdtxCCMQUfZ93fcv1xys1b3hKE
	F/cN6F3q40kNmptjfaHEHRARtakCj8w3qkENTnNoihY+Avcs4kkcDNIWAqvWdFbqZ1t5tdpYw6C
	VYtdby/z9njjLvVRlkhsOBGZe5uY9HqT463O5nxnwSoSRgnjbwsq9f0ZGsdxnDkVuCnOyKKy8FG
	5GYUK+AZ7a8uf19VJaqDWkHQa7IUEpkex6WEdPkoy7t1ne9+lwgpiV/7Aski3W4YgpfmjlwgK8d
	xOmuTH+6R4ibPHzOCpjnThxLjZOFHSOWAAvPNNAOFonMGg44XBiom/Zjy7R0to3/aoP2jy57uD1
	tRSkkekDgLcFuOqkx1DtafaThSGkXi3sV8zOkclGPVP/7893/T/Oij5i9FJqRDFbflA4A/SAiRB
	Sa7pmR7lcqZQU5ArsjMH9FhDY2aA5imwtszWfQYGctdHX2I3ynQZR2l3GhPQ/wCpI3rykZ7L26z
	jKkz1lCFV3l5PXSekQHIHUyWWh9Xq1TfE+82k4tIpLP8CTuX8BD7kSwyXpfVm8hopGav24mf3lS
	IgcbbUVcjEcQRfCA==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

