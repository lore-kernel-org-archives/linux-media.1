Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724008;
	b=LDZraWoW4t9HWghBl+C2vf287t3S0pc7Tceh4SdZRpaZQk4jZmusIppI9PsOu3/SMqeE
	 uYbPGYRXhhYMEfPEiquYTm1E5QpIuFYmEq/LjKGO2xg1884D+e4trLW2nU74MdZHyTb8u
	 iLd72IUeqNcuuM2TBW59DcSkDPthdSFep6uLggPG/K43bA/amppeTTa5JkVuh6rfk+L1F
	 B7L38E02oLiXyjvYvjwFKHwkRrWswkc4/1/J3nj3LIH5AvKmWYoXp+yQ7KbyrROyzOfnE
	 n3ePRBeHDxZ49NsmX1aFS+DlDkkoC9metGvzH54P68urcRjPjKyUvVdGQGhNRcTXsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
	b=YZbVAUtDXEWiiuzWMhiqyG2g9mRJOqSzegW2yB2eiGo28DcQzySMwYGLBUie1aq5vBca
	 f/Ld/sKMAnU75toAZ97jeCP+ezTQ20ZQXnfD1yRcvprKE8leTtrYI8i8qOqzsGgwqgHzo
	 YlMFzEiARaZzXJ0zCSQUGgcdTXkjZ59GL5HRe5EkI7d61+5VNk7meEmLHGaMoU3v4zx8z
	 s+VTJySCCaC/bk0Dh0Zr7/MF+jbaPYV41P9WcVcuTkGSB47xFrjtxWHnUGjO/WR1VWWfQ
	 vWGPrjEwEbGfFyN8uYa6t7FlUBmXdhAlOx8SfGHtzGHXpzw/LuMX9UCquwv3aHpnurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaDEntgN;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18531606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 13:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18531606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaDEntgN
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so58557145e9.2
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 05:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798724006; x=1799328806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
        b=XaDEntgN5/7hvpJo5TUHplSigZn6ESSrXk+FJBjaKdY1pp6FwBW/tju6H62A4uDNG/
         bbD+n2xxAOnxGI9wW6YIpYoBxX+VQK9UaYJWv7d4lMH4F6WLANF09MOgqF4PWIPwEpft
         oEAOpztnyroTiyVxS6weKE5ER9IBNVHgruRG1HjmG84VzxCWOmyBpstBV4a72Yok0wyd
         1VSEGv7VrtS3ADW3p4sosrysq2C/nMJNZEb8xZ+a812EqPAcKs+QMZQ8tp10J708SxMm
         gBW67oOZZ7orSPw1u3ouYA9vJ8hF9AYsX9vjeG0DE2lU/7vI5UQHqyt4FdKMzZvesjEa
         Q/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724006; x=1799328806;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
        b=TYrvIYp1+ZQrYtm0/G+cFg6uV9wwu+PTtzu9d3vINy8jzRYcnzDsvIig72bKjfAPR7
         1cGutmLAJE2c6hfhtk6UTTI+Iccqm0CF039zDMMeJu6JJ38Vpbvk+G69csXFRVhODNdy
         DKqh47Z6ScI6u8zJ2vPNDFsu+4qYR5bmWlv4b2O3DljbRHCXH5IzUU6oSXDYGUpgDFRG
         VLqhMiKPSJGdXvW6m+1De1v3sN1o0Qbl4hyGJB0h4h4VDjLxyHQ/tZZ0SY21rCKkeqjW
         7zxkkWbr4FyQ8oXA6Q3Ps35R5Bk3xIzKxxiQXD4rp2re7EDROgl+CmBhzNTQm3eNw7wD
         U/jw==
X-Forwarded-Encrypted: i=1; AL+hErHi8mIk87yjk5gvzakJ+/sr4FqXWkj+Z9qEr++6+Bov9/KPeybbHNWNVDIKp+bhGjYxSzpKI703POO1Ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8h08JG3Ah/WEto8PQJKODwDfnUiK4DZCicxRTqPoPwl1aTG9G
	/T0nQ1YNHGlxM+raSco6gDzYrIdfyO+ucc/HEYdfG8cQ2yI28fYPeOWD
X-Gm-Gg: AZFdTZd8QHyjo1TvpmDsaT4/Bn4r/sCm5qSKyZLtvd58qBGaYpvcHYyuxJgO1koekm7
	kf69wegVjtoiU4dAp1jjLcWk1ibDXa/UJar3cqn1TPA5pOfeJmlerp/B53azcR9u+UtHLVwFfZY
	WwYMzf1pgA6sZpoajQlnMURr9LcVu4tVNFbQkAG2HuWhUzRyl3gnVXh+R/9mA7gi9f721iPvLNG
	QF7lUFlnL846Bz2t7V4hS+NPXbNCu+wwq4Sh3/9ghH+IsEB+kWjrEkgzjAKbueb6E1Kfoobu0wD
	vIkBtf7fFVwmpSqGGCL0g4ly27i1N+N3C2IWkXPtkIm6iYZDI9E6DjTaPpRGT/V+R3AIe4aJfaI
	MjWd6Iw6rF0sA084lOarmm3C8fO+Vofk1YdRgu0ntgkgU5fshKJy84YBagt6bWUfIOTnQF+F3sl
	LSc1aHeiJ5zrIsb9yW/qAxxInjKYXbdcEYe1umrXyulcbtpE9NKS6RdWsX1czlSE8OxppwOkU+z
	JQfkaTgvm1XeELMiZZRGcpBTFQUY0npeXMwO7QRO82KvXyF1jIjF4DxVrwi16WyvJRaEcFcv+vf
	33a3NBd0/7Is0A54BJoTcEcu5vktGMDzokTQ+X9sXQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr413909625e9.3.1798724006406;
        Thu, 31 Dec 2026 05:33:26 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm649843325e9.4.2026.12.31.05.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:33:26 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Illia Novikov <illania22@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Thu, 31 Dec 2026 13:32:48 +0000
Message-ID: <20261231133250.58345-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-masked-jaybird-of-renovation-edaeec@quoll>
References: <20261230140407.72041-2-illania22@gmail.com> <20261231-masked-jaybird-of-renovation-edaeec@quoll>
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

Hi Krzysztof,

Thanks for the link. I missed Antoine's earlier OV13B10 series.

That series looks stalled for over 9 months already. I only see the v2
binding patch, with no complete resend after your review. Should I wait
for Antoine to finish it, or should I drop my separate ovti,ov13b10.yaml,
add ovti,ov13b10 to the existing ovti,ov08x40.yaml as discussed in that
thread, and resend my full series?

I'll wait for your answer before posting v2.

Thanks,
Illia
