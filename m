Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923828;
	b=kffJabr+tc+tUUVkt7M6cjGfkLBXeoTgMAHo+gXokrmFwP9lO0Lm/bN8NfKCYObhAExj
	 ZJzHvDF2xejh332i9y5ksWHTyQYNydGY6Tw7j/DJ4t7UszzSom5b+632klWabFFe6eFUP
	 2duiY7nLeQcXSYVYOecN0i5FUGrkwvoC92u0e18JDzrkbev/usHrtBl6tnd2w02ZJPeVy
	 hXYr4Vr/6kKdrzh8Q9lxErlc/B1ZL6z60kXXBJJg/lk6iNS5FhZ1GgSPoZTgYwPOVmJPV
	 2IW8q8jIgJ/Io2bi6r7OuZvSk5hQoow+JDWgRzZBhLaD+7wOFivgSBUvRu2et2tiu0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923828;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z8NNUEDOQXP/o6GIARFTO2ADfWkIChTYiIkxJRryCtQ=;
	b=hIR4qFJ68A+DNNvF0ahNkiEKjdLvz7h8jMKIlO0LevGXP9Tgod1SXZnWDiLY3wSY7RLd
	 YnDksVRPaCBPLJyV0QCrVqp1Ox5ijCRb5IUdimZdP1TyNQmzCcfY+r/9x/LibSbCpIR3/
	 w/XqibmUX8k68JqxP79VFIPo8E+37uAV27iEkvvBIuYdBzJlwsrsdt58kTWQyd8FOWC6S
	 cUsLnWBTypsoxYzldNm8gMuaIDFaByNBWc40kSEozKaAxqZ0T6/nyZXcLFe5elxJ/LlmM
	 PhU0qxHYzW2QLMv0xyaXtf5OothcPLV6+MUHwT6kR9941cxdk3/fl7R08MviZkx7QMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AOmRrWsA;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A6A606A31A;
	Thu, 10 Dec 2026 17:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AOmRrWsA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796923823; bh=Z8NNUEDOQXP/o6GIARFTO2ADfWkIChTYiIkxJRryCtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOmRrWsAmj0UV68SDMqFRPZxwsCyIGoBwspVxHN2zHIOpvb5TIFXEjgoJ/AeKom2t
	 hlq4IkduDc4A0E08ke6mIfz1+tV0xGbVmTypB0qWzWZrAbfQwKocTzROWKRQYTDjqo
	 FTqGX37rY2ZEcVtPJb1UwjRoaQKvG5BHSFHyO3EQ=
Received: from aosc-gaokun3.lan ([113.200.136.234])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 793A5EB8; Fri, 11 Dec 2026 01:30:19 +0800
X-QQ-mid: xmsmtpt1796923819tysrj8k8m
Message-ID: <tencent_F403E8FA6FCEA84925E3B6BC4B8ABF10C309@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X4fnIIPYZ1r1c5ZS8Gur/EV8Yutlw8865SVuUphlK06PhzbHHbP
	 /iz1j1kjpC95mWVLKn3Tv094BLdeiddQwdw+DW1IHM6NtNzjTgqjpqLDhhD2W0M+X36nZxkc3QxS
	 1P7LnjAZpfbo3rDmG2TacKiQMTNHyhcqEXSgPClg/wj7X/vt1qhJdpKRtc3vrx74zUy3vbkcyicF
	 8wGAsS7NvyZAEKUczF7Xo5bxCNnbcaxRLSFaR594XW79+YGWbSCPLFY6KWBhiIb+sWlSarnruU/h
	 0FKxE89QpHg63ZYUcRH2sLaUJIEEWUDrbSnRD+ffR42z/qJkbRaSpPWbjPMOwF4NSbgfxKRitCBO
	 U/DZOD1X2KmsT/6oEkH/l949o7gxdQMIJiWbebxjH3AYkIHkJlbIt/WXuMdRBz4bsj5mDA9m8rem
	 Ho8PjJd6/xUa6mFYRl/CaboYyFUmJd8NVSrJXyhht5onQ0XlTbijpgR2OSBW/pbWRlTbsQqmGsIJ
	 WhLfVyl3GFrIphUThGnil9e5V3pVkaDnLah0PEc7JO+6Tssql25QqyIF36Ccq6G4dzTd09M4OxxR
	 L36LfsOd8ucE5B3iUINJQR3PTHdN4ME/ToKw9b+UXOt1kDRueCdslCNMW7Ekjf5BNTIf+ZgP2z3E
	 4v/7Ft5QxyksxqMHQP/12ru20AC+nimtSuqFE4WdYzCFRsCB+Z6U6Bp074R+kRDhoJa/+MwtE3/D
	 w0flWzbdsSE5uWIRsZMLNa+I317j2NARrqApUx1cRQUEgXi36MNn6rscDaVdWyPU/zbAwXVkYF3m
	 Yx1x2cNB7aM16JVqIfw9Q4kFgMTS3NXRoZEcazJVvnqEUhaBQiC1lkognt36eC35RvwpGvaLPmpl
	 l/AALurAKZMKJFbFspEhFvvGjAg733SWIYmW7JLYKYPJWMhXbx1mIfrCfxmqiQp7Da7I+6PCImaC
	 G5NbZKJN0DYrGcqpsFvY5qtiDtZ4iXxALxNVFSz4JpsC79PFoJ3FWyVdVZrbcf2QrhbWNgLCtBh5
	 s3lAB3xsAhITZPwn0C0WVC19DE3oTugMpuiWRq5tpNorD4otJWn3mR6AKXEB3QHRLHZ8pBhUoyuj
	 ulYchGt2mvgRLcHYRu9iiLqCb9NFEIBUVnQG/4
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Gray David <3059305632@qq.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrey Derkach <gabin278@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma_buf release
Date: Fri, 11 Dec 2026 01:30:20 +0800
X-OQ-MSGID: <20261210173020.7402-1-3059305632@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com> <20261209215855.4142856-1-gabin278@gmail.com> <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Shawn, Andrey, Loic,

On Thu, Dec 10, 2026 at 11:09:52PM +0800, Shawn Guo wrote:
> I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
> that goes one step further and needs no reference at all. The channel is
> only needed for soc_data->sid_pos, to strip the SID bits off
> buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
> in the buffer and passes it to the DMA API directly, so the dma-buf ops
> touch neither the fastrpc_user nor the channel.

Thanks for the catch on the fl->maps reference cycle! Saving the raw
dma_handle in struct fastrpc_buf is indeed much cleaner than holding a
fastrpc_user reference from the exported dma-buf.

Please drop my patch ("misc: fastrpc: hold fastrpc_user reference for
exported dma_buf") in favor of Shawn's version [1].

I tested Shawn's patch [1] on SC8280XP (Huawei MateBook E Go) with both a
10x deterministic dma-buf outliving-fd UAF reproducer (0 oops) and 5x
consecutive CDSP runs (MemAvailable stayed flat at ~11930 MB, no per-PD
leak):

Tested-by: Gray David <3059305632@qq.com>

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/

Thanks,
Gray

