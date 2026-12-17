Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534684;
	b=UKVNj09SAht51o7YI6me63TjTvOOrjQbDgv82mQSIRtJsbq8Z8hndvrO19SMPeo/FOxb
	 EY/9vpN/QgF6wibVf2sZd8SVtnmgPMUQpcfhqddg420CiMMWnqHDf2imaDkQoI4lNk8OT
	 gyWNzQOrYSl/hb/KR5oYG2lvKPqaOEsYZZZrWwk7CkH3ixUNoxm8VQqz+Pr4XFaelq5dw
	 UZoO0K/j9uUDbuNep2mrqpcE6GqnSVEowzIUgVOBW4R7M05SsaMU2lp8bhwA4ajHYQ2GZ
	 zMS+nFx0k+qgwhOog8g+R9xXnNyd2Ux9rfPvqYBlCtfYtyUqZAWC5dGDEsaJMBpIWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
	b=Iik5a50PWqddGLFewiIbOx9PAecSWQJuoQjg/88XvmHvKMWOi6zB3zLCsP1E8meTM0YU
	 xp02hrhXrVf3jNvKurqHAq3CMfuCFptM5iqdzVtEmpnQGgxU0nwiyGzIPoG2gPio5RKbR
	 VP2zETa74DIvVUn1uYT9KHU6b1aq/0+d+n8dpowLcMCOdSIWjYQWF+bQ74Bko8iG549TU
	 EUVKr2rWHeykCGaWJs9QY9PLFv5twEChE33PGW5FxcJpNK4/pGM6vMfTBCI9jCQ6i0PP2
	 vZp8pSg1PzhGapJLnJWH4R387wShblh8LgVCL3Rh6cNVnklcHOwNuJfJ8JWsEwjTIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB34606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB34606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so520312b3a.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534683; x=1798139483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=kjs4tzApO8vFe+R/UB8U0q27y03LnXr/w79hWvTDFWDdPgV5+gMzOTNviyt0A87k/K
         UyRghsJq9b3FS81DVJMbDEZLddJD3SZf+Fmk3sA4HRDaYf7PC4kj4tFsvYv2zGGgbN5k
         kE7Q/6BqkFUiG16FASPKONVApX5tS+oeT+CN6Ah0pJUk+8Q2OH95tEAJ2GuS3P+T18Us
         qZDVxD5HJKMUXyCIn1hS40QJyBTf5p6b+ThBjIiNh8mbb1XN6sF/CUlIuT1maobbYNvR
         0+OJofs2s38OKU8URHPHSmYVyV6qiOnh6KPn/aUJMr5nyqXTHGuHQCL40/YRRw5o+VVE
         6XYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534683; x=1798139483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=IxgthPaaJIa/5nsLOqqwZ14JPayGqNhEF8Dx5OXS4i8ZR+PvqF0La+2/EmonAuJone
         316uZStJnYMEzp+MJ2gzNG8N7J3XqJVVhpzwTZJmX3PcA8TkGthVWKuHE8j3VMu3X3Mh
         Wddg4Z722r1ejSRJBY4q0n0Xahq/c7K5WkDC1zJJSO8kdS3rtHul0hxgG6RE8rhwcs8z
         GNwZu0GacQfrEtIArpYlb1BpUtEFGtA+7ilBIiPr5vc7wCCGXpZ+pnvhjNrwtCf2Q3ig
         mxadPwi2m7TdHHHCspn3OZN73TrK1r6PqptN7bNwGjj7OtH8C1dRGUd/Anz2NlFPckbT
         wIVg==
X-Forwarded-Encrypted: i=1; AL+hErFBnDZimdaz3ogA2y4p1DNO14xrttmeMraZnAfg2zqtwqXJf59ZuM7Cb5/baScPAJ+Sbwsr+64xHq6HCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbh4IZje0oCZ97yyfJqxj0jzDWlqrPX/NxziYPebqe8e7dkJcy
	jB5E7HU8vZuyw7RAMKOpaC14pTVVLZ4IfziwsUExUt0yEyqIqWvJOxD9fux+RA==
X-Gm-Gg: AZFdTZe4pWlj8pnStFu6o4uclBdPFaODgWUqd+Dc3a0MYKPIIGj87Yg0OEx6/VsYS6C
	ZTFss1kEMfM7QIs/MqqIaJke9+fV6Ymkc9psAGC4BVjhTn8BvJjsoGT+jNWLrKk4LPoKd6248Qi
	xdNz1FtUT4i6dJmu4QEiobx7or+sWb8mGA3ZnNIQ4QEriiHYyk90tsJN64ciSmX6Z821tmJX5VH
	+o3xUKNBSipqRZ2cnrhIvJ8HUwhpgg9VqTx5fWoKsZcQfsJmLSVwggpzsecqpU9QTiMKyW8aQON
	bBbU0CbpWZFrsxPiIk8cdeeKuJW/HYKXQuNqVPuhe596VT/mpCYZQIQccxzfhlYSxv7BU111pP9
	3snEJHKPHjS0pvLFDv0Bv8QN+3ZY6MhYuJ5iN39HHRZV93DHe/o9IPcdBmU2/HaHR4lU6VgIq10
	Xw1bwZz74wtAsikM5IEQI2pvs1i6stPaSTATEjE4OGv3e90hT8+sXIuTM/ZJIHUS7/4QYBbFwxm
	vfz5Ri4w1wROKYxYKL8bdV0UeoZ84MeQapnAAHW8DlCNY0EarFFfPq8keMsDx0om2wRtFZNH5ze
	WFDxEnOeeISopIOqTnWjwtxVfa+VDYnL78WpH/V40JS3hdBHcpz+Ui2j2zrMuSNDWO6+ysGnvNS
	a2SRScahYKn1YDhi53RS8NDWlgyc0
X-Received: by 2002:a05:6a00:4fc8:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f210636f51mr2305261b3a.37.1797534683315;
        Thu, 17 Dec 2026 11:11:23 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm9143442b3a.10.2026.12.17.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:22 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 04:10:56 +0900
Message-Id: <20261217191056.3522347-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170606.GL3157946@ragnatech.se>
References: <20261202170606.GL3157946@ragnatech.se>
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

Hi Niklas,

Sorry for the slow reply.

On 2026-12-02 18:06:06 +0100, Niklas Söderlund wrote:
> If we can't think of something smarter I think this. Or do option (a)
> and switch the writer callback to void to make it clear the return value
> is not used.

I'll go with option (a) and make the write() callback return void.

v2 will be three patches:

1/3 account for the header in the bounds check, with named constants
2/3 use the same constants in core.c (a pair is 8 bytes)
3/3 keep counting in the writer once the buffer is full, fail
    risp_io_params_buffer_prepare() with -ENOMEM if the count is above
    the maximum, and change rppx1_reg_write to return void

I don't have a board. 3/3 is build tested and checked with a userspace
model of the writer and prepare path only, and I'll say so in the
patch.

If you think of something smarter for the handlers, I'm happy to rework
3/3.

Thanks,
Hyeonjun
