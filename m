Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496510;
	b=YvoVALYRks7Ff2qSUiUmk0culJ02S1Ishe4hFX8S2SsI+8hTnr+VzS16GQyWtClxn2lr
	 ZLR4tuSZG5Jn86P07R3/jMlMooYiuDd6e+cDiZMmoVreLwOiSAJ9NJhkrSjWV72VOTs46
	 wqWggzL1uvg3FaDPv0NaCc6juhJtGGE8TA23Er5lpMPE4X2iFZ2MHvB3FtSSbpcEKN15I
	 1wRp5Qxm0sDu9Fj9vw8l/fW93BHgyoy1PMducaC70qt4jmz346a04RiWoIeqRhaZ4/pjs
	 9cjTNYZCHd76EnvDaseZl3nBtCOZlPh1RmKUaHgRZyizYzRn/3iLNVDZyTseyvgRdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7BbdA5D1OgrfF6hg+15lDO4OTECVF6nd7MIKsF/pAUg=;
	b=OWYRqLP9nPGU4nZEX2SiqIafMUayeb7bq1GiNsWfkEvg7SrpPDHPY7Atyk9mVAWEwJTl
	 YdQkAq2yjHnQ3pOxr/ZelDH8FI6NI4HTQBY52dC14vRQRAuMy+rTA2I0BueMXVGO/KcAN
	 ej5sPQsgr5XErZ8ERKorWC6dx5PBldIEPh1EF7GNym24F7JaNYwHXKsbpLMKCJpMh5+gV
	 xD62eWGv080NPmQ4am46atx54APqzOdllTv4fErTU2J9R73x1ziaKdIqdijYaNK66POa1
	 oJoI+gPhMvOMxNgQQ2aCQFYfZY4CJkoCJ/xwLLwhUoCOc7Fh1pFZbmvqMXZQe1HEAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMDZfS5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F51606A6AF
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMDZfS5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576561F01568;
	Thu, 17 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496510;
	bh=7BbdA5D1OgrfF6hg+15lDO4OTECVF6nd7MIKsF/pAUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMDZfS5QfZ3dN2Bj3EzymCMEXfyhRM5seqgSkVmnXAmDzOw3fcJGRW9hbb4mZbXLR
	 LERs97h7TgzWnzOVQhV2HjqR69l558cULHkQv7NN3EP6XdZPGsqC6CdFWTd4HXIups
	 yPeS4AJFVe68nEm7vZttmmz5+jSsDnkPqD2xLrzlWHCuYz3PaPIuvwxe9UGeCJstB4
	 589Yq/TbBHTwtyfsp6cFFWRAAuhhwx4rZidJlv1tU5OLBRrLePVY09ma4ahvNQJ0v7
	 aBvBpOpJCB/0ctvgCDSoi48AYl0m+ryKCL7FPZWzy+9nit+DMWvW1VcKVyK0egFZOr
	 oovLnJn4uocjg==
Message-ID: <sashiko-outbox-274787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] ALSA: pcm: Add snd_pcm_stop_single()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217081838.453-2-luob87709@gmail.com>
References: <20261217081838.453-1-luob87709@gmail.com>
 <20261217081838.453-2-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 08:35:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: snd_pcm_stop_single() API violates linked-group
  trigger contract
--

commit 1c9adc6dd505425bb3b2d875957ebb9ea16d7c88
Author: Bin Luo <luob87709@gmail.com>

ALSA: pcm: Add snd_pcm_stop_single()

This commit exports snd_pcm_stop_single() to stop a single PCM substream
via snd_pcm_action_single() without acquiring the linked group lock, and
updates snd_pcm_drain_done() to call it.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index eea710ae59fa5..0524135b627f9 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -1680,6 +1680,24 @@ int snd_pcm_stop(struct snd_pcm_substream *substre=
am, snd_pcm_state_t state)
>  }
>  EXPORT_SYMBOL(snd_pcm_stop);
> =20
> +/**
> + * snd_pcm_stop_single - try to stop only the given substream
> + * @substream: the PCM substream instance
> + * @state: PCM state after stopping the stream
> + *
> + * Unlike snd_pcm_stop(), this affects only the given substream without
> + * propagating to linked group peers or reacquiring the group lock.
> + * The caller must hold the substream lock.
> + *
> + * Return: Zero if successful, or a negative error code.
> + */
> +int snd_pcm_stop_single(struct snd_pcm_substream *substream,
> +			snd_pcm_state_t state)
> +{
> +	return snd_pcm_action_single(&snd_pcm_action_stop, substream, state);
> +}
> +EXPORT_SYMBOL(snd_pcm_stop_single);

[Severity: Medium]
Can snd_pcm_stop_single() actually avoid affecting linked group peers for
drivers that iterate snd_pcm_group_for_each_entry() in ops->trigger()?

snd_pcm_action_single() calls snd_pcm_do_stop() -> ops->trigger() while
substream->group still points to the linked group.  Drivers like Intel HDA
in azx_pcm_trigger() walk substream->group->substreams on stop, halt peer
hardware DMA, and call snd_pcm_trigger_done() on each peer.

Because only substream's lock is held and snd_pcm_post_stop() never runs on
peers, this walks group->substreams unlocked and leaves linked peers with
stopped hardware DMA while their ALSA state stays running or draining and
waiters are never woken.

Either ops->trigger() should be prevented from observing linked peers here,
or the API contract should restrict snd_pcm_stop_single() to drivers whose
trigger callback does not iterate snd_pcm_group_for_each_entry().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217081838.453-=
1-luob87709@gmail.com?part=3D1
