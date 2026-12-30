Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650654;
	b=ryCa6O/M/pJg/T7T4iAuRa4+WjPLJG2CfnBNtsMutitxG9G284vKK7TP/jqBPPE1LhTI
	 EtzGz7mOwLMtZ/K2zoig2iebcAPWuEIFqQ+eYoalWv1+ncIGYc7t2jr25hnoi4nrnFGzg
	 5f/ln3GMeLxe5J7Qf+eEbBGnlUx9nrzcnC8jkxyFmwhXVcwyvzfDPc6oNm7fwyq3me8jb
	 TPRRi2jI7H55uOhJ0MXoCC/+vfMdRt5pHD0ryRS5Ww/crDisJsKmK9IIF9UiJ3Zp6Cq/O
	 fnuRlJJHTFdmvGT75k4vdMYsBhQojGZ1mlT8hink0Qmw3WBHIFibWgsEHxChjAXOuYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
	b=qSjcnVQKCy4yA2h991KjAa4F2mBmxnViOfEu6GPQyiMttb/84vAsVofYXr4I7F3z9fKd
	 jFajYKpiELzYvGPg2jpYiiw1e8sMuym/agRZjw0SpRRyr5bR/H69nJ6kLnlxI5/LrCsAs
	 +y60nlRdbhgg2hNCbn1n8kJ0JdcQfE2R0USsytku2v2ki/Hl2YgsBGQByhEWLKLcbO4Ge
	 4Lpj1gyj/pGVkhQ9FLh5takLZl3N7FFGtZSSZ6EhFoeJt/ogpCqO7VFvVdS5h1Z7NZBW0
	 6b65G5j/FoH9O27/YwbPRucUhr/A8YhMGbMNdzzHvlHlf1Q4s1/SrBOZIfdhMh6aXzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkHKnxfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BCE606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkHKnxfV
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4371344a12.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 09:10:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650653; cv=none;
        d=google.com; s=arc-20260327;
        b=hAOg5waX3goPB2Ag3YY9g3dWVtVefmb59jDb2ZA9bD5Mm6xPMQFrah+U/v79p1bJZL
         yawfthbmr66NZGFCjPKorWKmJ14/AuE+YUnF39YsZazIxvM1XYI6hQ1mx7fehX6OmrD3
         EBBYrGwlRfeynirQBX29N38ctpCVZBKqJr4EC3JUDRVx8codjXKju0u2JZdhuPwpYkJK
         q3PsHqXYeVmbFviBKPOzAjbVXpAkiQsJu23NhTl32MUdlKDY5685FjsLc92sCsFDZh58
         ledoh5Jp4COUqgB10biWcfFMPS4uldxHCEohB69+Eibm5YXzSjjNZ1ZgfCQPUM1abogg
         IpRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        fh=eRDBQ4y7ciH1lAeUFhaLWYils1wNOTLNqzi7fl5zpbI=;
        b=Acie+UfQTz6S59bNiJVXvzjIHWGFfDP7FDNnd+9XzBWk3VQSOfXoB/ABYyRKMGG4MP
         r2CdAYOmOEVzsoqUA/+w6GcYM0XUckNtdmk5BB3rC/cJSb0CQOZa4pM/8W0AYqEjAtYC
         5bsTqhWcQI3Z+/P+osOWcgMRwcdrOU3VeG1Hnn1LISriQrEDHFKhFPvZJX5H3xTuL82/
         VlAhTM7aXsJFZ02Yo26CaiSQReQ/OIcMc3J/0zPgNxB3NIdI03vOJJS4RG6GI40lT2he
         4gYXwBJpD1P1ZwitM3uwmYN4KZDddTnE+Biep1Rj9xmaILBUl3BDS5BBsHRY6ilseRf2
         8JwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650653; x=1799255453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        b=UkHKnxfV3L//w/wYTABGhkA9m+XHRAXU6u3mlzwMftrr7LTeae132sFR+y9LLC8AC/
         /u5h+H5QOmb81N5H933DmBPSgkkllpQrqEllPAj2aadNlVUHWMPMFbcghMjO3FQxxWMk
         6nn5GkdyWpJ4WREjQf0L0BddVJzzz7Y/dDPuWvQv00Teft5W7jwezcHXoPr1BbASpSnc
         2RZivPRYLmN+NKRqgD5c54P1y01h3wdTd2ZuJw0V4bviEgr9NQIojEg3awYfc4AGgtPW
         MDkz1aPj8FtomUQJTd7AzKNjlCoQ5RSkHbZk5DyKT2SBpHtJuqa0hpl+eqE+2umAnkra
         DU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650653; x=1799255453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edEh7QHZYL8dtsXLYtKU1ZzkG9Ui6qpy9uugdMomBGY=;
        b=xTSX8CRiqILtvkFRymEDJ9tI3XtJfJX5ff5xlTKl0Gx6WS6y58fCVu+omf8Rs7OTs5
         5ue113UxE99/47a1Jj53sv3djWirp0AVDyVdDhaL9Usf9LcfnaUMBTskGRmk6CafVTO3
         mdHeEij2+Vp/qlK6TkzKY4MAlD+oga0rvO7EXLxAH0+eBTU3UE0k/Crnn2HD4wTPuGsP
         hsd7WeIoYoM8KiDG2dOv8iJjIyXs4eAPrdxW79J887QHywt2fF2iZwSf2Qb6rgc9Xh/O
         yoqm8uCe1ZATu7+go8gDwVYMC7cYpFvPEXfrdkOIzYn4kuzyWPkjKQxtzDY609dHDB6x
         at9A==
X-Gm-Message-State: AB4q+uFimNapkAt7o+kKTTV0GcrhC4DGibr1NwFM/NjKbZOq4J5B0hBL
	RAVs/3EXPXdIkHFsrOiWEoxApGh13ovfvJ6E6K8xi4czNGK026bq8FoeAjGOMc+WHB1Z4Y01UIw
	N9n6WgoXCklvKG5gshpaxBBQIevtYpwUqdKzXm4Q=
X-Gm-Gg: AZFdTZeN0bkrySeZmZeoQsGB9oLmbm/FNItGBarbjY54YRAYiOEhczKqlJmdGMR5CfU
	JbzTRm3gvpiQcHGAYPQVL/Uh9YkaPU8MMJNfudeBuL/5bG76Zp63FiMCDdHf7hWDmvCi1fcLufF
	VuUbYwJshfCFRU3jq5sQYK4agIutfxLuacm6Bthpcl6vU/9Fra98AmoDuaCOyYzllmXm/lLyIBN
	aKqZ202a22nODULco343/cUmqjrnjToxPVMXYW+l+GPEDE6Y1Nlztz6nKnylLm/gBSeJm5mAvXI
	BL/ndRM2OpqEt2X1eMaE4jkt5ngtOe6mnb/cMYfertRNyZEp113sF71LSVGCqVJ8w5VJxjM2CNC
	KsdVdM4gu+sNvRzP8+8ZKklJZDfCNAjAm1W31LU2dDwCcrgKqWW5wB2LSoOHyGNfSjq4+7mWenP
	hsEEHGvErtjg5X1yfZYzTCsgfTTkf7bORcoJ7aoaninopMJ9dsc+ttXtBRMgI5Kjac2gRvy5MPy
	u9Z6v00jA+vH2DuTGfgC5hktwKOPumpyTQr
X-Received: by 2002:a05:6300:210b:b0:423:16f:7548 with SMTP id
 adf61e73a8af0-430dd51dcbfmr24092070637.53.1798650653120; Wed, 30 Dec 2026
 09:10:53 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-4-surajsonawane0215@gmail.com> <20261230-delightful-roadrunner-from-valhalla-a03ba4@quoll>
In-Reply-To: <20261230-delightful-roadrunner-from-valhalla-a03ba4@quoll>
From: Suraj Sonawane <surajsonawane0215@gmail.com>
Date: Wed, 30 Dec 2026 22:40:15 +0530
X-Gm-Features: Aa3M54r_gxUzGNwhO4fDAujvoxQjxkqKcM2V1zx6T1voaevDUKm8OrWcSmqoubA
Message-ID: <CAHiZj8gvaEOH0a0Yid7uagp6R_a3Ff-zp_SmyRxfKrWeFL3j1w@mail.gmail.com>
Subject: Re: [PATCH 3/3] media: i2c: Add SmartSens SC2336 image sensor driver
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 4:05=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Tue, Dec 29, 2026 at 12:40:01AM +0530, Suraj Sonawane wrote:
> > Add a V4L2 subdevice driver for the SmartSens SC2336, a 2 megapixel
> > CMOS image sensor with a 2-lane MIPI CSI-2 interface.
> >
> > The driver supports:
> >  - 1920x1080 at 30 fps, 10-bit RAW Bayer (SBGGR10)
> >  - 2 data lanes at 405 Mbps per lane, from a 24 MHz input clock
> >  - exposure, analogue gain, digital gain and vertical blanking controls
> >  - horizontal and vertical flip
> >  - test pattern
> >  - runtime PM with optional reset and powerdown GPIOs
> >
> > The driver is based on the Rockchip BSP sc2336 driver. Starting from a
> > version of that driver ported to and tested on an i.MX8MM board, rework
> > it for current mainline APIs, using the CCI register helpers, the subde=
v
> > active state and the enable_streams and disable_streams operations. The
> > register settings are unchanged from the Rockchip driver.
> >
>
> Feedback from Sashiko looks reasonable, please address it.
>
> Best regards,
> Krzysztof
>
Hi Krzysztof,

Thank you both for the reviews. I will fix all the issues,
test the changes and send a v2.

Best regards,
Suraj Sonawane
