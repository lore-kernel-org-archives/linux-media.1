Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818612;
	b=QRgLaKQM/uO71ocERBT9PZweqhZ/9RbJ1sq8u7QZPlRXZ+3RkXKR1t0OHjaKm47O+kCr
	 /EzWJvUkD4fQadh/n0pxxWM0MdV0ZX9HXGoR/PtgGmPmztO6NiBSAUJq+8EEH4sP2lo5T
	 b483eieHEaC5xVP9Femml4iSVHcDSNlCgzlGhoXKL3gv3k9yqt2QZRxcK9p0gvBRRv8AS
	 4zrdAoUfXlGuaAkJ61TQ4lVplJnfuiy+MlbblNXWqDE8TYyEBbq88eDbuEM+5kcoL5qQy
	 6Jv0tGGrZKu1tYO4rEgsxfi3rSH5q64iMyRc6pGsfVrhgWglu0oXoh411E1lR1siKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
	b=acuTGwuQG4g3nc+wqpA083UNK+rXQ30HTInEGLZdd++5VUsxIKbmK+UwWwx3bNZxQtBS
	 itkzOv/ahi9s4tTdTmpn5feRwsCseI7l2SJ8Jeyiw7nV6aB5XI3VORePHVrcA5kK53qKI
	 bGCcVqVrUHQ/Gu1IpfZ7HgkagtwclM3NoFAtoisYrUPJx6uq/rqIcCgQEA37M0YD+CAYg
	 qJCMrlgQwkViPAHxKbE+1EGHCD5g6pcZS9TtrUdAOgdEPWu+9/2dAxgfdopZUAr6Jraat
	 z8yoMSXjwudjHhpBB+OFqvRRB6+2oQ5KRs01XKpZTlcZeYHVf6hJ2lckoLbSHZ1b4fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B92606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 12:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=JzUX+8n6
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1558732c88.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818611; x=1797423411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=JzUX+8n6tLnTWz20wFj3RjqWnz3xNHjpSgxpNDiOVEAtqNZaI+95/Gyfd+zEq7ND0/
         95zKyybxp7MkG862n7YE8N/tHdGnMTGVTZYYRL0ipPj7NkgT/F++w9M8T1hAGABesar/
         Zub4JOu7EMSj6pN68eB9eOsaNCHzetBPwzfGc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818611; x=1797423411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XA+UL9OtDDKShqtSiYaKmUrujps3KzkimGfINkvQR/8=;
        b=y7URQXUtin2mcHqME1hGe/ZPE4VxCzC9DFTSL8pEq4/SnqVShx4miaQyN6Dv4RJppk
         JvUw+zo6U3/Qa/hHkz8gJNCYpJdFv543klkGAmcbDD9B10fQQrcxc2wOBv2gpOZTerzf
         RgddQ1OWGIPiUGae1ZZBwk/bnebsm7XuiEWabAhq7FpB4x7UoF1S/bfjkzB2cCs4Dx00
         BFGEBzRhNkE+thF0s2gkvQFEB8Gd60BITpFlp57idMCQULGDLVgO2hkjs+H/3kbLUEaq
         O5cJVVIHCkz16sRIJUv/W7pPO0DypSWt8hvblXj6zAR0UhdioIZLdBLP6b4j/k8JQ7l6
         lOhw==
X-Forwarded-Encrypted: i=1; AL+hErH89E7gTmuVzeGkkbE13l9Tsr/ZP4qaIWxkPk4HfeyVFp+Rv1oUGUZdFRM/jszOPcDWBHaWVuKdM+2m+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z85LeCa0iQvuw66buTw5igA+8XiCYS7EpxK/qe//W66yEFOfE7t
	dQfL7jbRLEZV2PoSkJHXvR8MGJ4AKYt10TIhLckKPMQQn0H5mwqk4d0qYEBAWBgx+O4=
X-Gm-Gg: AZFdTZcUSn7wmyW7czxnmD2AOCNt8FtyS7Rf2x9MI94vXvy7G03U1ffhBgdt3u2LvrK
	TBReue4yieF29V+f0yAFyrQotV4i4besSUSI626ABuCSYjANbeulk5mup/In9fvcZFOtdoZHA4d
	KbyADtunpH4NElJ5vOWqcIPOtKdlLAAEqhZKwwUzNCmYHk4+nr6b2X6Zfo8RqVLVbz1T30ZlbeT
	BklUpljsLzMiOb9kgJR39YhRnD4ROQgzt89UvayxliooGhuPSXQJM81eZBiur6eEZoKk4IY54Xl
	J/B4Yk6i4bWXf4zrugDx2WfCyCcDZcMYk9V7/AZahECYncQSzq4Ok3H0dIBuXKjIK0Za0LMlMEG
	nkbEZAZmCxkQy30Ivi3/MYzHY7clA+UG/r7uEswfqzfnxrhdsl3ttvESVUgdSfxPYfc2Gt7pLKx
	U/T17DxuPamqluKo/AbpxZHBiZxHzRoKbeAgVgOsi7HdzfHXyevyc6NcRlwqXciIOT2tXhvWNl6
	9+PMKt59hpCs7IZfbf3S9dsD6u5LLpSGGhc/ow0C5Ed+jFGjpjNHbEHFbWSYwQuBNrM1VbX15HA
	MjJ4QyTnOjuSlKCYD9+cSGBd6jJLr+M7YXU/HsnZbutw0EMVYurdXL1PCNd8T9kuS7/7M4KOSRI
	yBZSby9mZxr1M2WONydxnCdqBqq9OCBFCAw==
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr2255793c88.31.1796818610794;
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:50 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 3/7] accel/rocket: Stop the scheduler before releasing the IOMMU group
Date: Wed,  9 Dec 2026 21:16:18 +0900
Message-ID: <20261209121618.432800-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-3-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:14AM +0000, Arun Iyengar wrote:
> A job that times out in between runs
> rocket_reset(), which detaches a NULL group and drops a runtime PM
> reference of a disabled device.

Nit: iommu_detach_group() takes group->mutex, so this is a NULL pointer
dereference rather than a detach. The cover letter says so, the commit
message could too.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>

Thanks,
Sidong
