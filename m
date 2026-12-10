Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904714;
	b=IB47j1CnOIl1a69mLCcpDIKnTksQ1m3u5Aq+Smojtn/xsmmA3+5KXCgLzNsUbkh/9TDU
	 ic0p9XYmbWoXTDEMNPQb4OptdlQIE7xSFcqsY3ioH9/b0wvRxyDIH9xp55I2PBzjTX13B
	 xfQoQCWKxkXe3jJxnDII43vIumGH2vmkbYNAAROB2SZj9PZC3nfOu2xGU0mEk8gX2RDdk
	 sAHAQPaf/EPQc8ITbOYH9IdQqF/PvrK7iUjKg5eo+PpGDhlDoICWHKXWdJ0+m5DZLqZ+a
	 yqLLP/WaxBhwgIfOtH0TflVPVXHSTousg3VKNTxv48d/to3Aer1Z2Qcpj37Ivsu9BTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sU9OdXb8I+4nLK5X2ZZm35NOpUWJaWLBIQqYfRSXvNU=;
	b=BpcUYkSM3TIa/aAL11czZsLrpB7T4uB9x7iD367IeyZZb19YCfqqwCR6FZcX2pzgogc7
	 ptGOjE3rACjt6qWWhXSQpk2on1M+IF5XZ8HSXBeQaowUUV99uwGAGyY86eCIkXk520XgX
	 FuHVhbR/J/LMUneP8Qyps5Dd4Q+iuhw/ReOfsNh23s1nIUX9RDCmkVH8sOY7rIePSjqYd
	 hhzeMhyusRW+zn485g1fjw583quyzFtb8B+ndUgUm6t6psn3h/uFlh3UeKGqGeoz817JX
	 JA+FpSNrPQg3NR6474Avsff8k619ve08jMq71s7UsTOGRcE0UccgZTPj3jHcx0rBpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUCDbVMW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98C0606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUCDbVMW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5632B1F0092B;
	Thu, 10 Dec 2026 12:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904714;
	bh=sU9OdXb8I+4nLK5X2ZZm35NOpUWJaWLBIQqYfRSXvNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TUCDbVMW4Fi1KXVMWFWbCaJFWXAXgD98NSdaaCtI7OcSdratyZJvqq0ZZwCvTA41Q
	 zSykbPZ4t7R0xMfC07Ie1NpVUlYPropgxKuUjYmeQKnczX8lJS1UiOnocmbHS/GMup
	 2wGAxUKa6coYxtty26A7tDZgJNDeRDtSJAXBuhqT5PaNzJDGMY57koTb9LlD5boKOG
	 g2v3Ifcz0d5qvzLhgQ9DoVoU1huJEVUMOCIC9RguLhLeBaoLIPpSKvxEjZ9lULhoKC
	 XFGUFLpvQmqsAE04P3JlBmfLdaItBA8FhRbH/+p/CdINWDNAHPhbrm/SujR+U0oywA
	 vPDNfHqXAO3dQ==
Message-ID: <sashiko-outbox-260997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: soc-card: Cancel the deferred resume work when
 unbinding the card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-asoc-resume-cancel-v1-1-4c18ec211ad4@gmail.com>
References: <20261210-asoc-resume-cancel-v1-1-4c18ec211ad4@gmail.com>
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
Date: Thu, 10 Dec 2026 12:11:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: soc-card: cancel_work_sync() skips component resume on
  unbind
- [Medium] ASoC: soc-card: snd_soc_card_unbind() races with unlocked
  snd_soc_resume()
--

commit 1b1a84a0d4d99b5a4b65107ea255ce12096ca722
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: soc-card: Cancel the deferred resume work when unbinding the card

This commit adds snd_soc_card_resume_cancel() to cancel
card->deferred_resume_work via cancel_work_sync() and calls it in
snd_soc_card_unbind() after clearing card->instantiated.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index e858e91aee404..927e87d7fe3f9 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -97,8 +97,14 @@ static void snd_soc_card_resume_init(struct snd_soc_ca=
rd *card)
>  	/* deferred resume work */
>  	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
>  }
> +
> +static void snd_soc_card_resume_cancel(struct snd_soc_card *card)
> +{
> +	cancel_work_sync(&card->deferred_resume_work);
> +}
>  #else
>  static inline void snd_soc_card_resume_init(struct snd_soc_card *card) {=
 }
> +static inline void snd_soc_card_resume_cancel(struct snd_soc_card *card)=
 { }
>  #endif /* CONFIG_PM_SLEEP */

[Severity: Medium]
Does calling cancel_work_sync() here skip snd_soc_component_resume() for
components that were suspended by snd_soc_suspend()?

snd_soc_card_resume_deferred() is the only caller of
snd_soc_component_resume(), which clears component->suspended.  Neither
snd_soc_component_remove() nor snd_soc_component_probe() resumes suspended
components or resets that flag.

If a card unbinds while deferred_resume_work is still queued after system
resume, removed components can see unbalanced teardown: fs210x_suspend()
disables its regulators and fs210x_deinit() disables them a second time
when fs210x_resume() is skipped.

Surviving components across a rebind also stay stuck with
component->suspended set, leaving codecs such as rt5651 in regmap
cache-only mode and causing future snd_soc_suspend() calls to skip them.

[ ... ]

> @@ -893,6 +899,12 @@ void snd_soc_card_unbind(struct snd_soc_card *card, =
bool reuse)
>  	if (snd_soc_card_is_instantiated(card)) {
>  		card->instantiated =3D false;
> =20
> +		/*
> +		 * Cancel pending resume work and wait for any running instance
> +		 * before tearing down the card and its components.
> +		 */
> +		snd_soc_card_resume_cancel(card);
> +
>  		snd_soc_remove_device_links(card);
> =20
>  		snd_soc_card_cleanup_resources(card);

[Severity: Medium]
Can snd_soc_resume() still queue deferred_resume_work after
snd_soc_card_unbind() clears card->instantiated and calls
snd_soc_card_resume_cancel()?

snd_soc_resume() checks card->instantiated, walks component_list_head, and
calls schedule_work() without holding client_mutex.  Because
cancel_work_sync() re-enables the work item on return, a racing
snd_soc_resume() can still queue it.

Component removal calls snd_soc_card_unbind(card, true) without
device_lock(card->dev) because the device link is DL_FLAG_STATELESS.
During dpm_resume(), a non-freezable threaded IRQ (imx_mu_isr_th) can run
imx_audio_rpmsg_remove() while device_resume() calls snd_soc_resume():

CPU0 (device_resume)            CPU1 (imx_audio_rpmsg_remove)
snd_soc_resume(card->dev)
  snd_soc_card_is_instantiated()
                                platform_device_unregister(rpmsg_pdev)
                                  ... -> snd_soc_card_unbind(card, true)
                                    card->instantiated =3D false
                                    cancel_work_sync(...)
                                    snd_soc_card_cleanup_resources()
                                      snd_card_free(card->snd_card)
                                      card->snd_card =3D NULL
  for_each_card_components()
  schedule_work(&card->deferred_resume_work)
device_unlock(card->dev)
                                platform_device_unregister(card_pdev)
                                  ... -> snd_soc_card_unbind(card, false)
                                    (instantiated is false, skips cancel)
                                  devres_release_all() (frees card)

kworker: snd_soc_card_resume_deferred()
  snd_power_change_state(card->snd_card, ...)
    <-- NULL dereference / use-after-free

The second snd_soc_card_unbind() skips cancellation because
card->instantiated is already false, letting deferred_resume_work run on a
NULL card->snd_card or freed card.  Serializing snd_soc_resume() with
client_mutex or using disable_work_sync() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-asoc-resum=
e-cancel-v1-1-4c18ec211ad4@gmail.com?part=3D1
