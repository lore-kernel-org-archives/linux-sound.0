Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994340;
	b=WwuDAna4m+uPhfEPaCgGfMDzP+tcG4HFpRjkoLw5TQqoCfDMe4Oybaw1t3uSpbXlh9S4
	 Mj+Cwg3ZQ5y7EetsqH/MGCxFWqzH6y0DSvytEE019DwSzpABsUPiUizC4oN6QYkn3x3nM
	 szsMS7qcciUsEJ6U0+D9h6illlAd79Z0Bv+IPP/ZODo0tn56DOOXNlvM09Zjc3yGfr7sf
	 BiLbT6JWmg/iBuGZFVGjPHvKCy8vkfpOTl6doLA/EEf2crrBIsCACj5WUaPpTX/2CTpKk
	 otVFeS0QUL3pETOzmR5POSMMv3se0YHwy/YbI0PygVIU4y4QHvKuPA4Kc1SkyPgWF/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CqZ/r5uVediaLOgMJDG2YJ43gpYJ9LQSn/FHole4IyE=;
	b=jV9fOiliS+N3E7bDGJCCnPZzFt83A2muY6t4eh7LnfORrojS6WRXcWecc8NTHh9bKD7M
	 e8wvV1iyfgR9T/PuHev35fNLesLsQWxbNinwEEP0aI93jYwr9xuwAlWYtzrv1mhU9ey+7
	 6a1MDchUD5lOM257QN7Y2IW09bUBMHD4KVQ7w0GyoTcyI8TzHWGgEv59rmaT6ig7+5YNq
	 QgOQOODWuvsON2OaFef9MBU2ENLb+MDidM31g1iYNRiFjTyyjwRhsm8p+38PS7ha7OXgm
	 tPpM2+6OGovL739wOY2v1UOlLKt1QgAiMpgx3Gi6lputqdY93JfLhc2K9lU/4RWnyug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WzL/s4Ir";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E58A606A331
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzL/s4Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3371F00A17;
	Fri, 11 Dec 2026 13:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994340;
	bh=CqZ/r5uVediaLOgMJDG2YJ43gpYJ9LQSn/FHole4IyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WzL/s4Irkxq2Aq3OovXu6JXKQnwO3mGX/wKKZMPds64Z/erK+B3HuO65DGu8veD+N
	 g8de9NYtN5JTiw2BVZdUcDKdylsoQWovLNQQgNkdVrWescS2vEaD8GWdvDy/b0nqQP
	 hShp81h/FGVxwHX2OlEFObFr0cCf/Hw68l4dOIZ0TEQyoYZerBHqDkfzUJB4AbgO5/
	 s7gWnVW645IYpHZlKmOX2zR3HKjbYiNGnujbvFisTLMmJr+B6skJfSm75sIArR4/v1
	 3NB4//Wvd3q1pYIGdUn4kgxY5Ro+nP2HfFIiNMhFOur0qw9qFKaKhT5OzQByB+jy5Z
	 s1XbJYhX+BlUQ==
Message-ID: <sashiko-outbox-263462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: hdmi: Protect channel-map put against
 runtime detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joas Antonio dos Santos" <joasantonio108@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211125217.14049-1-joasantonio108@gmail.com>
References: <20261211125217.14049-1-joasantonio108@gmail.com>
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
Date: Fri, 11 Dec 2026 13:05:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda: hdmi: commit message shows wrong lock mode in
  snd_ctl_elem_write()
--

commit 6a02a6013c4487fd2e7e0968c5abbcee7156d94b
Author: Joas Antonio dos Santos <joasantonio108@gmail.com>

ALSA: hda: hdmi: Protect channel-map put against runtime detach

This commit protects the substream->runtime check and state read in
hdmi_chmap_ctl_put() with a mutex_trylock on info->pcm->open_mutex to
prevent a race with runtime detach during PCM close.

>   Control PUT                         Final PCM close
>   -----------                         ---------------
>   snd_ctl_elem_write()
>     down_read(controls_rwsem)
>     hdmi_chmap_ctl_put()
>       check substream->runtime
>                                       lock(pcm->open_mutex)
>                                       snd_pcm_release_substream()
>                                         snd_pcm_detach_substream()
>                                           substream->runtime =3D NULL
>                                           kfree(runtime)
>                                       unlock(pcm->open_mutex)
>       substream->runtime->state
>         NULL or freed-pointer access
>     up_read(controls_rwsem)

[Severity: Low]
Should this diagram show down_write(controls_rwsem) and
up_write(controls_rwsem) instead of down_read() and up_read()?

In sound/core/control.c, snd_ctl_elem_write() takes card->controls_rwsem
for writing with down_write() and releases it with up_write(), since
hdmi_chmap_ctl_put() only returns 0 or a negative error and never enters
the result > 0 downgrade_write() path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211125217.1404=
9-1-joasantonio108@gmail.com?part=3D1
