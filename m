Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747442;
	b=Mc5MwE2JuZUPApLYOZhzxLGwFTN7UqzbPpNbV1M8cfYNmmdpRfACxQc34i9MIwvxg2Ha
	 lhsLo17TAzeU+ivLP1W/YeP0f+noJjinjiXPbNGDYVtXJP6rdApCBnyJ/U+jYTvGinZ2e
	 6473UG3OC6d6VosoYjRyxmpRMZsjGJeeMSjEzURj6UaxPW7YnI66f7lOzdWhiA4siqucR
	 ZTMZ7jDfh+lrXW6E7m9l3lAiJR4x91HonrqYGxA7guCu4zVLWF74GNV9gITdK96mrmvgl
	 ImuPq7mnKa+6nVegscDcmyxIYbYxFTdmFKDQ1j248ScERx2b6OMZhXr1YYWuMs6PPFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747442;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport:
	 Content-Transfer-Encoding;
	bh=Iwujnk+lI8/A1FgnJiHhE6VFVVXgagVP5BkDpu1cbB8=;
	b=QDdMRbyjEglwQ243PkoB4GZciZEm3Vpo9YgKelAWd85YUeKiHnOv1fg20pfKsZxN6cRz
	 f7Q0mMWp0GJUu+8PdcC66EaPCFKijCqtCwXzrOsxGMJRjdyg/yxgxDpeoX76/HvPJn3/6
	 moogFTvQ71EyGtWw/5YpWVH8goxM3pDj0w9zWhXNkheeW6S7CnmxBC2glefINiN7/ZyMe
	 wndaqtTacVlMTpcmE1VU7JX1vK7bcojQBWV6WZGTIcokq+Tn4VnStkUaTkokvQromw6sL
	 +nGUgaUjmAIWfwczwd6hSVAKHh/Hkqd+1qwrNqjwF8a/9lp70eKiVLQJ1oHov8zX+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realh.co.uk;
	spf=pass smtp.mailfrom=realh.co.uk;
	dkim=pass header.d=realh.co.uk header.i=h@realh.co.uk header.a=rsa-sha256 header.s=s1-ionos header.b=dxqskE22;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AF4606A334
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realh.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realh.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realh.co.uk header.i=h@realh.co.uk header.a=rsa-sha256 header.s=s1-ionos header.b=dxqskE22
DKIM2-Signature:  i=1; m=1; t=1796747432;
 mf=PGhAcmVhbGguY28udWs+;
 rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
 d=realh.co.uk;
 s=s1-ionos:rsa-sha256:UQON360GiyoXmRuPRDjF5IOs4kmG
   E4wrtBzv3mhZV2VI98DwPlMHHKwzgXc/4gNDA6Q1lx1sS+fDSkQ4NnpZb2r1Jj9sCAYy3QAIOl0
   xo77w1iSRJANVZ4ZabMC2tfSU5fwPTmP4lTWd3amjooZpq8Ds3oqqW2ZoRTnOQzAerHPVFHLGkw
   FL0zmf2mRypyMz0b4UjT/hnI6AVVYjozXUxKbmiLUHp7d6gOfGeNynBd6/yFtH96I3KMugWUpU4
   9NwfAHCbCoeWt/BHe4F0MCar6PfLejiCTCs2NYP1riP4omQxQ6f7BxrWyuGA78JAVdbDLFMQdIe
   IDJcYEgyfZsNxQ==;
Message-Instance:  m=1;
 h=sha256:
   W9m67ee+sjDOTElcexCuJgrig19hSnaUe/IKYZa1TQs=:
   0YSBxJcpvstSewXRPhY41xFmJF327Tugg3oQTa1jSHk=,
  sha512:
   8+6/B4lK2MCKAqu6q33UIAxu2aCCKV6YkbhlpLiz3G56lGWR2jlpB6SeTMJ2tqPeqgHmnaVja3IiLCFOBHfwWw==:
   uq4MnuGubD+2msV04J3vP3ld9Dl0ujmwMaVXDzst1GQJUU07JmvRaKBmQFa2At5qvk637Lqpcl52oGIGz5naGw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realh.co.uk;
	s=s1-ionos; t=1796747432; x=1797352232; i=h@realh.co.uk;
	bh=Iwujnk+lI8/A1FgnJiHhE6VFVVXgagVP5BkDpu1cbB8=;
	h=X-UI-Sender-Class:MIME-Version:References:In-Reply-To:From:Date:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=dxqskE22G8ZHPAcjLPT7o+z8Jp8wHmbKtCtX6Xy+gwk4cZIjPWsIi4wbky0YXKf3
	 xQBRp7wgYxvIxatRuLyamUZo6c5f/6I3gOHM5ciKRyruPxkjNT3pEMGm6ZullIWNq
	 dJgd4sZu/nJ9y13O7E70P5C9gQpHYMirkAycLs7Oo1vjy7BnZVcSq52q6U5NS22TH
	 vWyMRrpbVdWUD2Ndfk7srMK/RQEQqJFvFcBj58SClDLrc+itiztas/heZNwPXjdaO
	 rha4pVIpVH6yTpO4PWlq67FdYNKTd2d5jS6aVX5j9zNoLL58pICDnKcRr/UngJTWg
	 P/qRLGr5qlE9HQfuIA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.103]) with ESMTPSA (Nemesis) id 1MD5fd-1xk0cr2ywr-002N03 for
 <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:30:32 +0100
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so6087856a12.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 08:30:32 -0800 (PST)
X-Gm-Message-State: AB4q+uGiyTpoZwhzKu81k1CKNAU7V03B950ti77Xn0beE9pvtQhA0w++
	1yWmrI2NDYgfmgyDjpfm87CKl00cRrZRBeBriqx8j5jvAwSkfHsM5L+DixiMtwiVK2M7blQINuQ
	BsTbZjrlbA7FMSfashIicIqvF44ODlvg=
X-Received: by 2002:a05:6402:e8d:b0:6ba:92c3:ff04 with SMTP id
 4fb4d7f45d1cf-6bcc192d7a9mr7829352a12.26.1796747432370; Tue, 08 Dec 2026
 08:30:32 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108233526.4351-1-h@realh.co.uk>
In-Reply-To: <20261108233526.4351-1-h@realh.co.uk>
From: Tony Houghton <h@realh.co.uk>
Date: Tue, 8 Dec 2026 16:30:13 +0000
X-Gmail-Original-Message-ID: <CA+GXpVVTUa=36xrnT6C+FpOPpVqXq7duU+YPqckV=nXH=Z48Ag@mail.gmail.com>
X-Gm-Features: Aa3M54ojh8faWLFBTfO4da_A40Mjmba3ZmH3qoduCHP8QBqn4pAzC8gJra7P744
Message-ID: <CA+GXpVVTUa=36xrnT6C+FpOPpVqXq7duU+YPqckV=nXH=Z48Ag@mail.gmail.com>
Subject: Re: [PATCH v2] media: dvb-usb-v2: bound the streaming wait in fe_sleep
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dmantipov@yandex.ru
Content-Type: text/plain; charset="UTF-8"
X-Provags-ID: V03:K1:/mOdT6+18JrpI222/OPNKIkv80fnfZrDtvH5EeMYPKOavg9I+LF
 XQ/ToQnP7b4IhstnuC8FCw+b5d0R76LEAt9B16K2too8ilwiYVRNYwucfFaUo9GBigHZAUS
 ZAo9l6AMyY7iJvGpXPcK3zWmSxBswuzJOwTrEBQ/p0Yk8/NREc8JQDLhCwodY1OvGYo4N6p
 tidogiJ6c7l5GCd6uLXGQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0lS3iVu2VYg=;ApUJSGPdnbAB01ZpV/9x8uhlABX
 K44QU5rtqdgZJ9/yGK64kUyyljp4I/s3ScKCPKFp4/5z5tfNwVrKr3aj6vk/TcEoYvshuARVi
 ZxtHqva2C36rFG7zT1gB4Lhr4Z/1FjvqHkX8jWi1E1B8J9fr3sfX/9OMjUx+SlltRw/cfYIvw
 GLtOE6lEqXtN6/BtpCPs4/4o+2iMnov2MrUtopazs7uKg6rQgX07Cdu+GSQNyTFroyyBZzaCm
 Tr/JGNaNykz6qjhB1uYxXBDN8pexeFt9w4DkzvjLlbJlcgVzDcq4R6nEeZizztHYTgjoH3tOG
 Ia/m8L/kwwwPWrF9dWOyKZHPNifZUMjYhlIZhFOb/MD8NirqVjRfcP/PEU2VKvRFy6JB4TeQX
 thQAw4AHbaysQ0Ed7zHqmK8xp+cjV9QKr06PY2H0khhM/k0zuMsyjNViAECo/IwKMVywrXQVr
 gyQ/UZTEe/UsqMa+l2cXz5X71bp9oHxFzVdaGpdAL0wPOsiKagXEVakI7s2cCSygQb3LO52i7
 LSkckxF15EMjDk03Dr9BYPAsZ/eUwLSmL428Oc9jfNORqYwL+kQDu30L9g/VAsr4zwJLKCjzb
 UP+a+aIV5aV/BuK5KWeL3HBDEwfDlDyJg7WzpcnuxPad3p3CizGTaJ54TJ+UdnWM/68AabN24
 AwlzZm9jjNlyjfeDC+PX3aVby+Tioy3E+8frlZlzXJtQZbGjinOpx3xRPE4wrDyDvlJ5FnbfM
 iczQfRRg7gtQJhjqHUaB6Myu2zZKwhoAq2CIAb1V9QBUHLn6vpbGZAEgfxFaaLcrSWH6QVJCW
 gCHOjdorOGUpIod7mcsvJ573xCLBdvCrDzjgZW1GG3w3VexBMVzsbe/iaZmi3916vr+1ATZ8G
 josr+o+nTlmVVSVQyDOkkWVKrOS2VMPM8D5Rhw9ZkDNV1XIKZT17c1qFNPT98B5AWOf/5H50G
 Vg33dr0HZN8v5UNYOOthRwK+z9NZD82rFtGotSVYaqL0DBAHd/6r2Zk/6Is/moAHe0gfnWJlp
 OQD4dg/Nga8i3KWV7gzXew4fv7Vkv8fp5gmFlVPotTP/AJjACdLQ9ImXRgvqVBfgZzhN/pvtU
 nS4ambF/h3/6NByVVZCYWAa/dfIoGtVsYZf54Ly4vA+rI/KGqOw7BHOyJ6pnJHRYVr52jGvGi
 cv4IoEEL46jMWfN66RkRSbQ5pJl2PvX9RAfmInH/EgLtqHiwQKFrucDH+oNWjQ4VHSu+SnVSo
 LoIz5u5251He6hG4VJcbPL6yihSsJOWmXeLyqs5heba2xJHNaTvqPpGOJE8vvZw8oihJihwPS
 48XPAKaKgAc+2oDarWlgPlSARuSk9j7+xKF6PpOaDxftiCJeWNYBy2dGWSwBHi4PHuBlgv1Wb
 QCLY8QNZbCUhhlF2OirZ9z60oMTE29uD6UWxw+zzWxCTmQPC/S+Afy8+8hcInaA/VWRVNspOx
 GEzb4D/IboQsVxqD3iIp1IxMW4mRH98WabNK6RHZVcBQkkr7pLByGvZj+Qa3ayRXFHe1+vuqS
 ByFi04TF5QIPlKVJJc+K1UVQgOfaQhkhN10Kft3v2G5aFatn6EtujtInVuAxYNpyplSAKpvMI
 wpssFSNKMV8fszbl4d7tharF1SRNMJ6MjYLrpcVByZiXuPBpFwEft3VN3j2BkjNIO9JfCflRU
 WxfLnUSCaZh6pf237ybTAgZt/JsT+Zc+grbhDfOvpg+AnSTE+UgjHE81mRnY/Mn0KgcXW58bX
 U/SoPkLktHrppZ7FOlMGmd8SZ2A4Kx4Wb5l4D1PFz93JdRoolZFtEApqOXYpD4DqWkjaF6Udc
 l0SZDERtKHvmJKxPRk6daLtqQuKOXJrkbHI5mqtYYf8MsBBilaJUGxDosZ0S3X0R2mdnbG2Vw
 sXyIK8/MvXGkTNz/VjE600ILKcB4uzCC+Wi/Ky8430+ELK+ZjykdanH2VKCM3O8IGQjWusEdT
 ILsJR6gXcsOsdEyyswC8W8N4JFl6cmghhrOuikT4XRnBST8HvlAJQkdRq8mAudFzkcbl8y2WE
 SwzcVxGdsY0+j97RSSgRh3tFVY+4ps5BDS4JyryFZDzKBEOw9QnX1I8yAc3U588+TnKaoEArX
 MmzFvA957HFYi+7nnMkGeMgv6ITAschZOaGud0gCkuyYmcPsBJ7XxJQauSUnZifGfm1jmCoX1
 wNDkSq5PndQkCzfqM+Cbeeo+Lu3TTPruwe+aYSFfb7Qpb1zKGYtTVcdaNcf+AarlW6JwFf931
 xSAnvWsFJtAtO0wSIwvT/hpSlmeCnahLi0Ng7xa7GFZ+Tc0H9vLPWAgz0qISm7k5NMJMzwjfl
 EWcYPa5DrTc5daRgPAur1Soy2SGfbNXUCdsnmGTVdW+l6cb6Zu0fyoUBMpiqycAj0+I2GsKxt
 4TE2M+9/kHgc3C2sel6MxFz2ebWfiSMV47spxMCTGSy+uLyqCzppjume/4AnOskgQh5jUfh52
 KVnSwlhahJzgrDDKg9NxM+20SULKMOVYoPl2okeIUwBSXoDiVXeOmVVqcHpO6rI5GRbwRr5VS
 Zs1TMdEQ/RbR+F5dMKQxG+u0qOJ5PhkMMLQ3FSBQZw8pUeqdO66l9bEff9Sb1kIhz2vaMc78B
 GqkhpnvwFChsND4V99R3zhg+3sDgZDZodt3tWmzTLyDuv0tf56sm2M+KiEGiw48El2/Mw4g7l
 2qi4CUZ81p7IuJ2LydKDaKJZqghMcXe7iyJCc/aZy0ivuztFUHaFow+3wogwX6pude/GGXvGN
 WeJ1hJRrH++moG3HDM7gmXKuN6ChD2reXF2Obewf7TQUsGZQDF3yQzAsdH3peLaE+sO0DVjbU
 cGN1Fbr6h2Su1W2wQ3ZPEIz42kaaYugGpfrnz/wgrqPpZMyQY=
Content-Transfer-Encoding: quoted-printable

Hi,

I'm just pinging this. I appreciate the queue is long, and there's no
rush on my account.

Re-verified since v2: rebuilt the module against 7.3.7 and re-ran
the synthetic reproducer from the patch message.  Same result as
before:- stock driver locks up, patched version recovers at +10s.

The patch still applies cleanly to torvalds master (that file is
identical to 7.3.7) and to the media tree (a one-line offset from
unrelated churn, no conflict).  The bitops cleanup it was written to
coexist with doesn't seem to have landed in either yet.

One thing I'd like to flag for prioritisation: the failure mode is
disproportionate to the trigger. A single sick USB stick - the
sort of thing a replug would normally fix - can currently wedge a
kthread in D state, after which kill -9, driver unbind, USB
re-enumeration and machine shutdown all stop working until the power
is pulled. Notably, even a fresh open() wedges: it must
kthread_stop() the stuck thread, an uninterruptible wait, so the
opener lands in D state too (as the incident log shows).  Since
open(2) has no timeout facility, the best userspace can do is run
the open() in a helper thread - which can never be reaped if it freezes,
as join blocks and cancellation pends forever on a D-state sleep -
and abandon the adapter. Only the driver can resolve the deadlock.

Happy to rebase, retest, adjust the timeout, or split anything up
if that helps.

=2D-=20
Regards

Tony Houghton
