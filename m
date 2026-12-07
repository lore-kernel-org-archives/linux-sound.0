Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654021;
	b=t4hJwLhRr1ahK64nQ9RCAHWa5i3eq41s0PaJDXPOkxU2EVwC6Vu9YjS8ZWk/UpJge7/H
	 dJgu2LgYQclStmAGtEjCSTcYgQBvXmhxUP4D2xJ+flPW2X6HNtzDUN7gNIfUGz3cMk1Hg
	 9ZEDVWSpeD4Yqwc6ZA9/yfa1/vWbmlB9sfNOlR6YNk2QkRc6YHrsqXceyIMv+1qfmoT6x
	 LBJj7GLHtQKZHEckFA34cTlFqqw5vBBFUdfVvJqxYEsBGN++/KYBXOYfUCx7WgpQr2jcQ
	 E0O4D6yEnjWTSOS7WMK2wKIlNgJ46bgsoI9dX1y290QJcMgkbHvMOUC+6ScvjCE4ryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EvlL6HjxNPMiMWbHmVD1pHmHOqoQBLaGnNovnevyNy0=;
	b=l8KOv6DF4/2FPnNTXp42b7w/scQBvMxCwz+vgXacO0mtSKDnUSs0bmwnxtZhrGE0kEY2
	 0i/kZk6EhKFKrBNriCsngFwecDUgUMN1Nc8pyPc6xzvU+BvAvbqOnLcJWNCC3o0SsJcRa
	 WkGTiQh8J5+a44DoCr7U307iYKmPzGHi+xxF6vvKzGkWGlUFSARz27tDtXIQU8M8RDXU5
	 VHL4QRlT4wmkX26m+//FUxIUJCWVlsYySHtpCQLwCilYf+u+AIqGS/b2lRUFcahs3khSH
	 LQLWmpezUZj7e5v1b7PFdMPsfsx4A3RbH8Y90jMxZ14igzMxWVeBuADNHdN1d8j8BWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MifN1hpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EBB606A33E
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MifN1hpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101141F00A13;
	Mon,  7 Dec 2026 14:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654021;
	bh=EvlL6HjxNPMiMWbHmVD1pHmHOqoQBLaGnNovnevyNy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MifN1hpSbvErYNy7OSLetsifrrYlMg6IJiQJfdEP+XUhIRNbdvIxm2mlCYKik01LZ
	 BMBdk3aRzcPB6P+H4U12m7srrGCcKktfMibAEDrFLC/OuASyuSBQNb+v82YfOy/2kq
	 55nArMMwdvRU6lQwC8U81DH+pwZjkQILIFfnLeI5NdBAibB1/JXZlmVdzY2F9qsRoW
	 Na7BuK7rYvY4RbqPfVgWBUJW0gKpbi5JWxn4r6hxW3LReyU8zqrJAGCrJx2pBVTd7+
	 pMd1L4zWaGP23TnUw4BW0GjIi7Ng4yuLsDfogibHWaFycys09z/+hH9dovfCfaXdxR
	 i2/4TM9TvJERQ==
Message-ID: <sashiko-outbox-254251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207-arizona-jack-remove-v2-1-1b6e02205b07@gmail.com>
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-1-1b6e02205b07@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:33:40 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: arizona-jack: premature HPDET IRQ free allows second
  HPDET PM ref
- [Medium] ASoC: arizona-jack: unacked HPDET IRQ in
  arizona_jack_disable_jack_detect()
--

commit d4f18a9e9c5c79c4a5bdea42d89d2a3ae3e4928c
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detect=
ion

This patch waits for an in-flight headphone impedance measurement and
undoes its setup in arizona_jack_disable_jack_detect(), then resets the
jack detection state so later re-enable starts clean.

> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-j=
ack.c
> index 6f2286eb7cbe1..b06202a413a55 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1416,6 +1416,20 @@ static int arizona_jack_disable_jack_detect(struct=
 arizona_priv *info)
>  	cancel_delayed_work_sync(&info->micd_detect_work);
>  	cancel_delayed_work_sync(&info->micd_timeout_work);
> =20
> +	/*
> +	 * A headphone measurement can't be aborted, and the HPDET IRQ that
> +	 * would finish it is gone now. Wait for it and undo its setup here.
> +	 */
> +	if (info->hpdet_active) {
> +		arizona_hpdet_wait(info);
> +		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
> +				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
> +				   ARIZONA_HP_POLL, 0);
> +		arizona_extcon_hp_clamp(info, false);
> +		pm_runtime_put_autosuspend(arizona->dev);
> +		info->hpdet_active =3D false;
> +	}
> +

[Severity: Medium]
Can this still leak a runtime PM reference on arizona->dev if a second
measurement starts while arizona_jack_disable_jack_detect() is freeing
IRQs?

ARIZONA_IRQ_HPDET is freed first, before freeing ARIZONA_IRQ_MICDET and
the jack-detect IRQs or cancelling the delayed works.  If a measurement is
already active (holding one PM reference), jack removal and reinsertion
can run before the remaining IRQs are freed:

CPU0                                CPU1
arizona_jack_disable_jack_detect()
  arizona_free_irq(..., HPDET)
                                    arizona_jackdet() (removal)
                                      info->hpdet_done =3D false
                                      arizona_hpdet_wait()
                                    arizona_jackdet() (reinsert)
                                      arizona_start_mic()
                                    arizona_micdet()
                                      ...
                                      arizona_identify_headphone()
                                        pm_runtime_get_sync() <-- 2nd ref
                                        info->hpdet_active =3D true
  arizona_free_irq(..., MICDET)
  ...
  if (info->hpdet_active)
    pm_runtime_put_autosuspend()  <-- only one put; PM ref leaked

Because arizona_identify_headphone() only checks info->hpdet_done and not
info->hpdet_active, it takes a second runtime PM reference while the first
is still held.  The single pm_runtime_put_autosuspend() here then leaves
one reference leaked, preventing arizona->dev from runtime-suspending.

Freeing ARIZONA_IRQ_HPDET after the other IRQs and delayed works, and
checking info->hpdet_active in arizona_identify_headphone(), would close
this window.

[Severity: Medium]
Does waiting for HPDET after freeing ARIZONA_IRQ_HPDET leave
ARIZONA_HPDET_EINT1 latched in ARIZONA_INTERRUPT_STATUS_3?

When arizona_hpdet_wait() sees the measurement finish while the IRQ is
masked, hardware latches ARIZONA_HPDET_EINT1.  None of the Arizona
regmap_irq_chip descriptors set init_ack_masked or clear_on_unmask, so
regmap-irq never clears it.

If jack detection is re-enabled before the codec fully powers off,
requesting ARIZONA_IRQ_HPDET unmasks that stale status bit and immediately
fires arizona_hpdet_irq(), logging a spurious HPDET IRQ warning.

Worse, because ARIZONA_IRQ_MICDET is requested and dispatched before
ARIZONA_IRQ_HPDET, a new measurement started by MICDET can set
info->hpdet_active before the stale interrupt runs, causing
arizona_hpdet_irq() to tear down the in-flight measurement early.

Writing ARIZONA_HPDET_EINT1 to ARIZONA_INTERRUPT_STATUS_3 after
arizona_hpdet_wait() would clear the latched status bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-arizona-ja=
ck-remove-v2-0-1b6e02205b07@gmail.com?part=3D1
