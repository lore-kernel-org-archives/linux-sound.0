Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212806;
	b=pynexi7I6jz+W4Z1OJYaNW5MFv5rLqv6jKFZL0TCJdE93f9HYgLGBJGvAHQjQHBOXV9H
	 KDxMKHxE0lMmGnOJOlJynyw0jZphTCpvobwIW0at8UbkvaEjwPbkG2WHIkLlYJsSPTnkn
	 wsDlUz93BjVaYECpg97W+R70d7hLwXPoQrM281fSHC2UmYvCWUYJIjM971fI1H39rl82F
	 Vgw3rhUWzvU/FoB4EYT5y/NPslt0y7vn8ez24l8uUIFZSVqc6+b+GJDrcIrbtN8HiQ3rs
	 Bv93CXY1rE78Jg4byVSCV/cnsT762j9cHbdPPq8z24BcCpuXRLJHK5GyT0qvC1+339Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UCQ59vjvfSISykjWGw7Sf73h4lg7v7rw6jCZHizmTxM=;
	b=5gTXuUZ0+xDkI4JdMKX3ecx2x0qoZ93B4pzZJdNasI8qWXGl2B4FXL+vm3hW6ODD8PnK
	 WVBUFhZm1Kw0hnrI461NhRmrDvep5JVBcSxYInw356EHtI5/P4I5awv2JOVg98in4p0/I
	 spkcm0hdcyqVYNYiodHOGTKoUH4Zxsuh3q/DaiQVD8fKTScnO7Q99dc7xzgVm+tdwYjjY
	 1e6R8OzzGg7YIJ60qxdytW1ARBWHkC9wRVuA+OwNZrbNfhTrFasaH2KV4WYGk7euiM+a+
	 T4yypyLbETgC5Y38INoGnqqEvwHhYkv2ulBCI1tBC/me1miDT05uNyQ7VylPqVHBNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOFd7Cbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1048606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOFd7Cbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E731F00936;
	Mon, 14 Dec 2026 01:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212805;
	bh=UCQ59vjvfSISykjWGw7Sf73h4lg7v7rw6jCZHizmTxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOFd7CbskfjGRA4uxUqzzJBnLTvq2dQFN4DyYHVEERtaupPA4DZghtLOsKxjWacrM
	 7K/5dAIMSJu13dqa0GRSCorv78aa7Z/3DeSIch93WdYCZ01+3wmJ/hWOSIy3mj+t9v
	 JCu81i+LJyYDOF4lSbem3m8hL+a8U3CuliA4jsjj6MsZF9vKbnXMxqX7VboqsQR5QK
	 o8rBQ9zeCl4GikcnDqkPUlklLohBcQNjYyoQi+cwDnzxW3Ij6MfkWUy6sK0zAmqYAe
	 TVNZ3480IPCcCIHGKDCP7JA2AK8s08Drt+kT0ctrGdp+gZMhYXkpPyT9KQiDsarxc7
	 c86OpYD+bM1nA==
Message-ID: <sashiko-outbox-267615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/23] ASoC: soc-card: move
 devm_snd_soc_register_card()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <8733s0bq62.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
 <8733s0bq62.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 14 Dec 2026 01:46:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: doc: dropping soc-devres.c removes
  devm_snd_soc_register_card() docs
--

commit b182ea46ef78d36461047d66f69b2ad79f18fd3a
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move devm_snd_soc_register_card()

This commit moves devm_snd_soc_register_card() from sound/soc/soc-devres.c
to sound/soc/soc-card.c, moves its declaration to include/sound/soc-card.h,
and removes the now-empty soc-devres.c file.

> diff --git a/Documentation/sound/kernel-api/alsa-driver-api.rst b/Documen=
tation/sound/kernel-api/alsa-driver-api.rst
> index d24c64df7069a..e08ec002a6f74 100644
> --- a/Documentation/sound/kernel-api/alsa-driver-api.rst
> +++ b/Documentation/sound/kernel-api/alsa-driver-api.rst
> @@ -98,7 +98,6 @@ ASoC Core API
>  -------------
>  .. kernel-doc:: include/sound/soc.h
>  .. kernel-doc:: sound/soc/soc-core.c
> -.. kernel-doc:: sound/soc/soc-devres.c
>  .. kernel-doc:: sound/soc/soc-component.c
>  .. kernel-doc:: sound/soc/soc-pcm.c
>  .. kernel-doc:: sound/soc/soc-ops.c

[Severity: Low]
Does removing this directive drop devm_snd_soc_register_card() from the
generated ALSA driver API documentation?

devm_snd_soc_register_card() and its kernel-doc comment are moved into
sound/soc/soc-card.c, which is not referenced by any kernel-doc directive
in Documentation/.  Replacing it with a kernel-doc directive for
sound/soc/soc-card.c would keep it in the generated documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zeu8bqc0.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D23
