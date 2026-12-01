Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126857;
	b=HwrTu8aKLifiArcBXgk/47QyqeGf1cQ5woNmdcNJcpQncQ+KYakdLUfHnSlH3z9v+o7x
	 cbrP7w5mcwmaIfXGiII/aIc0vJlIFask2ft/dfdYhtZJCS/JfqPqalW7pTHLxtQxEKh3N
	 wg5u8mhe4QRAYEI4vXZTFoaxfhhgd+/W6l6lGDUDmO8t8H5a/02LVUCmZHWPIPLkH/SwW
	 hf33dnFEwANt6TG5vqlF+O1rDpv+ONYSJUSfOkUbwQGY56jnm8uy5NqxuaOsYzEv7OOqN
	 PZacoIqZchOjUmLmSNFxqb82jidsU/pqEzJwcsuBa1sLwaHIV/TVa9xTW40cdSE75ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126857;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YxL26t4UHIFT8m2MMgYV9s5seA3RwKBWSwH3s8Rv7QI=;
	b=4DD7YLoXviJFjJ2X1fkiNzZkfL5enBPQMf9M5q9aOhVxpKFrvtbc5zFEbvifM2YWYZq+
	 sHORKvhv2bheXz4ouyKjs1wG3NefzfQYjDS15ftIXrmfJecb8kypuoybG4Ir1Uy0W6QbR
	 COL6x8snWo3HJwD/4dCeBtSmF6U5mgMbQfpT3QQr57Q12w2IAh8Rcs1P0BHw7VaFz/tuv
	 QdyP5f4Qo+CCLZYsHUM8P9Laaud5v2VFzdvxkCojpRIF/pBJGPkVmpgzBa1cLSH9dM2H2
	 1eaUyioXwPcs3/mcouKtOU4U5hfEi4WTvIaJ97JbHfrE2NRo0cOj20VZ1sjcSlWl1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BNZ6/XBV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F27606A31A;
	Tue,  1 Dec 2026 12:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNZ6/XBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB47B1F00893;
	Tue,  1 Dec 2026 12:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126856;
	bh=YxL26t4UHIFT8m2MMgYV9s5seA3RwKBWSwH3s8Rv7QI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BNZ6/XBVXWNY7L+AoNVB5BS96H45M0uPPiGPuZ+wpN44tQn/HcUKwTBuuhxM1zkdS
	 ZgWpdox3AQEEZ3EmBQLdWuFwue2PO1e/mjGoW/VIOI9Vaz+gwMJ/2vMtq/MG9ddzJE
	 jgpWlnUZvutSo/ybiHeR4ylzm74jxx6OeO4AwCf9B1NV/0McMvT1pHkTVw8F4gdMBP
	 PdUH8FtEiQStQW2q+sXagTN1lJP05qbJYaB3FW6BBeu61P9nQW5g9V9JiQZ69QQkCb
	 ri51m8CQmQBXT4xIMSWaqAWjDN8WeqiqxECJE/k0qUoNt5+Te/TBTo3zV7g7YBzXG8
	 rBPK0ABQwCgnA==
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
Subject: Re: [PATCH v2 2/3] media: iris: check the packet size after
 reading from shared memory
From: bod@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com, 
 abhinav.kumar@linux.dev, bod@kernel.org, konrad.dybcio@oss.qualcomm.com, 
 mchehab@kernel.org, hverkuil@kernel.org, stefan.schmidt@linaro.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126212904.27207-3-dennylin0707@gmail.com>
References: <20261126212904.27207-1-dennylin0707@gmail.com>
 <20261126212904.27207-3-dennylin0707@gmail.com>
Date: Tue, 01 Dec 2026 12:07:28 +0000
Message-Id: <179612684878.1465785.10723484205957573851.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1026; i=bod@kernel.org;
 h=from:subject:message-id; bh=txBBKWbwCALgJ1B7LX9wjG8bKszje3g8tdIljIV6ktU=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDriAiKCrJCnh/5H11/GFLQkuBJDB+D2CGOp39
 icQSeB9UcqJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw64gAAKCRAicTuzoY3I
 OsFaEACpiTSp9viGgYz13GRMHzbRcAG8eS3W1Ri6UV57IqB7dpnojp2N9w23X6uvid1RdjkUQFb
 3/iumQsmXStgm/hshLFDCNi5PDAYqliIymcrKTMrLlPRTqpenzYhPxgjrf62ZlM7mTknLSZq1Q8
 hi89cYJJ8vBfqk+QAE2yewhUL89k78SOtL0jXODnkEhe0jTkSNfi90xu/z2XFep8t0KR6cwXOaO
 TRm7s5+dl+LxXagrItKD2aDW93qIzmqnhrcxYObYxUXcDvVT0e7GC9eG32cGHzR7q/C4eaukkbA
 WzlmNuUwXqPPP7POhZfIEwXI0p1YXMvACqCG+TRGzElX9swqEuQHn6JxMvy8y4xfu0AjC26jqp7
 2BO2QfY6HcTYxEgPSUa4nDudrh6L1amDu3rPzqpyGt026ESFLeJ2H9IKV36k4ejBeHX+0RLwES2
 P78tsdnoM4cTdNk7U8qfQsLtDfuuc8SthPnoi54ga9zMPCN67/eTNqmy/k7CjV68lgFgILebV5F
 7p4w4IfhvaWCOW7M4x42YnXvA/yym+8Bw2bmo8TgD++6ibmynni5/uvIEzJMCxPnKZxIkhXvFmJ
 6G+6xRFJmAybhxKpHAKg3kFpd5ubsH+G3WurupzOLP23pDC1oErcirWXJE/kjSi2t4rhDbHIP2P
 DVnSgxeLy92v3Dg==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-26 21:29 +0000, Hungyu Lin wrote:
> iris_hfi_queue_read() takes the size of a packet from the first word of
> the packet in the shared queue and then copies that many bytes, including
> that word, out of the queue. The firmware can change the word in between,
> so the size field of the copy can be larger than what was copied. The
> gen1 response handlers use that field as the length of the packet, for
> example to walk the buffer requirements in
> iris_hfi_gen1_session_property_info().
> 
> venus got the same check in commit 49befc830daa ("media: venus: Add a
> check for packet size after reading from shared memory"). Compare the
> size field of the copy with the size that was used for the copy and fail
> the read if they differ.
> 
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

