Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001062;
	b=i96r7ZC0NOnpJFPLaNwmLLSYcnx8HUEEhDStgtHCZHCqICJ3DVGDednS9o3+8z57cc/Y
	 F/lKO71XqUgH7nWvYms5Dq2Fm7E7viPoje+J8DvV86UwlWp6VYp+mKcJtsLF2n1rusljn
	 GE/wqNKq8K1cHltzx2F/0iMsn0estKsKsEhscCpxJNWr1pCG8e3arN5REvOTMkfiM13oz
	 kUdIvOSXc+jZIGwPUihRn+6yNTkgWahACslPiSZ0WdnlAoIHIOf5YUh7XSe5a93hIn/1n
	 Upc/Aa7JSxEaN5Dhs/5poCws9VR0OjaktzbAUCNGwKeppYUDzbc0k//Zt+VMyiQp1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001062;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZEZuee6/AK/2boW9g/SEJ/OKbYPz4AYzCSZjSQ0i9s4=;
	b=bo36af5dGIP6XXZRfYkxJgHqv4NlC4AARKOCLhUN/vGFj9fZIiZD+fhJ1qCtlTIrUHjV
	 1Gka6BpJKIDMZOvyMID7QTB7NkbbaOY/MK7mVQNgvvMLWIZnYsp4NVr056EgCA1N2QEGi
	 Vua7B3xw2WecfjkOYPXupa9B5Y3y0Bg6Ym1h7Z3lG3iZVlJK8PykaF9QJxnHsZymZjA75
	 tJs3/SOivjRw8kDfzDg3o2E7l6+e6zrGPCIW6WMDNJ3T9RFnk4oLU2EDnfgoemJ5t+b0j
	 wsqjP5qDS76AVjxEHa8m3lW+LQjW4mWapZiCk/EtZxGIJDoyDy5C0p+wgum1IyMWeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3ZFdNy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853DA606A31C;
	Mon, 30 Nov 2026 01:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3ZFdNy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838791F000C1;
	Mon, 30 Nov 2026 01:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796001062;
	bh=ZEZuee6/AK/2boW9g/SEJ/OKbYPz4AYzCSZjSQ0i9s4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OK3ZFdNypq7Mbfyphz3n+1WoBNlDwNhdgH98UabqvGLzKBHPsKEb4ilW+eND8qHkI
	 y623Th+19909CZEalYq0jiz9NSwpdWcvC2OIjlAHb8M/e7rAxnkDHXlZVgTRrdl+UF
	 MRRlc9Y81T4kBAGD2izMP8JmJ7XiystpsUnNLBVEupi6RM8za88NFRbZvog9d3PdyN
	 nyrURh6g3iIeUlfVg0BE+gw13s48IOBzgawmchGOLlnEinvk7oIA+ipAXfW2U97kRX
	 tLKc7Ba8+HJDjH0ipo8vah0050O02xT2S1M3eiN6dJ/WUlEp1TdcfHEN5mlr40Dhgz
	 1SuEa4YpO4Fgg==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] media: iris: Retain firmware confirmed video_format
 across GOP restarts
From: bod@kernel.org
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260905-read_video_format_from_firmware-v2-1-21a606cdd288@oss.qualcomm.com>
References: <20260905-read_video_format_from_firmware-v2-1-21a606cdd288@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 01:10:53 +0000
Message-Id: <179600105373.1329975.14673638231861129526.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1558; i=bod@kernel.org;
 h=from:subject:message-id; bh=RNpUNNmjvRlLClKCalRyAPvadbjuYnpuVs6PA4sI5jg=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDM0d/YRXvdOarspLGPIxQbNKAD2xX6vZ59o1l
 rifnlaO6rGJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCawzNHQAKCRAicTuzoY3I
 OtLtD/491msH4ScvBLik2L/HR6BjQzbHwjpaE97o/rUxh4+iTZJv67xqwUETF0w6RKHohYBcP2Q
 rXl5ocoYuSjLhdytIlswymRqCb2+F27iRB6jFFXmAI4PNFCkD8xeViVzwauu8QwtblXSXonwkQo
 3ru3xACsKXmsRunfIBtz3L/EXb4Ng+5EFyC6kJD0xZUwosQER/IEBLyEkx3oKoEyjORQN3EJ0Rz
 I5q2FsX2D+YoTSsoVdXvjIbusTSPJSX3vJ/PRu9uFC0yYCrGCVvl3eXaxEVdhXC0ZWX5TSExP5t
 A224as23Ho3NSnNoJ2bvu96fBpqWMm7T/0Iewrd4xwTJKWUd3xWV/gLN4XbAzvBEvbErigdw4KT
 jDgy9hFJj5SV79blFOxZX+L1y5i1FfL0XciNnsR1exJd5hC9Tg+oDGqAdx1Vh9R7mrwRLxOdoXs
 2gXuGZzx7gas7Fd2gp/JbG3v+v8GSA1ZBU6GVKnVTe+CYG0Xsfw5em/i56ok2Xw/4DULVq3a0y6
 64SAmIdFAspnsJPrLQa4WJtq9gEE7VGnI/LCfT4e6m59dgPtcWwf5mzF7BAh5u63tpjVfj9yBXh
 37huMk1dPbUkgx4VQpNNk6DkS2FawJD4dcySe2qbTkn3MnPws4hzP4lezOnaeduZMB6cGlVGbEG
 AJPUxWMgTwCXRdA==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-09-05 19:27 +0530, Vishnu Reddy wrote:
> During speed-based rewind, the client restarts the decoder queues once per
> group of pictures (GOP). This is because playing a GOP-based stream in
> reverse requires decoding each group forward first and then showing its
> frames in reverse order. Each restart makes the driver resend the colour
> info property on the bitstream port, which firmware always treats as a
> sign that the stream's properties may have changed. The driver never
> stored the video_format value that firmware had last confirmed, so it
> resent colour info with a fixed unspecified value instead of the real one,
> and the value firmware received kept differing from what it already had.
> 
> On every restart during rewind, this looked to firmware like a real change
> on the bitstream port, so firmware sent a settings-change notification,
> and the driver treated it as a dynamic resolution change and paused the
> port. The client then removed its buffers and built new ones for a
> resolution that had not actually changed, stalling playback once per GOP.
> 
> Store and send back the same video_format value firmware already confirmed
> so both sides stay in agreement across every restart, avoiding the false
> settings-change notification.
> 
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

This patch wasn't assinged to me automagically in patchwork so I missed it
in the last kernel cycle, fixed now.

That said; this feels like a Fixes: to me. Please add.

---
bod
---
bod

