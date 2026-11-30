Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063462;
	b=ssayTnwbjSALVq1VyIqVNpQipMf9dz3EzkfaErn2KxqmEQ4K2sbMDsEAJHpjJ5aBE61L
	 r5ndQBLaq+CK9/o83MuG/yovXPqEVbAkUH/IAUdrxmzZ8tN0GjsqgOOCpA18A4wvZ5EjM
	 kxKMrleB2FWPwQT31YMcHyv9kF/baGJ107IeJGb6pCo2ps2ThzLC4Sq1W5VRVfpQCr5Q9
	 tUFUsEzWUhq5Xw448VQ1WaaQhLJ6+NLqhqc1/2nENV3yQQrRoCVKPGcj/loF1gIDjclrV
	 77v346IiYGSlwXMuCY4WyrCgt62d/GcRi2d0hhlNxGosmvmKSc4AB4OAW7Ecjh+UsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063462;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YxxF7/jxCQerhrpOuOxmNT9Y7HflEyVGELKOPSQbVOw=;
	b=AmL7PCVKyhCJwS29us6RZK4VyaoiZVuH6HThqcIyg0O1fwtaY4j1t5vIt3+UkUEWGPij
	 IAHu1Fy5/iHvG5cDxxSTVAOdt6ETCAwsCM9esNRP77hYlIW1AmG/TBRDVcShswbS88j8C
	 GWJftcPZjvXIW0s/KcPvSGYifGAUqF+LCkrRJJlB7cMll+4XnBzX26ERriDOCbHs+sgS9
	 XqDmVTbNwX+++amIPkAnpFq8bFo+fWunSIbGrxxyjkNbllONEKivNtAahVSHEaQdiLlxA
	 DvR6ZaiydtvWGPy7DgvP3q5i9v6N3UrG4mnNPHzd4MAp6r54Q3fgYX0ehv6RSmvVYGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iAhfh+K3;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0FE60A3824;
	Mon, 30 Nov 2026 18:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0FE60A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iAhfh+K3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063460;
	bh=RNqv/fwWpsRuv3KfMx9uQIvb2WFaD0v8iw1LWd+DjjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iAhfh+K3XyQ0jtQkhW+lOt5mIe7A4lWZZ3MCkMuqkZfdhue6di1uR+5WjAiRjwllm
	 ylKddOwIcUqUzdOowJDQGB+QBiTcj5Xnw111qjxTu1sQ1NKqTve6peOxtlmq9A6Ina
	 uCttA36D+VGUDiJyNJ5Q1cKSV6I/f48y5UM6KAAxicBHV69+zPfpLvWMQ+v+jUuJXu
	 CGOY3NNa99vFLJGEnqgyA/zNTzGoQCl4PsZOgRyrrmw+AYuUD+6QGtcigYYp/6mh0E
	 6xy273pfDJxf3V8nM/Xlq38Nppllh6x+Cura5kn54rEkAFtwE+PKJYdGNkyDwFkd/B
	 NUe/gsgmev9tQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6086817E14F9;
	Mon, 30 Nov 2026 19:30:58 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ming Qian <ming.qian@nxp.com>,
	Ming Qian <ming.qian@oss.nxp.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Zhou Peng <eagle.zhou@nxp.com>,
	Elliot Chen <elliot.chen@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-imx@nxp.com,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: amphion: Add V4L2_FMT_FLAG_DYN_RESOLUTION for VC1L
Date: Mon, 30 Nov 2026 13:29:43 -0500
Message-ID: <179606297694.348956.4242851463557172195.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260929-flag-dyn-resolution-v2-1-ef29487f7215@oss.nxp.com>
References: <20260929-flag-dyn-resolution-v2-1-ef29487f7215@oss.nxp.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Tue, 29 Sep 2026 16:30:28 +0900, Ming Qian wrote:
> The amphion VPU decoder always emits an initial V4L2_EVENT_SOURCE_CHANGE
> event after parsing the resolution from the stream header for VC1 Annex
> L format. Without V4L2_FMT_FLAG_DYN_RESOLUTION, userspace (e.g.
> GStreamer) cannot determine that the driver will signal the initial
> resolution, causing it to skip waiting for the event and fail to set up
> the CAPTURE queue properly.
> 
> [...]

Applied, thanks!

[1/1] media: amphion: Add V4L2_FMT_FLAG_DYN_RESOLUTION for VC1L
      commit: 04f3c54d440663c08e8159850492d563dd7ad708

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
