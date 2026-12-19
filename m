Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709692;
	b=Sg6Y8JkHpCiczPyGZm6IzSkwdAoR8JbpzU9OSKBESDwnsY7eyymevfmm2aQdi2pB0q89
	 9uzxxTZFgzgY4u3CYmKTj9tgPmP6fFd73oMAk+lkB3BjAAfYu35wFaXUpyRfBlmJueBwm
	 xD4SlkP3u23svIAbjjoO8Xd83g4+H0Xnp0z5MqAFPP+JWuEhSFzpQGMhfLNK1QzxaoAjQ
	 JAlh+sW0jRqw/aOR0URNzf1/0wm+Ra72EoZVinJ0YBqgt93PpcMpX3EinOmbZ20Zr2Won
	 rbdaZTCzKuWx1Q06NbZ0UEabONgpuTzS/mAuoazGUtwX1h6j0ZP6E3feJprFhpWXmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=egTftaWtB3UY791KvOMpQsVLHgMylXXSsfNBInpQ0NY=;
	b=zYd8NbF0IxN+/YfBM/8pFZwAkmwRD5fWIdoyJurwW3jSNqSiNMbO0fY4avHm/xJskVfo
	 MsHxWWPOZ5NB/shCAhj0gFUUZRbfq/HSBFnXfMVJugo86qrju5X8OEiuMBws+UpvIbDNQ
	 g9MtAvxxlcVPZ3wEGcu0wNp9rXES7NygjSyLqDh7EcKppwWA9CtgYkQTAMWTLOn6B53US
	 PTldl5FqrZAp8wC6EvwcK8hTJ+o0x9IvAGghKM9KhX7aA9W3sbvaWObnn+E4cq8PQasgs
	 j2qUeGnStDWFfj+T9abHVizzIBiluyYkmTveq7AwQTKo3wXA6LLFfyC+GGIQBNrbr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5YMlOl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BAE606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5YMlOl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A1F1F000D9;
	Sat, 19 Dec 2026 19:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797709691;
	bh=egTftaWtB3UY791KvOMpQsVLHgMylXXSsfNBInpQ0NY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5YMlOl7K3yjKRYHiv/Io2H8b7xzvPfKpzVPC4ABuoUFkYpSlpBHTOwhsKJ/CKVys
	 zvs+9KJfyA0cr6H64bXCDcbVvZeyAbSuhgPVjZk6CvcY+ieRdj1+pPjyes6f8s3PIQ
	 QNbOS2ioNpI0Hs0YuVfGXhowSNZFGdhShBseeWjBhGqqYI4fIbgZ4/UxdiIRS94Od9
	 xIOhIK9VMRbh8SZgfov8nUXuu/8sD117mUnfij3/X+cDmDbyzlu31XmFrhnlyjur9b
	 lRLSUXzsDb0FFwLKMm7r+4JDdPuakM/MLKzHdeE7hS66uKwzmCGQJNofTJ5LMv88gQ
	 yDyWkuQifbr4Q==
Message-ID: <sashiko-outbox-279802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ALSA: hda: intel: Bail out if the controller is
 inaccessible at probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Phineas Su" <pohaotw@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261219193631.15948-2-pohaotw@gmail.com>
References: <20261219193631.15948-1-pohaotw@gmail.com>
 <20261219193631.15948-2-pohaotw@gmail.com>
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
Date: Sat, 19 Dec 2026 19:48:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda: intel: GCAP check runs after capability parse and
  pci_set_master()
--

commit 665f61982c83af53724d4f67591a553c2424b718
Author: Phineas Su <pohaotw@gmail.com>

ALSA: hda: intel: Bail out if the controller is inaccessible at probe

This commit checks for GCAP reading 0xffff in azx_first_init() and
returns -ENODEV early when the HD-audio controller is inaccessible.

> diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
> index 1f754f04eea8d..556bcafd8d483 100644
> --- a/sound/hda/controllers/intel.c
> +++ b/sound/hda/controllers/intel.c
> @@ -1965,6 +1965,10 @@ static int azx_first_init(struct azx *chip)
> =20
>  	gcap =3D azx_readw(chip, GCAP);
>  	dev_dbg(card->dev, "chipset global capabilities =3D 0x%x\n", gcap);
> +	if (gcap =3D=3D 0xffff) {
> +		dev_err(card->dev, "controller inaccessible (GCAP =3D 0xffff)\n");
> +		return -ENODEV;
> +	}

[Severity: Medium]
Does checking GCAP here run too late for AZX_DRIVER_SKL controllers and
pci_set_master()?

Earlier in azx_first_init(), AZX_DRIVER_SKL devices call
snd_hdac_bus_parse_capabilities() before GCAP is read.  On an
inaccessible controller, it reads LLCH as 0xffff and immediately passes
that offset to _snd_hdac_chip_readl().

Because azx_probe() only requires a 0x200-byte BAR0 (and Intel HDA BAR0
is typically 0x4000), reading at offset 0xffff goes past the ioremap
mapping and can cause a page fault during probe.

In addition, pci_set_master() runs right before this check, so returning
-ENODEV here leaves PCI bus mastering enabled.

Moving the GCAP read and 0xffff check right after pcim_iomap_region()
and the bus->addr assignment avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219193631.1594=
8-1-pohaotw@gmail.com?part=3D1
