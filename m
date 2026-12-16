Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433436;
	b=WLP2UVNA79XyTbTU0+RSoF+WCn2csSkcUj1kXp3WBcufbRHydO0oPhIG9FU8nJRZlsyu
	 tBOHjUQUkqRq2WW5jgHK5qDaga9bCInYn5XgIx0maBLMIW+0NMMB4GJxglT1ja1PCFbSN
	 izzHLav0qEv1CVwovb4zO7/DlrPJ8cw8iau+BoLMn2p64TyneCUdR5JJ5zWp4wpHzcq1f
	 oJ6VWKyQd/ozdkq60MQQqK/DhusTCSEf5B8ZNoDolvr4/vv8L2fQdSRrMqVyN2pgmKOTy
	 I5tv26gLEQdOobEJlqd18Nl+e/v+I9fduKu36ehHYj3AECVZme8AtXcMBvM14w2oXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433436;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=/+SlUllgh6v3z5OPxslyWhmxlRzlpdY8G6KmGtBzgPo=;
	b=J68+8xVWYCwPkN+LRodM75GW94xyZBdCOS4n6YxNTEVNVZhPqLR3CaY53iorSlmTDlgv
	 0y1Pk1z8TngutomXmFNvpmNrZIplTj1QooUiyafFEiLoR6Io6RWYjEfKURMQeGNuHaAOX
	 /sxvGPJEQFRzqNcQdnDD+OfpUw25w1undwcJW0bfaZPyAJK1sKIOmNZt1B9NZFIxrODyo
	 36QRfAK1delEH/R72HPzo1LkNtQxVjxya6ptIJWDsAENSkIIVzOwQY77hG/87MUvf+dgh
	 8ORkwxl0hk+mQRegTCoFs2fZZONiUT+uA9Ik7Ah4bMSmiC9vJdMrN+97qMlctVwk2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pG+g7ngH;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C7E606A31D;
	Wed, 16 Dec 2026 15:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pG+g7ngH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797433425; bh=/+SlUllgh6v3z5OPxslyWhmxlRzlpdY8G6KmGtBzgPo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=pG+g7ngHOsEcbOaERXnPySQQgEhjS/LacHzLcQPxSNDb/xnp9oSTSfB7ZoBIiTVSF
	 Kmz2SwTgiTTApxKnicw4XGgzIhdYtwBEhQNr//ocrAAOUufjj7fLTg4wAcyIum3b6G
	 to1HlWr/qjPXuV66GzGWq8pxR76jP1ShWe4fqE9g=
Received: from localhost ([120.253.195.162])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id EB1028B; Wed, 16 Dec 2026 23:03:43 +0800
X-QQ-mid: xmsmtpt1797433423t2u7l313n
Message-ID: <tencent_955E90444E5F6AAA1DD915406E955EA1BE06@qq.com>
X-QQ-XMAILINFO: MIkGUgXRKijCo6+qJnD1q2SqZDof+SDjtsRzlad+duf1ZTmGXe8OrUfDuua1fI
	 0qgbFRUoR2V7nxgNuejWaoQ4eHlE0REsIk88QI8Kivnlgy6pVC9sndWZ0ZaJxGIkCLGkys7v7GcE
	 FDDO9C7vxNYEvI03nx8WFS0WRfM0Hod8Wbzxg2zNyuGjAa1+f18jKAPYt0vbwsVIHC1Ry1v0KpeE
	 v3pXDATnhLiqUmWtn28X3+HKdSl1wG49LeUaLjzhw123WSt1t4fnQ7PYTwoLXtJzqbd/m5PA837P
	 XBJ/X1OfLfM/RLHpztnqz9yuVFrwS/NbrSr57brNbW09GwEK0R8ypWTnLKPl332zCuXdry/w2eoo
	 EwmLUOhtiH4n5/gHnKMRPZ8c793svVosGGcHzquvNppxFkdMZdizBv2gV1AzcgRJLNXamurWortI
	 +tGUj+Q/ViO66ZbYb20EJDliJT+ha3VZjXwS3c1IzxQi0wjP9sYMSIxyrTjuxKqw763658+T0n+Y
	 d4JNWA2AeA3jcPDgIsSMk6PjqvCJWUDVEbwf5HtpySShnLoDkwNN/uQKw4Z30zWgDUV3YQsOk0uv
	 +cn4qT708G5RnZ6sDX2Cs7nZO7mHMvLWBS7pWEb+rq21fRO88mhHs5vAh6xS5ek3sRpEHYWGQ8od
	 5KYq2c9k4XnqceqmkZmnY4P56/SWTMBkAb0EtZAAlPj/J1sim4A5nBrf16m4P0u9IwaMs4A1AM4h
	 +qrD+mWVId92qfvE5+lp+CrvYdX0EVV3BaDlbrNRNEZCF5VdQJm54/JIuwIHcIByyhfnD04vqPCu
	 zoPIDgI/ABS+WpCUgicG5y0KKXJC6LbPwhKriTYLaCcEGI5J7A8Zs6mR1+SLGmiZn2xahzZgDW0A
	 niqKwZTETCbsRnm7D1CWn0QOHLg+TdztGmWJmlPwXUOuKrWyfWxXMS1gSrggP7CPrj8D4uW7AjUX
	 TdM21FhLnNWCsiwig+Wp/+/FnIfc9zv9PEIeCcs3VCyx2ZjBzPkGiqoLaMb5wOYIgrF9/zQ2KzEQ
	 i+dgUfPOj/BlEKDFHJqw4DPTAL+tP64octx9he/BRH7KdzZRrmWrzn/4glbM+Bq7ccqxomSyRgTd
	 xayX8WdyojbzpAWAZQhhEhnn18LA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Mingxuan Guo <gmx472@qq.com>
To: Martin Farias <dev@farias.me>
Cc: linux-media@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: iris: H.264 encode on SM8450-class Iris2 (VPU2, HFI gen2) cold-resets the SoC on the first frame
In-Reply-To: <20261214215559.529696-1-dev@farias.me>
References: <20261213202621.158194-1-dev@farias.me>
    <20261214215559.529696-1-dev@farias.me>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 23:03:42 +0800
X-OQ-MSGID: <423b2b055b5249e69fd3088758bd6453@qq.com>

Hi Martin,

We have H.264 and HEVC encoding working on the Xiaomi Pad 6 Pro
(liuqin), which also uses SM8475. For non-secure sessions we use
the approach you suggested in your second question. We map ARP
through a separate CP_NON_PIXEL context (VMID 0xb) and keep the
frames and bitstream in the normal domain. We didn't use a firmware
property to keep ARP non-secure.

One difference from your 0x2184 experiment is where we attach the
stream. We left SIDs 0x2180 and 0x2187 on the Iris parent and gave
0x2184 its own DMA device under that node [1][2].

    secure-nonpixel {
        compatible = "qcom,sm8450-iris-cp-nonpixel";
        iommus = <&apps_smmu 0x2184 0x400>;
        dma-coherent;
    };

Our driver checks that the child has a DMA domain distinct from
the parent's. If that check fails, we expose only the decoder.

We use different permissions for the buffer and its page tables.

  * For the ARP buffer, we use qcom_scm_assign_mem() to transfer
    the backing pages to CP_NON_PIXEL with read/write access [2].
  * For the SMMU page tables, we keep HLOS read/write access and
    grant CP_NON_PIXEL read-only access for the table walk [3].

The IOVA range also matters when considering the v7 Iris context
bank series. Its non-pixel range starts at 0x25800000. Our protected
ARP window spans 0x01000000 through 0x257fffff. The 204800-byte
buffer at 0x257c0000 in your downstream log fits entirely within
that window.

Our work builds on wkai343's Iris2 findings in liuqin-linux-kit.
On our 7.2.5-based kernel we encoded 600/600 H.264 frames and
1800/1800 HEVC frames at 1080p60. We verified both streams by
decoding them in full with a software decoder.

We haven't tested Milos firmware or encoding without ARP, so I
can't say whether the same mapping is needed on Milos or whether
omitting ARP alone explains 0x1000005 on your Zenfone 9.

Thanks,
Mingxuan

[1] https://github.com/Seeker0472/liuqin-nixos/blob/db81fba7c8c6852bbcf03a1428862e70f9444490/pkgs/kernel/patches/0044-dt-bindings-iris2-nonpixel.patch
[2] https://github.com/Seeker0472/liuqin-nixos/blob/db81fba7c8c6852bbcf03a1428862e70f9444490/pkgs/kernel/patches/0045-iris2-encoder.patch
[3] https://github.com/Seeker0472/liuqin-nixos/blob/db81fba7c8c6852bbcf03a1428862e70f9444490/pkgs/kernel/patches/0043-iommu-iris2-protected-page-tables.patch

