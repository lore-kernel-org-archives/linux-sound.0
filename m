Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171431;
	b=LjWuBemCUsSqzJAVuctlIsUwTt3d/J3FQV+7/E5vdrJHcLa2qMD+3fG134tXWVcVGCkS
	 31dD6nLU0CP4CWwg466gedapTIjXgEZkQjggBxLLuukTil1sOA41+xkJOdOUh6+gn0LRb
	 d4xYJPvkG/HGkHnb2Qjjikde7fBEb/Z10sKfypoQmAeOVcCE05yWxxsoj5fPO/B4BaMwe
	 pC1CGel3ZRHGw4UH6gmDlE632nyn0zAp7HFvYMabvhipQFE4zlQZAsHi0T9SMtIsKiSuZ
	 qLtuwsXYzQ3p6A5cqO1hKX/u1lhqnI3OjCu1jh+OJ0mcxB2PHI7OUfShcUMvGnYfZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zhh9IJ5osUfiwNposQDHqapx9W3Yj0dmYWCYgt9bgzo=;
	b=4nquJEVFb8SNTFjpx7xowH/SMFNAE7kX2yEMFabDj9FhJIAvhCYrPCZCHZwUXTmLGmGZ
	 6zxhcy5CtEulePQ9Nv18VfkkU1AkC9Qd0Mlr1gZpEurC7B0oAtavYIqzJNq8fBU0R8fzY
	 LbpEkYBIH7kKsHQtJiZ6nhqn6fx+QsbSdx7WQCwHxHaNslp46NrwRpIH6tLDdAWhHekvo
	 ui2FobumFDPKTbbwWMqqtiamOS4igzFz6dUEhnMAomTw8z1pDFQnzotHi4KxMj4S4UMl+
	 H6B5lrIZa3jEnzdpDuyCJT2oodRIhOPaqAsHE7OvBHoh3t8f7WYNVPkJzZ3T52on6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keserzQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5772F606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 14:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keserzQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4971F01562;
	Sun, 13 Dec 2026 14:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171431;
	bh=Zhh9IJ5osUfiwNposQDHqapx9W3Yj0dmYWCYgt9bgzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=keserzQfi0E2abxfNgc6EZbUAKG+T4mhlNtx59ln8b4gRqP5iK2JvzVKjQ5XHXGWt
	 NNbaHsyfZKtTvuYZ9ImFH7X7KfNo8qnQbqwp0hwoXY7HmoQF50zGcRn9bPfFOIk+Kk
	 54gXsm4eqADUrY8pTxwkZESfhriwgP6nS1efIHJezlgR+/N6jdcLK84a6cIDc0aMHs
	 APWToaoHOrLZmfTuK8GFu8FOB7qYGm6kEo2ulcdXMR8HOcOe6cdpyhtCa4H7jy11G5
	 2Uwe9TZvwMcjCFd0EPsARl0uwl3IFVpaQai+C/QNNYAvzWuMTqWA3tu4hS6ORC20pT
	 FSvGbU6T1Gckw==
Message-ID: <sashiko-outbox-266856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: q6apm: don't log an expected SPF state
 timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213140740.12421-1-zy349931@163.com>
References: <20261213140740.12421-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 14:17:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: qcom: commit message misnames prm_probe() and misstates
  apm_probe()
- [Low] ASoC: qcom: duplicated q6apm_send_cmd_sync() wrapper and extra
  bool parameter
--

commit 08f7749e9c5ce3b8a1af64a02f4eba3520a259da
Author: Yong Zhang <zy349931@163.com>

ASoC: qcom: q6apm: don't log an expected SPF state timeout

This commit adds a silent_timeout flag to audioreach_send_cmd_sync() and
uses it from q6apm_get_apm_state() so that SPF state query timeouts are
logged at debug level rather than as errors.

> APM_CMD_GET_SPF_STATE doubles as a DSP readiness check: q6prm_probe()
> and apm_probe() send it while the audio DSP may still be booting.  A
> timeout is a valid answer and the caller defers and retries.

[Severity: Low]
Does apm_probe() actually defer and retry on timeout?  apm_probe()
discards the return value of q6apm_get_apm_state() and proceeds directly
to snd_soc_register_component(), so timeouts there are now downgraded to
dev_dbg() even though it does not defer or retry.

Also, the probe function in q6prm.c is named prm_probe(), not
q6prm_probe().

[ ... ]

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 4cb597d737b16..01755227e72c6 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c
> @@ -37,7 +37,18 @@ int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_=
pkt *pkt,
>  	pkt->hdr.dest_domain =3D audioreach_gpr_dest_domain(gdev);
> =20
>  	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->l=
ock,
> -					NULL, &apm->wait, pkt, rsp_opcode);
> +					NULL, &apm->wait, pkt, rsp_opcode, false);
> +}
> +
> +static int q6apm_send_cmd_sync_may_timeout(struct q6apm *apm, struct gpr=
_pkt *pkt,
> +					   uint32_t rsp_opcode)
> +{
> +	gpr_device_t *gdev =3D apm->gdev;
> +
> +	pkt->hdr.dest_domain =3D audioreach_gpr_dest_domain(gdev);
> +
> +	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->l=
ock,
> +					NULL, &apm->wait, pkt, rsp_opcode, true);
>  }

[Severity: Low]
Can q6apm_send_cmd_sync() and q6apm_send_cmd_sync_may_timeout() share an
internal helper instead of duplicating the wrapper body?

Also, adding a ninth bare bool parameter to the exported
audioreach_send_cmd_sync() helper for a single static caller forces every
other call site to pass an opaque trailing false literal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140740.1242=
1-1-zy349931@163.com?part=3D1
