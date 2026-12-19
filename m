Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.157.154.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644179;
	b=b5gv8ZS8mte92qJ3PvATPP61E7lOcSOSu8c6Cyz9BzvFNBEpzBPDUeL1/K73ibCgP2L6
	 PVF2XDPSfHkmcPEUQwpTwQC+0TsiBbbsOs9uEvtD09vEOWT9q3Gw2TlBU3tD2V2Xk2R5X
	 bkZ6q1dYxWd5Sqxlx6eqih//lzZcFaEkUmeAbl9ltc7ucJpDcsHHXDaYIRKH5M5/q1PBj
	 ItFoPa+M0kLcpQnx1q2gauvybM8OAqcp28Ux0bMX7/7MYgiXbDBQAz2nQpICt9Cyc5/ZH
	 fI7/lmbeZAeVvplTnXInyB2goOu6IA4QR11XvYokksNssab/dHH5lEi4xIo619Ku5Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644179;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=I2I/IGX+XYZVq1nSPQjagmX+sEJlCQ0J8muGFeYj/gA=;
	b=EYmXDOUGObNB+IV9UMQ/o8v5IO9G8WoP59/l7pcySjfHNU07gE95gX8L5NkLlNmEWEPz
	 0MQFV06k1hVCZBY6AvkSI1KV5q6FrH6J4TWw1rQUrErPO05ZAGsVI0yjUn0sz6dkxcKRm
	 8X30SfMqP+MaTi24Fnj9Sp4UyRvvvYSVEt4spMxi8lGbNuPQfMq369jMGPAWsM1iD4/oa
	 qdRCSo7HEPZR91gnHGsRez2Cyz9KvE5sP0zzCA7UC8VFsUlMWTXONkykPXlK2sQisbrws
	 mfLEEbmO2L4YE6VBML+tVXqy6TrYHMNVInVRX2Ejc3AayjPOZkG1oAnJwW70NsGcCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdrolet.dev;
	spf=pass smtp.mailfrom=cdrolet.dev;
	dkim=pass header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=tjDbnOzh;
	arc=none smtp.remote-ip=216.157.154.161
Received: from opentek01.opentek.ca (opentek01.opentek.ca [216.157.154.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3C7606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 01:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=tjDbnOzh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cdrolet.dev;
	s=default; t=1797644177;
	bh=I2I/IGX+XYZVq1nSPQjagmX+sEJlCQ0J8muGFeYj/gA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tjDbnOzhCpPE0vhI4JW+n61DfwdXU/yDS6CtYv1L8Rgy3mkql6pkncWb0SH7mzcSo
	 qFcxi9LwYRYRS5D7FJ/D2BuF1T6Pdb9EKQV4CDPHLO2BOnnfZ2TaRASYxdu0jGbNEP
	 J+H2izMWurQTrurss2mzQcwBB02QqFIO25mLFP2gxvJwtYPoyfHxM806U4VwfQUzOY
	 KxgjTCJY6AloF8SxQwOkz4OhoDlhXlDJBggZKw9vV0GPsugr7GpmXCQpfF+m0WL/dT
	 Ho9+4JUgrEzz11HPVYvwmb9ft/8SnXV/xdovFGBuA6E/lKrFORrmfsFeLnj7adgQtg
	 eouomLYQdrm6g==
Received: from localhost (unknown [142.170.219.32])
	by opentek01.opentek.ca (Typewire) with ESMTPSA id 0BEB216A1167;
	Sat, 19 Dec 2026 01:36:16 +0000 (UTC)
From: Charles Drolet <linux@cdrolet.dev>
To: johannes.goede@oss.qualcomm.com
Cc: linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	Charles Drolet <linux@cdrolet.dev>
Subject: Re: [PATCH 5/5] media: dw9714: Define prepare pm-op
Date: Fri, 18 Dec 2026 20:36:09 -0500
Message-ID: <20261219013609.10051-1-linux@cdrolet.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213611.417299-6-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-6-johannes.goede@oss.qualcomm.com>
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
X-Scanned-By: Typewire on 127.0.1.1

Hi,

Confirmed; the sensor does not power-cycle.

Thanks a lot, Hans!

Tested-by: Charles Drolet <linux@cdrolet.dev>
