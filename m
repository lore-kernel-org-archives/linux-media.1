Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470103;
	b=IBUGsVrhHX1JLIvhXYd9NvGJT4EIQpz0KDjLJqtVZE+b7QbGrGtvHXLppvZQm3gfT+YN
	 WKSJ49Y/JfS4XvlE4+6VbqERVLkEOW42Rjd9iOrJFi9r/3kXgONHqjJN966aCpxmkSEMA
	 Rx5uft20Hv8zmntkMyfxeGjAXe2MxQVBEoCVMV7iV5vlqfK/wiNdOIzFPLQR3DARaRo8R
	 fLObA2BwM7WxF2UjFBm290A1M2Cz+lNalUcKB6XAlyCM1oRgZJHYtBZe44ODj9ae1L2Uv
	 pJC6XbfuBDjzoI91//iX9mBHEnMRtJOyws9KMwxnoV4YfCpcXSPadkxrw4ZVR2zBcvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470103;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NJeqToMmw9q8q4Jrhy1jlajN1j9lcoDc3r/OM+F6L6M=;
	b=W8gONIC4ZklEzfmePQ9HqbM8LRCcSz2K9eBmUfq/6JrzLGTUvtQrRsBuxOdl/JVvl2XL
	 F+lej42Agcz2ghzDPNSCtNwUzk1jH/ORleEP2IGNHSpLmpjJeGa91/IBSF5E66H7GLfrI
	 zDs1gzjcMHo3pBgXKtOdJHJkPTSlsMwKCVFUcRJN6yU1oUOWzSLJ6oHaD/FMQ8Pa6zKv4
	 ZWvL/2q8HTxRi5HnVb69TRy4xHz/jwrRagpDe2xTdB166CVKL3nuwiTi05Leg0W94huYp
	 6yUQBKe+BmZ0iZe1BTOrRs/Ei0PswYhSSkCJUb1b3W9c51XaARZPu7Os6lPUYo6mV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=f8rxY9Xs;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47117606A31F;
	Mon, 28 Dec 2026 15:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47117606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=f8rxY9Xs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798470091; bh=NJeqToMmw9q8q4Jrhy1jlajN1j9lcoDc3r/OM+F6L6M=;
	h=From:To:Cc:Subject:Date;
	b=f8rxY9XsWoxhatcOsdI2epNoWdmdx6mLhn488Od9mnmpVKmM6arTmsjj/CGhPQkoQ
	 WZ62SucTSHmSlHlHl3BO8Ei1SnbMjnl8ddwq6993Sx9h+2vvPSQqvcNG68HMr0+eFl
	 whBtKzNYNOgtJ45qg8gEIQS0Dro3PDaPhKS6Cvbc=
Received: from ubuntu-embedded ([223.160.129.165])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 488E095; Mon, 28 Dec 2026 23:01:08 +0800
X-QQ-mid: xmsmtpt1798470068tl08zdrvq
Message-ID: <tencent_AF3837DA06F677BD13437A5DAA55792C1A05@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0CR73dzLsDtBXDr1AmwZMvPFqPyrewDzWdC7tHa17NvwSOf6YM2w
	 LcFdbwsF6+B0iWDhwzARYUZ3KPDpOX+vwZf0908S5FUvqk035zxI5OlBriUZQ/xf9Nn0FfIGXhNY
	 IUg5pbBJs0QAp+zMynJPbElygu47mXTlB826HuTqLj/H3y/S6fD2D4lA3Cb0dERQd1SRvZubnGgi
	 UqxrtE4UXXPGUojYqX50s32ZxQhcU5YQmktkTVgmItDDhpwLlTej1FMFsmNTH8j/vrW2yjErlWoO
	 0f/5xuh/ym6094Su6YTNSbK4PbiUNsuKI5f2wi60YvIsLsEVaNrYM+r+M169sJBEGEk/YCNZhvYf
	 6Biu7ECoMrl8mMAJkidB13vef+/FA9qdXUFAKMSxcJeOPhUBsTKx4H3XGwoKIG2dBXUwegka2SD9
	 l3v+dcwIixStj9MQQsLzBbuWV0Cw+l2qdCm6GFN1iYiecZFdzR/U6DCUkpwzwG2UDgWiwqWrFQZB
	 Z80xGa+Wi4hYx168txrgD+Afz8GpKk2I1zgaHRT59PtSnHZnlTUgQ6f4c9Hq2XR1rWepp+HtNYge
	 BvxMwZKHIUckNCy6CwundlUuptyLmcclwNqBkSZ2D4rPYqWsfIs6hLvZ4py/cQfSUxS0pcM8HbED
	 jGWAfIDaRTzMa5St6mFrwVaZxCxXN8nmTTyy7e4ugYhGmEN5H+CN+h0vRg9zzjPVYbwv9SrJMq0N
	 YXIDo86J93aXRiPCHESz76L0JyA/oB5ELi7ZMNMkUXvncmJqqhi5SMqjwl+K1WOKhz+aLRMPmXhN
	 E3Oa+YWMGM5Hn+4Kb6+sHMn8N6q6kFc7SydpBPwCJXAXCJM/Q9I4c4IjaVpVIkcm/KTM6Q8Qijpb
	 zgNsWcRUq/Mboli/xvrSZl9WsQyWI32Z31cdSbWUDAmIVdDeCa71tC6GAxpd5kFw5ny4T/TmqNYH
	 tNwFIaSn/sNBVHl7dh0MX2SPnue7TwKAez1VelGP2xLXftMQzNArNQ4ZSZHAfdfQv6Kf2Y1U9KBk
	 6cGM7LeAU3lCa9MvrAr9fnPQvQGf0zKcKrYY1BWw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: huangnv <2453323231@qq.com>
To: linux-media@vger.kernel.org
Cc: hverkuil@kernel.org,
	mchehab@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: Documentation: vivid.rst: Correct metadata output requirements
Date: Mon, 28 Dec 2026 23:00:59 +0800
X-OQ-MSGID: <20261228150059.20463-1-2453323231@qq.com>
X-Mailer: git-send-email 2.53.0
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

The vivid documentation states that metadata output only works
with a webcam output. However, vivid only supports S-Video and
HDMI as video outputs. A webcam is a video input, not a video
output.

The original driver implementation required a webcam input for
metadata output, but the documentation incorrectly described
this requirement as a webcam output.

Commit 6eac7371089f ("media: vivid: always allow meta output
streaming") removed the webcam input requirement for metadata
output. This restriction now applies only to metadata capture.

Update the documentation to reflect the current driver behavior
and clarify when the metadata device applies these settings.

OpenAI Codex compared the guide with the driver, identified the
discrepancy, drafted the text and commit message, and checked the
rendered HTML after rebuilding the media guide.

Fixes: 6eac7371089f ("media: vivid: always allow meta output streaming")
Signed-off-by: huangnv <2453323231@qq.com>
---
 Documentation/admin-guide/media/vivid.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/media/vivid.rst b/Documentation/admin-guide/media/vivid.rst
index 6741f252..2726c4e0 100644
--- a/Documentation/admin-guide/media/vivid.rst
+++ b/Documentation/admin-guide/media/vivid.rst
@@ -600,8 +600,8 @@ Metadata Output
 
 The Metadata output can be used to set brightness, contrast, saturation and hue.
 
-The Metadata device will only work for the Webcam output, it will give
-back an error for all other outputs.
+The Metadata device will only apply these settings if the vivid instance
+has a video capture node.
 
 
 Touch Capture
-- 
2.53.0

