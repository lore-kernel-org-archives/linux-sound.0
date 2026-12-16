Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429826;
	b=ulh9gjYHhkZSRQuxMVQhTSfNeQfG9zJXCkeLFQuwRBkxwdaGoYKqbIHbn7O9K7lfMfk4
	 uwT2SkU6bAJ7941eauQeMsj9IJLBoa0dgZvxlYUenWASNIfoxm0x8mLAwkBOCHROu+Cu8
	 uTFK1S+jmNtRtnWpFqOHPBO7JENd3R7HdN8ZNAZJkbpuCnNEIqnPNqRljjoNzeXHQ75QM
	 NgiST4+w/ojDz1VPKS7c2ygvqCwYs3sAcyEguI9BJx1xiVzSMB8NLhfjITKpJdX1kDk/r
	 I6jCl947hpkA0aZwx3f3CZovvd2Bk3fs98I2OoFtswI4b5pQEwUkB8iJoPOsEOnVwxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RwnhlSVk+IPaMR9z4F0n6zLWyaj11AaQ7OjG8n4vFns=;
	b=hn3t3dN6+IxY18M6ApeYKsBqHZWaPp2IBInsRpa9ZsGSdhuUcXQMjp8leL2sVuHsYSn2
	 2YsCkYajUksczUedkNPO2WXYKFR1XfZDGMTXUzjqV9rmp7kXxS9bLl0noQ4hHy5HkOOoO
	 ECZr46tnCbFjiiuPg79q/SkACba6DJaWjjynVB0qRUHR3LP4/uYZEnnRwiJakyjEff4PJ
	 yfrDRH/4A0xJEtSTT7sAYQ5evPVEM7Ov75O+8qouf5pEHNOyl158nJllxcp/V1EvIYrIl
	 I/B1cJfzqh16Nn87oH9c68mVLN1Lx5bVPK5oPV5B8Z9/+1Vw/XP/lMEpvlZkXQ2jKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXWh8Bv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF94606A327
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXWh8Bv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865C41F01562;
	Wed, 16 Dec 2026 14:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429825;
	bh=RwnhlSVk+IPaMR9z4F0n6zLWyaj11AaQ7OjG8n4vFns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bXWh8Bv7Z8Pid592XuBNJZ0E1h85dBHhsTxn3UAzq5SXfk8pPdlNmjQ6bp/ogANci
	 w5XnjvGJLBRorvifPjetlwaoGlHsUHJIzaH+DTI5Qa4Zeh10eUOrqzBxXsJR9XjN1H
	 PAiZk695ZV0tMNz3H0FAwhyzZ3CAfrCpmTWCuMbLe8g1cQSG6CpIf9Gi6wvHc0ZWAK
	 M69O0KhrTgVfrYxV0r2hKn3XJSgmAF3Q70INKLn8L4v6Q1iMM0Li8F7+5dJTFHq9YG
	 ChmOcbmNGmU4Ueo/n/rNK5rTFpVn7yXZBzpL4DDtpQUr4EqIHDCTE3YdutL4+9G+AQ
	 LF0I4obwrP2kQ==
Message-ID: <sashiko-outbox-273149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: ice1724: Run chip_exit before managed card
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <URYHcr5zxZEe28ufsCJUzi8k5h_YcuVOt5J5lavlIpBouCemML4CwFdWS7MJQyHwxN-WFyi-wuE2mQWjCBj2-rw9LGBClAQv-2wcihblXdw=@proton.me>
References: <URYHcr5zxZEe28ufsCJUzi8k5h_YcuVOt5J5lavlIpBouCemML4CwFdWS7MJQyHwxN-WFyi-wuE2mQWjCBj2-rw9LGBClAQv-2wcihblXdw=@proton.me>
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
Date: Wed, 16 Dec 2026 14:03:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: ice1724: snd_card_free() runs before chip_exit() on
  device removal
- [Medium] ALSA: ice1724: probe errors free PCI/IRQ before
  snd_vt1724_free()
--

commit 67ce90514631c31f5c305addc6eec56df082ad46
Author: Minwoo Choi <binast.c@proton.me>

ALSA: ice1724: Run chip_exit before managed card teardown

This commit registers card_info->chip_exit() as a device-managed action aft=
er
chip_init() and drops the __free(snd_card_free) scope cleanup in
snd_vt1724_probe().

> diff --git a/sound/pci/ice1712/ice1724.c b/sound/pci/ice1712/ice1724.c
> index d4ed7050c533a..79b62d83982c7 100644
> --- a/sound/pci/ice1712/ice1724.c
> +++ b/sound/pci/ice1712/ice1724.c

[ ... ]

> @@ -2525,7 +2531,7 @@ static int snd_vt1724_probe(struct pci_dev *pci,
>  			    const struct pci_device_id *pci_id)
>  {
>  	static int dev;
> -	struct snd_card *card __free(snd_card_free) =3D NULL;
> +	struct snd_card *card;
>  	struct snd_ice1712 *ice;
>  	int pcm_dev =3D 0, err;
>  	const struct snd_ice1712_card_info *c;

[Severity: Medium]
Does removing __free(snd_card_free) cause probe errors before
snd_card_register() to run snd_vt1724_free() after PCI and IRQ teardown?

Without the scope cleanup, an error after snd_vt1724_create() unwinds devres
in reverse order: free_irq() runs while interrupts are still unmasked,
pcim_request_all_regions() releases the I/O regions, and pcim_enable_device=
()
disables the PCI device before __snd_card_release() invokes snd_card_free().

snd_vt1724_free() then writes to released I/O ports on a disabled device via
outb(), and snd_card_disconnect() calls synchronize_irq() after free_irq().

[ ... ]

> @@ -2562,6 +2568,12 @@ static int snd_vt1724_probe(struct pci_dev *pci,
>  			err =3D c->chip_init(ice);
>  			if (err < 0)
>  				return err;
> +			if (c->chip_exit) {
> +				err =3D devm_add_action_or_reset(&pci->dev,
> +						       snd_vt1724_chip_exit, ice);
> +				if (err)
> +					return err;
> +			}
>  		}
>  	}

[Severity: High]
Does snd_card_free() still run before snd_vt1724_chip_exit() on device
removal?

Because card was created with snd_devm_card_new(), snd_card_register()
appends trigger_card_free() to the same devres list after this
devm_add_action_or_reset() call.  On device removal, devres teardown runs
trigger_card_free() and completes snd_card_free() before psc724_exit().

While snd_ctl_dev_free() frees kcontrols before calling
xa_destroy(&card->ctl_hash), spec->hp_work can still fire and look up a
freed kcontrol without holding card->controls_rwsem:

CPU0                                    kworker
trigger_card_free()
  snd_card_free()
    snd_ctl_dev_free()
      __snd_ctl_remove() -> kfree(kctl)
                                        psc724_update_hp_jack_state()
                                          psc724_set_jack_state()
                                            snd_ctl_find_id_mixer()
                                              xa_load(&card->ctl_hash)
                                              elem_id_matches(kctl, id)
                                                <-- use-after-free
      xa_destroy(&card->ctl_hash)
    snd_vt1724_free()
snd_vt1724_chip_exit()
  psc724_exit()
    cancel_delayed_work_sync(&hp_work)

hp_work can also continue doing GPIO and WM8776 I2C accesses during and
after snd_vt1724_free().  Moving devm_add_action_or_reset() after
snd_card_register() is not enough on its own, since userspace could still
re-arm hp_work via psc724_ctl_put() before snd_card_disconnect() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/URYHcr5zxZEe28ufsCJ=
Uzi8k5h_YcuVOt5J5lavlIpBouCemML4CwFdWS7MJQyHwxN-WFyi-wuE2mQWjCBj2-rw9LGBClA=
Qv-2wcihblXdw=3D@proton.me?part=3D1
