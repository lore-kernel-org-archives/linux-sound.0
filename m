Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734311;
	b=AmVmj3PyYSHswFt3TaJ/FtnR5+sZc7A1Wl44zf+SVneDamiZgYjziQ6YP1pNOYejRZxU
	 Eq8PXJXasdqM8k4rPzjfUu82BKnLrNVKRX5cLtZeh+G1bdn16L4BJX6zesC49ZnXCHs5u
	 Aw7ihj4VvokyWpc2W07wYv04Y0KkQ4V/u1skgeAOFV2790xlLFw+bLvARnYPyYwQl7woa
	 TiKl9Os8Bku08+Oj/pIFMokgevxY30RFjj13a7towlHfeZ6HAXnHWFglpEocYl62KRiQZ
	 99EvQDV+7Q9JR8+Mu7GIZEvc+Qv0bsjqII7mnCYB0C5L05+MP2wISA8lLrREkjySpxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734311;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uIfQpcUH4ON0G0O42FXP+ovB6g4o5a+4iWdDd9LFbec=;
	b=DJnW5/ZLn8xeeBnRzgJLA1NSIFI0nRm5GyLIvoqXH2H2SC7IwknxHLkGHc97JKxdtvmk
	 L5Wwjntcnx5aClfXH8yVPecvJoxPRuHtEl1qWyNen/du/PeevsK/M/u7JVtya3czIZ9fT
	 vmnHo9jfWvbezGw17JjQS9zEmwAnezZehx64ST00AlRNBcphuuH2DbfRhdrRP+KDz44hB
	 GVIuSLxMMy9MrVTQIh3G2oD5rNiJbvHERf3mki+9xhwwH/8wxl8YkwdSXwR2210ODbrZP
	 XqDi2jchXeOb0WuXeSz2GbBidacgBb4A7cp4FYL6fm2ciYQArheFxZp4ZoJTkLB3BPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR3fD5ES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA90606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR3fD5ES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63D21F00A04;
	Tue,  8 Dec 2026 12:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734311;
	bh=uIfQpcUH4ON0G0O42FXP+ovB6g4o5a+4iWdDd9LFbec=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZR3fD5ESSdYNpBX1KpuN0tNkkv5+T3eAPdKYpSB1w3ULJj18ILijRK9vCkJWBlVtE
	 Tz+pAIm1ju3hvLWUPp32abtmzdiKkBjZlgVgfV3rpJS9C88YSyxi33mHytp1lZS25u
	 +CHajRQZILcaVRTUDM0k5FzKteajPJHLxGtH5E1sUJeIHy9s1IfUNEiYTB2WSA56e1
	 b7X6O06293wLsRC8A/oa3nr32aJ4RO9IPTXspBdcAmcxFq8RQCift9EDAhW6t0LA4J
	 ML6og/P177oBf9BbDY1uQDz3RDc2wYFX+j2HfNg962aa9SmS2diriUL8Wfb+x+BQhK
	 1t5L21hJU7CCg==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
From: Mark Brown <broonie@kernel.org>
To: Zhang Yi <zhangyi@everest-semi.com>
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, tiwai@suse.com
In-Reply-To: <20261208113005.8038-1-zhangyi@everest-semi.com>
References: <20261208113005.8038-1-zhangyi@everest-semi.com>
Date: Tue, 08 Dec 2026 12:51:47 +0000
Message-Id: <179673430783.6344.4659808046569296344.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=broonie@kernel.org;
 h=from:subject:message-id; bh=RmLwr0FXiZJ8IudZZjFGL59Eu4/fdPEAXUnUoBH2KLs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF/6a8d75wel9wZtOU2pfmNz3allz8u2OfzubakCSOC
 0Xf3CyedJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAivyQZGe4cftA4Ja7+ucsL
 PfH+p48PXj150XBKwIPFCeq7wtmYtAsY/hd9nX7l35QWxRB5w8qZ9tNT+oLMdv7eMo/d/lZF8Cu
 Vl/wA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> ES8389_CSM_JUMP should only be written when ES8389_CSM_STATE1 is not
> ES8389_STATE_ON. Commit e41691f44469 ("ASoC: codecs: ES8389: Modify the
> startup configuration") moved this write outside the condition, so it is
> executed unconditionally.
> 
> Move the ES8389_CSM_JUMP write back into the condition.
> 
> Fixes: e41691f44469 ("ASoC: codecs: ES8389: Modify the startup configuration")
> Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
> ---
>  sound/soc/codecs/es8389.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
> index 040ee141318a..c5362f4a60c1 100644
> --- a/sound/soc/codecs/es8389.c
> +++ b/sound/soc/codecs/es8389.c
> @@ -873,8 +873,8 @@ static int es8389_mute(struct snd_soc_dai *dai, int mute, int direction)
>  		regmap_read(es8389->regmap, ES8389_CSM_STATE1, &regv);
>  		if (regv != ES8389_STATE_ON) {

There's two fields in the register, we need to mask the value before we
check it.  The driver writes to the register when setting the clock
dividers.

-- 
Mark Brown <broonie@kernel.org>
