Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898688;
	b=iy7bw5VLU8nrfWYdgXUS8NkDiCfE8jtaVg78+OcVy1Q0FtGvI5dmkuGG9S1zqSdyOoD8
	 4yblHh0mbTKalOat42ervquq8t5S3MGPcQedcvo5dWE0Pm2dKOrPSc3J0qQyYfWu0U3uK
	 IeLDN52HXSjLeNMshlTNhCiq/f/0xghULzNQnvUwp+5prEtBYQ8kkR8y9JoYRJj3TOV5S
	 QT/MMxRH48CALQ4MqhwtINmJKkNjTwxVQCpYgqGZ5DCLtJIMoX7qZQd7gdvDESLyncgXX
	 KnYtKYKwW64DH6B4YIkgm1NifJq2BxLgFpgqmMRKZOl2aPlqxqIkSwxk5ZzYSyjum/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
	b=XEhEgoacDuryDohS4jDvqrENwnRh1FIamW5SPrG4zrWu2ZC77yIFUAY/UqPmrF1UFTkK
	 T/RGdPJlOPJiUIklbPfWpYwuMMfhf2i2/8yQlxdHRb5zmWbRv6P6NinYNX97z89o1g6vn
	 SMBA9wsz0gFfGVVd0y/bhF0EfKbySCwkMsvG6R5w+N50FF2tE9qcCwGzKM03qXHD29LhK
	 IOB7pH4nXOgbl0djxknGRvyh0XoyibEoCMORyAkTtXQ9z/5twrjlQ91M5SXnq7YJh7YX/
	 FEFIHP5D0+OIEi7OD5MM8am4a7fDcOtNaUMH2qzAEGiPmj+nxPMCkEfX16OseIhhPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlsQ5g1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C830E606A329
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C830E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlsQ5g1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1308967f8f.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898686; x=1797503486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
        b=rIlsQ5g1t9b6szXYF3Be4FdJWl58gXj3WNI2SDXAEkZWOBP1X/2gtC7MGK6M8HoW2G
         sF6i5yjifGGVUfZu7KHT/GuCHcjnQrYvIyWc2NT24ve0wqJth9CHcCxuFFaiPAOWzgl/
         QDCsD1XWCRjWq2GInwS6HIcD40fOSBCP/tEUpdMptJ+ZRCnN0XaeDT6mvT8Vzv3OmNbq
         HAqN59ot1zn+YWWEDLDzr1a5NKusc5SOz1bAjHdxGb9vi3N/hoUa5KJ76mQc5HIEMRLq
         8kQm5HXzI3xW7b2I3Cgul9ypJEdkZCDovGDQE2xXo9BQNcslRY95W5CHYSlkhNFZtRKu
         QeyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898686; x=1797503486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
        b=hnumQ/w6N2tiKiKQJ9zna7iX8hbZBJMmJ5Jc7nMttgmmPddOcEZ1a25qjJw3zoSNvN
         B5joHq6tAtxooZMX8GYW4T8kqYnMMO3fHLsOVmhyTSHBs+phyUEDsad1W5igwGYW9ZK/
         Q7W7SBzftPhpUiBUcQCKalA1Dyebv9+0JA5xruVzrD41e/TUhinwQrDth+vVuBbYY+E8
         H6mLeq2vL5WZ2bOGhADkWHr3FhRJfOnFLqtc11yel0iPA1E5O3Cp/Q0Jaz74jwZ5bP1P
         8V/2QrWaoRIHWROGDUEuntzK/DcABUQxh6gqvbKx773CaFuzUNna9Euq/sucwrpOpslX
         IJjQ==
X-Gm-Message-State: AB4q+uEr5UfSGfdVFHVIweZRPp8UXtJKD3G4dyydwyWAAIDZkPvU65Og
	i2xUZ53JmU1lyOkqnHH3P8M+40Zf0Sm8P+QcPxJSoWyDmsyB70Iew5k3Vlinlera
X-Gm-Gg: AZFdTZdL68AXIJY8WeMKBEAQWqGkiFjmRxxbDPXEAn9ATaEaNsNVE7wtOJowuqpvBFz
	6aAQRg++p7wyMsHeptP2pqH+36MJALLRdadn5cBDrvx6WdHG+Hf80iXoBj+yiH5luC6JexZiLRt
	eEPXLi9U8JVb7WfcZt41Dr1psZej7raNV9Y7Hlr863HAv6rmseEeT6lg+JdNlXyAjYx/5bTxdGC
	U4kiu+L7ufOv33gnQ2chICSNGBPUMepjCn1WyMyMm8bFQ3flc31ZZqE1ojIZ8rZDXdU++4gs+IC
	FBhohC9kUbqKs/fDT4avW7HnJreDdvbJu6Udj3B/uXnszRsw2hwgLqfjOdYf8m0br3AsZjnLsCz
	lbTstZz7yXze+v4NIk5Tp6HqfBaCfn9e53hW+e5q/LtAqGB6zglVW2B1uBmBRXAuJ03Soc7wEzn
	AynmOjp4HroV/ZH0g1DpNlpSsx3nNtgxC3tCN2nKE7MD3O4JBk8RiB2bP0P7tLcqaE3tN1y611N
	itXUZFwDQGNE85/SWHw2aUnGYFNhmsmhRUD/NWqGq92NgN/0Tk0j6M9IBq5VQ/GwAgd16Qmrjzf
	S9Z8SKakzdwgBNlGLmN7VVUAFOodLprSwuyHMgJSag0wPOeClrXpUS7AQwsxUMrUusqkKicdzY6
	YAtksiHzQacluYRLhwyvAZP9WtUDjb5x8uR46gJlWluCQjRVWclL3ubWyHF+1JcKvSkX7PHvVu4
	M6h1uXNBhZX2kXcSHRyY9yP2H9wFERG/h24HBiPg==
X-Received: by 2002:a05:6000:460b:b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4e04b4a36a7mr9124210f8f.16.1796898685867;
        Thu, 10 Dec 2026 02:31:25 -0800 (PST)
Received: from Ziliani-arch.liftingitalia.local (mail.liftingitalia.com. [151.10.27.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028a4800csm13392401f8f.31.2026.12.10.02.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:25 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] media: i2c: ov5693: Write format and crop changes to a powered sensor
Date: Thu, 10 Dec 2026 11:31:24 +0100
Message-ID: <20261210103124.807450-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <add89721-bbbb-4967-9bf9-4e8e999bfaeb@oss.qualcomm.com>
References: <add89721-bbbb-4967-9bf9-4e8e999bfaeb@oss.qualcomm.com>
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

Hi Hans,

On Mon, 7 Dec 2026 at 20:47, Hans de Goede wrote:
> Instead IMHO the following should be done to make this driver
> match what other drivers do:
>
> 1. Remove ov5693_sensor_init() from ov5693_sensor_resume()
>
> 2. Instead copy the contents of ov5693_sensor_init()
>    into ov5693_s_stream() into the if (enable) {} branch
>    inside the mutex_lock(&ov5693->lock); block
>    (above the __v4l2_ctrl_handler_setup() call).
[...]
> 3. ov5693_sensor_init() can now be fully dropped

Agreed, that is simpler and leaves no window where the registers can go
stale. I'll do it that way in v4: ov5693_sensor_resume() only powers the
sensor up, and s_stream(1) does the software reset and writes the global
registers and the mode under the lock, before __v4l2_ctrl_handler_setup().
ov5693_sensor_init() and the extra ov5693_enable_streaming(false) go
away, and so do the streaming flag and the -EBUSY checks of this version.

The s_ctrl path already skips the register writes unless the sensor is
in use, and the control handler setup at stream start writes all the
controls again after the reset, so nothing set while the sensor is
powered but idle is lost.

Regards,
Marco
