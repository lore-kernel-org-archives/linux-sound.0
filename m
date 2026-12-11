Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996339;
	b=my+gEgYFioO+E6rboNCgoRP3Ts//bqbW37of8YXzd+mVUTz8BMHwv3rSDDQLE6AwIM0B
	 rUKaUp0oMFXaceteYsns3PxOIOzXtNA7vCcNgQJx1GQdYDDeueiiV3LeKDOc50liYUJcx
	 4N5rq5S+QNeMs7iQCXhz4onbT390epI6j3AmWZyVDD/iiqWdSqvZsQmVZSWz0cvQQnJNQ
	 RhEE1ZG+4/aqzvp3rFpqj5hRVjK/TNtqzAW2VVODstdQ8JjcKZpld0jspIrTjwXJ2zGHc
	 0snUXw2WwhjhcXyrxvFf5IxWwoVl+6H18bnZnWga5QNyOjAf+e+jMp3TjH5OvYAFKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Q4MHMfN+GNKxIAJbLy2mvppN8fg1cyWLV5uPKDptvQ=;
	b=XfPz2glRh2RfK4S0YhYU+1fEX79+vw/D/9L1E9Zuq1HXXyE1RlK9h/tbmN/v57U8+j5h
	 oGun66oMnMmUcAYPx+X09K1JDKDhhQXdgbPpeHo43wST3r+KfnBnlwOzZobQwv/u0p1Ra
	 ypiuY4kz3yB9RZBQa/rAHsOaOsz6T60s0WktzFRMj+FpFU+RU+nzKHHhFH8CUmSk3vHlC
	 YABe44/dRJxGMNPH8ezsusnJE+igJ+lWlbVVgDxnxj4zK1ORsWisQX5TmxU7ad1lAjevh
	 Wn1YimvOBIMfMv2Gh/t+YKuSSl5iL4MNNLaSwAo/0v58Vt5cThgEh53vsBKifHiFBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bkq96Msz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF62606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bkq96Msz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C701F0092B;
	Fri, 11 Dec 2026 13:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996339;
	bh=4Q4MHMfN+GNKxIAJbLy2mvppN8fg1cyWLV5uPKDptvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bkq96MszUSSlOkrYd9tLKCGPPY9aJJY8Lb7PzwUaqEaIAn9O0HzLipvEWc/fwL6Su
	 mUJhsBKWJmxO7EMFK1SLDDx/Ksj8w6j3OQCXwW8+tzM7/OzREUKw+x1ffiLqszFKmS
	 hEggYtGNM2/24yNTEeLKnrXMB/TRB0WtdDUwjcHwnBkOVN4HxB5yBZz7S6vM3CcSA7
	 6zFgMLlkMJBUPGnBbgkvSdM7NeOKBUkrZUYvJGDlUEm1/8tIdt8qTY5SfXTRPoKFrO
	 5j8pjn1C/zKOkojUiS7WfF3k/B2UI+NR8OcUjd4hsO5+Hroh0Nn83BI5bH3GVBBczT
	 cMGW7k5YZ2jng==
Message-ID: <sashiko-outbox-263536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: soc-card: Finish the deferred resume work when
 unbinding the card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211-asoc-resume-finish-v2-1-a04dbaca2faf@gmail.com>
References: <20261211-asoc-resume-finish-v2-1-a04dbaca2faf@gmail.com>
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
Date: Fri, 11 Dec 2026 13:38:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: soc-card: snd_soc_card_resume_finish() races with
  snd_soc_resume()
--

commit ab9d95fe93114dea310838e4ad9392df55aa9ee8
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: soc-card: Finish the deferred resume work when unbinding the card

This commit adds snd_soc_card_resume_finish() to flush and disable
card->deferred_resume_work in snd_soc_card_unbind() before tearing down
an instantiated card's resources.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index e858e91aee404..cbe4703c5398b 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -97,8 +97,15 @@ static void snd_soc_card_resume_init(struct snd_soc_ca=
rd *card)
>  	/* deferred resume work */
>  	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
>  }
> +
> +static void snd_soc_card_resume_finish(struct snd_soc_card *card)
> +{
> +	flush_work(&card->deferred_resume_work);
> +	disable_work_sync(&card->deferred_resume_work);
> +}
>  #else
>  static inline void snd_soc_card_resume_init(struct snd_soc_card *card) {=
 }
> +static inline void snd_soc_card_resume_finish(struct snd_soc_card *card)=
 { }
>  #endif /* CONFIG_PM_SLEEP */
> =20
>  static void snd_soc_card_fill_dummy_dai(struct snd_soc_card *card)
> @@ -893,6 +900,13 @@ void snd_soc_card_unbind(struct snd_soc_card *card, =
bool reuse)
>  	if (snd_soc_card_is_instantiated(card)) {
>  		card->instantiated =3D false;
> =20
> +		/*
> +		 * Let pending resume work finish, so that the components are
> +		 * resumed, and keep snd_soc_resume() from queueing it again
> +		 * before tearing down the card and its components.
> +		 */
> +		snd_soc_card_resume_finish(card);
> +
>  		snd_soc_remove_device_links(card);
> =20
>  		snd_soc_card_cleanup_resources(card);

[Severity: Medium]
Can snd_soc_card_resume_finish() still race with snd_soc_resume() and cancel
card->deferred_resume_work instead of letting it complete?

snd_soc_resume() does not hold client_mutex, and component unregistration
runs snd_soc_card_unbind(card, true) without holding device_lock(card->dev)
because snd_soc_component_device_link_add() uses DL_FLAG_STATELESS:

CPU0                              CPU1
snd_soc_resume()                  snd_soc_component_unregister()
  snd_soc_card_is_instantiated()    ... -> snd_soc_card_unbind(card, true)
  /* returns true */                  card->instantiated =3D false
                                      snd_soc_card_resume_finish()
                                        flush_work(...)  /* no-op */
  schedule_work(...)
                                        disable_work_sync(...)
                                          <-- cancels newly queued work

If schedule_work() runs between flush_work() and disable_work_sync(),
disable_work_sync() cancels the work without running it; if it runs after
disable_work_sync(), schedule_work() fails and logs a spurious error.

In either case snd_soc_card_resume_deferred() never runs.  Because
snd_soc_component_remove() and snd_soc_component_probe() never clear
component->suspended, surviving components stay marked suspended across a
rebind and later snd_soc_suspend() calls skip them.

On a reuse rebind, snd_soc_card_bind() calls INIT_WORK() before bind finish=
es
and clears the disabled state, so a stalled snd_soc_resume() can queue the
work concurrently with bind or after probe_end frees card->snd_card, causing
a NULL pointer dereference in snd_power_change_state().

Unlocked snd_soc_resume() also still walks card->component_list_head while
snd_soc_component_remove() unlinks and frees components, risking a
use-after-free or infinite loop.

Serializing snd_soc_resume() with client_mutex (matching the existing
device_lock -> client_mutex lock order) would close these races together.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-asoc-resum=
e-finish-v2-1-a04dbaca2faf@gmail.com?part=3D1
