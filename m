Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184906;
	b=H6Vd68VZ0BuNXs9SejqQ0R1ThWrzw/UuskSCdCV8uzwsEUJF4UobJkKiCzR9Ym+CNeNr
	 Xiiw+mE6MC8rF813KkdPqnqH3X0qDL4GwAFT+/lDfk0EBYp6WoAtilC155ZxRqf8ve2Dr
	 xaFW8UpGg174V3rJgnNHQef6y72rb8dauNE+HM7HNJp+UerNBUQXcgAQUPoMbhKqq0JRe
	 FDvyYvqqQ8jm9n+jTsLCU+w8iRXkgy0g7+Yo3UiX2SajaoDiBliOCQAXctkEzK3TAc9Rc
	 cWgfJT42iVywiHY/WJn82n12XNCZDkYoh2nBKjb/MEtDli16CeebzpE5Uc3CV3uCphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
	b=ZTNBlJn6iRIr2ey+7IxvscSjS+978qUjCs2uaFpRpP3/BuwuMwZQuikI81NT1OXlUdzq
	 xYqNRi3VJOk6C8X1whnWh3V1T1LnlHJas8wSrhE13hz4x0Zsgsx7ooV5WUMs3DkyYs+Wg
	 g+XgHzIfLwYmlNGymTvcHoxEDYUgR7Rzer6pJw7+f7hG/tPX7BqroaKBAA4K0MZD9CD3K
	 2M7YrXfJMgsSD/PSwrAzbkqdUg0VoTk3gPmZ0Y4ZV6Y/eFBE2WV6b2ZBRhprYhtsvKA2r
	 DLYv+eT5TfaY1aKvluZaQTNGsB+P5gvxRkKqsXeuGqjg8eZXv+bWEyzbj3BKeGbUFtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfu1siSD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F27606A32A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F27606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfu1siSD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so4067597eec.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184904; x=1798789704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=hfu1siSDSz5oNyAVU6v41Ynp6sx0dkRH0plBKZwGgI6e67ShWpaK7Os/pcYEDKs5NM
         590EOv7gzyR50iQsKYQd1tdt/slbkRbIGfFd0YA6onkr9Ch9DGUM9DkaTTwr+HzylKGr
         FCmimvnded7YbwmPQV2FM89b++CAvkWZVFl2n3TeQWcS1iVf1ieMcGuWGvYYK9WTHOXk
         Hejff/Ce5WNibcMTWGNC0/+3BzxIrsrCoiVIPztgANW7mYesyJfh7mkZLNAO5Zs4QXuj
         MImN9gJ/vSwrwgyKSIza0VzyU2zC8havrJV5d3mV9NnpQCe6F8rBRD6X8xAyixg9beb0
         aaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184904; x=1798789704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=LICTd7DmYizQpevmEUh5bl9aPM8YENprtORKwRAIhiWbN1R5dvesH8aMtA+muIq1sn
         M1xM6awg92FLrqArz5TlUVX3M0ZOkbujvkBoGCHadoq/rUbosbq93Bn4IUzBkIQ5+0yX
         1UkRfgi06GLq434dhmWNM96Q8VhWqCNK+u/jfWa1xz3Z2b4wORrpi0HUv7v/Wp/uI0dE
         XNOJaAOd7m5WAjIyamKRZ/VPnWPvHeUA57dljtxNNbVSJ2nOtC4gGXmmnpSoSl4g8gJa
         7aqc/0Ignbu3pJxYgDx5ZkVIn6iTj4rQh+Syzevn+I3kIlyG3S8orsmS+tXHghAllRB8
         UH9w==
X-Forwarded-Encrypted: i=1; AL+hErFNtHQv2aSUPzde7nSAaX0JOneBNfnM4os1+UBccYKhEnF7m6FRJr0dmoJ0Igiqz5BpdDWGffavYLcOVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9yGs2Up2DJVDkGWOm8Qtx1DFMKkZnrkCgf/V3P5ab/KpbS46E
	Mju92K/4BGShFQ/K+D3OETRMCORc5Xx5MAqwKaiGD54p0D50qVVVRMAy
X-Gm-Gg: AZFdTZf+EYrc9flxZMwK1d91AYzyVvqw1WC49yN+63AHR1o2BI+mT5LSqGX9H4s/ffo
	d6LeypJl9ZsjuPKAcn1px4ttes03Ejw9HM56WfEtS3QOvPEZWbu29UQYw9cV8NCw+C9l8iJ3XvV
	YtJXd0UKn06N6oRE5MgSiyqYvVhrX+ywHJRhBL1Qv5ylrs/toNsfHiKnpd0eTbIXL8F1ALYNYNE
	YnsFGgALp+0Raj6fPICr2a4qxeB99YmBqFPJkZH0SPNhgzWTVIwOnB8aGzk5alesax1eQO2OBTv
	CoignD/tZbBk+kWdsFCNoNpobuwq8g5eGjLYF/SzmwQarMq99Rwk1dVA+taazsP7gXEJ/TTmPpS
	CCuHj5G2W500UZUc9OzQzW9I5hIQ4MukyptRMq9rfOIFHuXmi+Sd51mveEpaoql6iHwt8vXlbgz
	h+7TU5hAGIXiLU0GSLTcTFLvQ/YFOGgUB2kM/FMpGQbe3jeGVOv9BzfvArOprinQRqUK5PkYTLn
	35Ua9rVl2IEi/hNdO6iXl0O4Xk4xhJjkMDuxGOBYogX9b0at0Ntm4m1paBK0cKvFRd0N4yexZzy
	sL0f7QYWe10mkQBhkUxOh2anMX8F/G7rxPLwmxwPJi04bg==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15435016eec.29.1798184903846;
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] media: cadence: csi2rx: power off on remove
Date: Fri, 25 Dec 2026 14:47:49 +0700
Message-Id: <20261225074749.299670-8-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

csi2rx_remove() disables runtime PM without powering the receiver off
if it is still runtime active. pm_runtime_disable() does not invoke the
runtime suspend callback, so the clocks enabled and the resets
deasserted in csi2rx_runtime_resume() can stay that way after the driver
is removed.

If the device is not already runtime suspended, call
csi2rx_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: c85d3d5362a8 ("media: cadence: csi2rx: Support runtime PM")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index 733ee3da8333..e575ecd4bf8f 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1092,6 +1092,12 @@ static void csi2rx_remove(struct platform_device *pdev)
 	v4l2_subdev_cleanup(&csi2rx->subdev);
 	media_entity_cleanup(&csi2rx->subdev.entity);
 	pm_runtime_disable(csi2rx->dev);
+
+	if (!pm_runtime_status_suspended(csi2rx->dev)) {
+		csi2rx_runtime_suspend(csi2rx->dev);
+		pm_runtime_set_suspended(csi2rx->dev);
+	}
+
 	kfree(csi2rx);
 }
 
-- 
2.25.1

