Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756841;
	b=XHMUrLl7m/ckMrsiFsEdWJOVPe+tS18TQY5Y75H7Q9dcZETrJ0fgau7Td1lGYvIUS1zY
	 azDyqu2Dkg3sDvM9h0oxukmwiDyHY8JM4r3KcdVF4OYgd+0uyHBZbFgZzRKw/xyrENVja
	 rimMTZQvC94r1B0sDem53WfBGMq77zAvC6bVCfbk9ja1+JZRoZ+kUWUaSn8qtxaKAZHGm
	 WByzlFWtHQ8v0DEU4yiLn2Ts/Hdgn0cp9VpkHlrgxhdqqlIsBEh5B/Xtc2Zvy4PWqbJr9
	 P4OTe/F7fsM8Jcm6k0UOM0qHrz5AlmOJqRNFVv4tH3XJY3ydBpKFVE1owpa1n8BfPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
	b=XoK0VJECAw5924qpJk1VamvGfTv+yJRb54X+OKj9cBa0qlFDADvDnconLPUm0ljYrPbV
	 f1NpOpB/oHMgEQ6Hp5r2Mzpky3bEA7dewAZdWL71Th/1CJJLRDX5VXB7g4hbfpwmy4Hg9
	 RWBSigrsNEzDNgAQjgc4JbhvU3sEQYdlae0GMW8Asil69wRj5xeTGnysYmpmIscple45A
	 76glgRnysCEBK03OA7vZmgQRdmTzAHEMauqKb86jUy8iJlmVa2lQl8euLz7QHWjM6qZqu
	 m3OuagyWSB4zAkDOHL4FcXRwqUGcpA5JOXt+ccnus5KY8xircWXq/cKLZJPd2b3L2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7FC60A2610
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7FC60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so7015566b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756840; x=1797361640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=w7cp6nIg3wi5GYu/kXww2AjM99c65a4Mhv9LDmZ5YnO+YFoexTCx28nAd9eSaujN3y
         h0jb4xuw+FgT9i7TeELpEp9cVqJH7z9U8esA+rmXmuMQbbuMVrKwnqkOj5Pfccv8FWMa
         pU0PfKtkfBW94P4x1Fxv4ocPS7u+zSOldE1NpT7/qgPMbQPczeiXvv8gJpja/BJ799cY
         zUFWR8K2vI3F4Kpey58cYB73SwlcmAnN+UfFHYL6VVcHtfJcbXYwXGp+8csQ9CYj+Pef
         5mBYfC5gMLSPq0952eng+jziOaLEI6CCCXJxUsJCAPlq3kXy8mc+zvx3TdnENBeR9/4K
         nKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756840; x=1797361640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=u57OCAek74OUvpIoM/zj4h19p9BYWX90iV+skz6eshJQBF6BEYkmpS5vg2mSekvSoc
         iq4kWnX4Nq9kkVcKVRu3BCNsbE9/awSoSryBVzDGgVZegyrMrWPAm6q2j1XSsIv3728Y
         x0GvE5hPjyDn6plGBlyzHdQR07W5+bDfW8lG1PCV565ZjFLzIveMQwU/QGltTamG3EVq
         QHdDMjrkHGpiv0e+YWRs2cDIQ6gKbHD7MhjXACRQfwyJMFppaTdIMDaKfBkxh5uUcgfr
         ke6nXyW5sAj7eClUN4PDtS6W5oveLhV8Mg6+KGVYgpAGclHHlEv6EDXVx7GtTTYuhlMI
         Upug==
X-Forwarded-Encrypted: i=1; AL+hErFXbVDo9qlsU+nN4l2P12GoUmpCtkycrJuuR6Rj4hbXAEnApGgzu8Rt0HmQ0p3QPM9t3dJP4aShP2DBog==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XeEsbgsBtZ62XAoet0WBC5wct3xDnqTqSBGNRIdc9mV79R6fM
	hBWs5S0dvbAJzZ1XaiVnj0+kFOCwyMDO2Er4OrK5ijFFLf5w1ZsHv6xn
X-Gm-Gg: AZFdTZd5f02RZLYf1007SYuJSV9l8IvZ1MMcBdkWUFHonsK6MMK9rLztrWZNxbbN7NE
	q4yMYi+92JxMM+ks8EFXdNtugFT1pAh4c/hVIq48qlU4VEa9QS2WuC5bVrQC7FIEH25/+MCFELe
	9xztUWXmiKJp2DkzKyXVC2hqje7aGmVmJlk/eCvw3KWV4kToigef32Whx2BBwZfSTSBZ7dM0NWO
	lH1QA59FWKNFfmL+0QCSZaaJya6z4aro02YGVcWRkfQ/MExEgpaSZx6vn24JrmDsdqm3Qodxmp4
	CjhjlTaO9GfPwlG5NxZC1ljUDjDn8cX3e7t2dlltkS9F5nKfQxpHNqovoN3Rr43Uu7XgHwe4fBF
	qknKiqCqzj0neEXDRqW475o1FrmLgL5fljnN/UuQI84h6ktxKjY+8ubU1yjPE3BJAgRp9EnD2ds
	DYigDBKXUoE41Pfe7yy+ySFX+izjJ3+OgC1DdhaKcfCizzkG6ejGTpn73dENLGQstp9IzUOW/gW
	D1fCqHq/lEeoUF7sSK/vHJiWtBXq4gLLlNLwN54wEE4isWAyflkAZnnsFNawghNJtheeUvSsXrf
	Sybwfz0PJzZ7pV2+Jr+9w+woTu8mxlBofEe0ghgAtCi8AUTQDjv8nnfa+fMpueOa1B0MHniqwMi
	W188g/2ZYhQ==
X-Received: by 2002:a17:906:d1c1:b0:c50:475d:980e with SMTP id a640c23a62f3a-c55965a3758mr25154766b.38.1796756839608;
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 08/16] media: tegra-video: vi: Fallback to first supported format in try_format
Date: Tue,  8 Dec 2026 21:06:37 +0200
Message-ID: <20261208190645.69219-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

When __tegra_channel_try_format() does not find a matching format for the
requested pixelformat, it falls back to chan->format.pixelformat. If that
channel format is also unsupported, fmtinfo remains NULL and later
dereferences in the function can fail.

Check whether chan->format.pixelformat resolves to a valid format first.
If it does, keep it and its colorspace; otherwise, pick the first set bit
from tpg_fmts_bitmap (or fmts_bitmap when CONFIG_VIDEO_TEGRA_TPG is
disabled), set V4L2_COLORSPACE_SRGB, and resolve fmtinfo from that format
index, returning -EINVAL if no supported format bit is set.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index ec4729ff3159a..b8fd5e3633c41 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -409,13 +409,28 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
-	 * supported, keep the current format.
+	 * supported, keep the current format. If current format is not
+	 * supported either, fallback to the first supported format.
 	 */
 	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, chan->format.pixelformat);
+		if (!fmtinfo) {
+			unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+			unsigned int index;
+
+			if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+				fmts_bitmap = chan->fmts_bitmap;
+
+			index = find_first_bit(fmts_bitmap, MAX_FORMAT_NUM);
+			if (index >= MAX_FORMAT_NUM)
+				return -EINVAL;
+
+			pix->pixelformat = tegra_get_format_fourcc_by_idx(chan->vi, index);
+			fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		}
 	}
 
 	pix->field = V4L2_FIELD_NONE;
-- 
2.53.0

