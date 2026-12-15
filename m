Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324826;
	b=KJYIwh95JC8MkEoZSnmeQuybQxl9t1JtFNl86WXPDHUNlVp8fgygtljHJoHWm3bQLFmz
	 xdgLgxJ8PobothiLUjMTdU2JRWX8WVBbl4u1CiYc5vrgb2WJBjcQ6RmtCnJHP/Aoywdh5
	 z6OC00m1QjcWupBYQwJZqWFNozHMUUgO5fDp/y+Z2nZXbb41FhjM/1sXn/9QGYN2tLewC
	 cqM2JQsEO8ZNUmgv6uYRK4QgQNRsERGi0tIK30TLn5UDSHxvNmtTiTh6VHFA94h6A28NP
	 0WgOjD3tOo+EkJCBmd9Isn4Unz0JOix5W474JbAbeEZUJFTK0RpRn377slKOZvxc7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s2kqwIzdzXwQQIit2ws5gycPDGMQG+5ihBAo+iRiays=;
	b=3fvMx8RZ3RY/g4ichs4879cuPcrYIAVMnrZuSoDQPsu3yR+uj4d7wUiw7EDQzKGz7lHa
	 F0x3nWJS3f7ruYH5q1Z+oubDFqkF3sKlE0twBP6TpyRP58+u9l1YlOn0mUIlo43KMnTft
	 5cOLdMjemZFEAuYPI4sYemFI9ioY/GSARMxTHf33aoxaALAg4HoGiaZy7umQRXz98y7yY
	 DrdX6IPeIogOBTjV/X/BtC96L/QR4HjvQvj8RcS7CplgcFewzlcdSG+8FWg2FrDa2A4oz
	 x7oXOlyN6HFR7vIvBE5wbekFRniOx1FE72eeZ5INCqx8RuJKFFeQCYxZ6G6o6soLCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mypmlPCn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52783606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 08:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52783606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mypmlPCn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49083b985d2so52521f8f.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 00:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324825; x=1797929625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s2kqwIzdzXwQQIit2ws5gycPDGMQG+5ihBAo+iRiays=;
        b=mypmlPCnmqONvbRtd2aAIQR6Uo41F5rL8sAV38yupW9tAhMqonTVbTHRgimL73aikU
         SvOIpWmmO0ntFJlWUcV9pZaGI5mxwL/iIZPyboBjHbEMfNK8k9ZyZbIqvtMEwXArJ2lY
         cHtzFkxK+C+j9+tAgwRjucQneMS6g3rzV1DN9qNnPUE7lZCM/2bPiZn5+YTN3xisRvtl
         6GxIpDVM8tyhlAURt4OWOzzs9Tn/lfLTXr7fhkQHt0DpXTVyu3SLo7dlEmCFZk19HOn8
         NfuuqmtVfgS3CT0USGbXwSADo3zHlKzK9CXUzwdwuer+h52CDmiEhWVP6ObE/q4q484g
         /Zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324825; x=1797929625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2kqwIzdzXwQQIit2ws5gycPDGMQG+5ihBAo+iRiays=;
        b=aHRtCgXg7IRyTcux/yj6a7GMCUMlFxu1dx5ijY+aNZz4zcec/s3o9VWLNgoUJ2ZUmr
         oe9eSIht4kRrYM75gRkVsSYyKcIPRqB3jshM9nUCFnCIbfcYhPDSPm+9jPOSRG4ZZaoN
         ZQiCYYKejKHKor27rkV4fbhaQqleziBLv6iyHDTBiHNgkJesM97JlBE+Lxh3j0iG4oOS
         wo61uDrq8Qi8YpwyK85X2XYeSOIOups3/CcCUO7J+Oq10lo9GwapBY2yF9IJGqNpnA1X
         j9tJpSbTn726Ej0IlL8xj5X0OsaNEg20Z3az5CewJdfZhkOM+8eF3SDmYblF9ut3KLTZ
         cH6Q==
X-Forwarded-Encrypted: i=1; AL+hErH81ZAz7g76w1so520wrCHuWuWPJNaEzOY4pqTa2jeh3jarlhLEOtiOK+OmeFAC8uD/NN44c5IbIjgZmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKEhCECZtLf/uAskOEchP0+/BfLByIDFgFMMztHzdtx7mNkVuz
	wJvi49w9s3WbfYhlgATVBEibCdNAq8OsXHgKbAYPdz9FtsiuA56ULmmh
X-Gm-Gg: AZFdTZcJyHjRxgByu5tvOvdLkt7oTscQOzWOMY0k/aPe7JD6mennsOQMpisue3lhYKr
	qFJpjSoBMfvvBFt9CJ4yC+bDXi+3usBKZnCxYDXgrXN/YkQeA8PbsUT1U+U+ODYuv3sCiXfWbrQ
	J8epVK/4bTN27T7erTk+l5P6KK3G/+2+YhZlsF3YQJjbVZS5dgEkNOd6yegAp9ntTAUGZ/IXbIe
	ubmQ0NUe3voUPi2jTinvvm72X2P+zFPtvf1SCZ9Q2J6FRAOz1pHbaZOn6fFSIGT0JQuRKIf9fDB
	eM5t0LgukoeZ2W1omE/WBb4jW35F4rN/OTpzTbMVEajF0nfHZjfgf5HRJzdr5J55WXE4jf2MDe8
	r3lhDt+RkpZQKKASaLwSTdcTBvyo0Oe6a2JtbNO8+fkNo/HnHBtQ5/s+vpaWkZQvQzpHESIYLrJ
	K81fKuWbgTyyZ5HPO9VOC5xpz6xT4JvyGD0f2I/KhagUBu5n0ylHvHmcnny6om2BbRuYlucRjrS
	v90fJ539ENdZ5q1LJAhpGrYh1xJj3j+UTRqhfjjysYllV97xH0tzJwxE1vzFs9v3dviLoppx7Pp
	d3I+U+vzKlKMecz07enrPjz2uumwGWYSWUbeHG5SwolJvEthwMCLyvwrSrpzMDU6H50sPWFOmbz
	EaHE=
X-Received: by 2002:a05:6000:2310:b0:4dc:87ee:3565 with SMTP id ffacd0b85a97d-4e925e9e8e0mr2271775f8f.6.1797324824604;
        Tue, 15 Dec 2026 00:53:44 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2050093f8f.24.2026.12.15.00.53.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 00:53:43 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Cc: Sergey Shtylyov <s.shtylyov@auroraos.dev>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: Re: [PATCH] media: rtl2832_sdr: check all register writes in rtl2832_sdr_set_adc()
Date: Tue, 15 Dec 2026 11:53:40 +0300
Message-ID: <20261215085340.39986-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260902193542.55451-1-s.shtylyov@auroraos.dev>
References: <20260902193542.55451-1-s.shtylyov@auroraos.dev>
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

On Wed, Sep 02, 2026 at 10:35:41PM +0300, Sergey Shtylyov wrote:
> In rtl2832_sdr_set_adc(), the register writes done inside the *switch*
> statement are not checked for errors, however the assignments to the ret
> variable are done anyway.

I tested this on an RTL2832U stick with an FC0013 tuner (0bda:2838),
which takes the RTL2832_SDR_TUNER_FC0013 branch, on 7.2.11 with
rtl2832_sdr built as an out-of-tree module. rtl2832_sdr.c in 7.2.11 is
the same as in media next, and the patch applies cleanly.

- Three rounds of start, 100 buffers, stop on /dev/swradio0 work.
- Streaming works with the ADC rate set to 1.024, 2.048, 2.56 and
  3.2 MHz.
- v4l2-compliance -s gives the same result as without the patch. The
  four CREATE_BUFS failures it reports are there without the patch too.
- No warnings in dmesg.

I did not exercise the new error path, since none of the register
writes failed.

Tested-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>

Thanks,
Bilal
