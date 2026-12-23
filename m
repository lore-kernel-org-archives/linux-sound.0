Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019022;
	b=PaohfE5vpsP02bYDNXiGbIXs7OO1IlnWMB/7tv1tJ49jOAfOZJ1W60ajTGp8XBXPLzIx
	 zA99eyHLQiSQzLlcC2+8p528xiUanYWndla0R9Ci/sjaZdmDBKt42AWUWCtBu7WftumZS
	 o3kqM1BgJEPrmp+5g4xmT0xdqmHHqWu2ANbm9x9JPv2As4nf/VUuQD/ZmbJyTWku3+/aY
	 nkZFxXQ/5PkmFepFh224OEVxStMo67y+7w8iOpToEKY5bskH7rZV3uubo4FHBeZu2Cj3b
	 Qq5QssPVtZH7IkJ5dWBRT5T0J7KI8BAf9mtYC34XaNk/YCq0eo8LZN+bjH6hOZI1y4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/VlUYSzwBh38pI10Ud/mGkVzmJynGoSm7BZ4/Nx4h7c=;
	b=TBbycKJQ5WQ79RCTnmeP8PZjZozxe0uqUzdWdHWpOvVKCHN48C4GwsBLXdEz0CIDMurB
	 XZ1RKbG7TWzHWb4fLhJPrnJa5nGPOvcj3SRQ55vQ/OGVYy2d4Mo6KSkG/DIXtyWJUo/Yp
	 BFyaXGsoW3ro4eqD4ru+rATgzRSkStgVOiaZ7KCNWWhTnrowujU5UHpTMO2cjm5O/GyWZ
	 hjZMYC/93PCXy1LdSWLydLwQjGL8iMbxNirwPOii1paQXXXORkLwp9U90SkcnJb+kVQSm
	 DJC+4d1k0NP8WAFTnFYmjNWlgu6fjRSLl0ItIOmgugt95WK/5Nvr2ZPvzWm1k3e0+3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aacd5GAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDEB606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 09:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aacd5GAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0931F000D9;
	Wed, 23 Dec 2026 09:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019022;
	bh=/VlUYSzwBh38pI10Ud/mGkVzmJynGoSm7BZ4/Nx4h7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aacd5GAuezewHbAquyq/cJYaIvry0MT3kye6QLfdjVZYI5dU0rt9pAHNxO6DOh4Ij
	 tXopGRu0c8HVu2dQUX8pOwHa6hSPTylod7ffh9DmDcsf9fWxrfsECxcL4fbcblRAWV
	 HTUngLFNAgf7beCq8OsM7t9K6v4+n1rdWRHgZoB9+s/CcKU/v8PA8BGJtZomvU0GJ9
	 Tm7/ZJ3AJtJ0gLqa86KzXHvcn02SmoDcrox/Mq9Vd4u30aLshpxt9XFV3xKKJA54iz
	 0yyrrSW+xshEgiicEJQO1TalwnlnNHc31XAQIStd6EHc5xL4dWbbbmX8WscLg2+MKY
	 R/xY15z2SrRLw==
Message-ID: <sashiko-outbox-285876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] slimbus: messaging: validate response length before
 copying
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R8O8bnRoZXIgTXVsbGVy?= <gunther.muller2008@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261223092938.134632-1-gunther.muller2008@gmail.com>
References: <20261223092938.134632-1-gunther.muller2008@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:43:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] slimbus: msg->num_bytes check conflates TX length with RX
  buffer size in NGD
- [Low] slimbus: data race on msg->num_bytes between NGD setup and
  slim_msg_response()
- [Low] slimbus: unratelimited dev_err() in slim_msg_response() RX
  callback path
--

commit 44d45b406e34b25636f357a1b0f80419c31ee706
Author: G=C3=BCnther Muller <gunther.muller2008@gmail.com>

slimbus: messaging: validate response length before copying

This commit adds a length check in slim_msg_response() to reject replies
whose length exceeds msg->num_bytes before copying them into msg->rbuf.

> diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
> index 28a029623059c..cc9eef7a4dbfd 100644
> --- a/drivers/slimbus/messaging.c
> +++ b/drivers/slimbus/messaging.c
> @@ -42,6 +42,14 @@ void slim_msg_response(struct slim_controller *ctrl, u=
8 *reply, u8 tid, u8 len)
>  		return;
>  	}
> =20
> +	if (len > msg->num_bytes) {

[Severity: Medium]
Can this reject valid replies from the Qualcomm NGD controller?

In drivers/slimbus/qcom-ngd-ctrl.c, qcom_slim_ngd_xfer_msg() uses
txn->msg->num_bytes as the outgoing TX payload length copied from
txn->msg->wbuf, while callers allocate a larger RX buffer (such as a
40-byte rbuf in qcom_slim_ngd_enable_stream() with num_bytes set to 2 for
SLIM_USR_MC_RECONFIG_NOW).  qcom_slim_ngd_rx() delivers the resulting
SLIM_USR_MC_GENERIC_ACK and SLIM_USR_MC_ADDR_REPLY messages through
slim_msg_response().

Because callers cannot increase num_bytes to match sizeof(rbuf) without
corrupting the TX payload, any valid firmware reply longer than the TX
request will be dropped and cause stream setup or address queries to time
out with -ETIMEDOUT.

[Severity: Low]
Does reading msg->num_bytes here race with unlocked updates in
qcom-ngd-ctrl.c?

qcom_slim_ngd_enable_stream(), qcom_slim_ngd_disable_stream(), and
qcom_slim_ngd_xfer_msg() publish txn into ctrl->tid_idr via
slim_alloc_txn_tid() and then update txn->msg->num_bytes without holding
ctrl->txn_lock:

CPU0                              CPU1
qcom_slim_ngd_enable_stream()
  slim_alloc_txn_tid(ctrl, &txn)
                                  qcom_slim_ngd_rx_msgq_cb()
                                    slim_msg_response()
                                      spin_lock_irqsave(&ctrl->txn_lock)
  wbuf[txn.msg->num_bytes++] =3D ...
                                      if (len > msg->num_bytes)
                                        <-- data race

If a delayed or spurious RX response arrives for that TID before the TX
setup finishes, slim_msg_response() can read a stale num_bytes value and
trigger a KCSAN data race.  Finalizing num_bytes before calling
slim_alloc_txn_tid() (or updating it under ctrl->txn_lock) would avoid
this.

> +		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
> +		dev_err(ctrl->dev,
> +			"Got response with invalid length:%d for TID:%d\n",
> +			len, tid);
> +		return;
> +	}

[Severity: Low]
Should this use dev_err_ratelimited()?

slim_msg_response() runs from the RX DMA completion callback
(qcom_slim_ngd_rx_msgq_cb() -> qcom_slim_ngd_rx()), and this path leaves
the TID in ctrl->tid_idr until the transaction times out.  Repeated
oversized replies for that TID can flood the kernel log while the
transaction is pending.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223092938.1346=
32-1-gunther.muller2008@gmail.com?part=3D1
