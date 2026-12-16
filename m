Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391273;
	b=XGu1WMELnd39ccM/KbvAElUblmPWMVsCu0IiT5ldV9Z3L6o40q1Ui8kRaJD97GluBBsC
	 eoezk7crVpyQUNrr09NBuG/g8r5gvy/uEe+zQh7R9kv53rQj4P/vwr7GhlgaAQyz/8BC2
	 Co26tCqkoX6eqe+pxIPfoqMjaACyesHttfXEMLtlx2JXHIV9HD7tADWnH3WcWccneimdQ
	 ltBZsB80+y0Tphi1z4Ka45DJylCJbawadW4plnMz0OidayFz/dFknbYUcJ7oIGxYxbiOQ
	 OFoiHCk5iYFsYaxWTXVxkekAYTaXwHhvwSrfgSY+z+1udoW0sSBhkr+DOBsEjnBs5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1/8LeMShL5kv2XEQWEmaoubH2rY8c+pizgjqbTXiDmk=;
	b=bUw0KTj8E3i7qtvz5edXnog2v6a1q7Htd3quk694SM/Q+uHLWva/pp3iv+7Sz9yCpehB
	 XUZtMW/fjYDvSZuJ6NNvR34cnzcv6Vryjl19ZoV2zYk+MF5tXZJwEFF0fiPuExYyehEm7
	 wwgcq+eaCegaSnpg4iFd8SVzaAFciftZEUyZYdRGw2bMkAbHGXR4RsWXA2vl0gCypoSfy
	 f+34IJqhkOleA0qb0gePtSwvXtFphIK323Fm6W1a2agn212mkm46I8NXxZBxhZa3xDfo8
	 EKW8mbvOUHX59tjvgGgVhUQnVrjHyK86bmeEIvk+RGEzCrkMip594hU8SIhazaT74+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9CZ9GbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA62606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9CZ9GbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A51431F00936;
	Wed, 16 Dec 2026 03:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391273;
	bh=1/8LeMShL5kv2XEQWEmaoubH2rY8c+pizgjqbTXiDmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9CZ9GbIoWGZCtfzQZkRN5YCEJ4j5F0dwjVMbtHxaU9CKMMHaS8ZFzMTzIzLAZ3Ln
	 uIDyH6WvQBIVyjNwdD4yGIePuqdmYYgAFXidhoLnewu9drsi5KIniTksK6Km75GMmO
	 HA8MKoRAzGY3uksBR4g/MiyDGgaZJdnIq8VHczbZjmN7ico8jHU8hSFCQD3PqSRi5l
	 lJIqw2btGi1+2Dxifd3jWsf3z5vq+/l210AoKkAnUxKfAzSV0x56Ag1NC2pSkRGjyb
	 PhApqWc96dP61DORKgAYrf2GxNK1FYvbs72FgO2JTYD1DzMOdvDVIgG3h+eZLx7fL4
	 PYqTLl8E4tLIQ==
Message-ID: <sashiko-outbox-271950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/13] ALSA: jockey3: Add optimized codec variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-7-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-7-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:21:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: unused pr_fmt macro definition in jockey3.c
--

commit 56c304aa22cd442bf58bee5fa9a308d65d615e41
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add optimized codec variants

This commit adds 64-bit and 32-bit word-at-a-time implementations of the
Ploytec encoder and decoder, makes them the default over the portable
reference codec, and adds capture frame prefetching and a KUnit build-varia=
nt
check.

> diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
> index 49eac7c10a16b..a1a83a1ceb24e 100644
> --- a/sound/usb/jockey3/jockey3.c
> +++ b/sound/usb/jockey3/jockey3.c
> @@ -5,6 +5,8 @@
>   *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
>   */
> =20
> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> +
>  #include <linux/types.h>
>  #include <linux/atomic.h>
>  #include <linux/module.h>

[Severity: Low]
Is this pr_fmt definition used anywhere in jockey3.c?  All logging in the
file, including the new dev_dbg() call in jockey3_initialize(), uses dev_*()
helpers rather than pr_*() or printk(), so this macro looks unused and can
be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D6
