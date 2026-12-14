Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273656;
	b=0yACNh0MrWISn1UwjgKfDU12G+93rkkzuHDotDCGu9pkNdyPFMCE19YOoBphWH3G78Ix
	 86Kc8nCHp15MT/zzVnR3GhFEth0aj2hti6KFLOV9qY29rWaXBZI3KgS6VSeChlzJC+NsV
	 dgQPd+izKiaeReyiRmojfYu+dtqbI5jARrtWM/ggQ+ideZxhnmkNlG19yVij1U6B0njCy
	 gtJ3iABjcBjQbzTgiB9RFAY2FT5XNUi3r9z57sfWdoxTkCcRl9Wqgkdge9qjmJrTi7Bq6
	 FErjeh3x/zrXfeTVFB3ndHHfACsvAFOvs72lV1uTd9GhwbYcvprUDqQYc7JfHQnkVeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ckAukCMNn/jmssYu38A1Deynv7SjDBYJaqmxIDkFapw=;
	b=NQa/lDlQqYU85/QSfm+izU3Y4rqjxMbMQMBjxDFhg04KzY8PCnAcoHsKh0F9EI20SAtU
	 yL3ifJUjAHQr5LUeEAm3/VBcRyzfCqsT0Ypg8qgE3fB00cSseQU/4CgAH8jgNTw3XJxQS
	 EJa41r06/3CXNWVuk8X0UlCKtvViK6PqripWobJBIlsJxJSG3abySJ2aCR/fLa0Km55BM
	 bFq0dx5ZackZJf57FG4kg0IYovXw/nMIJ2CTVICdwlt4JPTrw9m3uGeHwbB3mM5UcJyL8
	 4fWpcLRz6bv7hFrmGo7IS5ipMqYcFNvQ5bqMPe5U/Uf+zXpt3lmUnfpSOTvksfL9L9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLmwWgsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28360606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLmwWgsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A529D1F00936;
	Mon, 14 Dec 2026 18:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273655;
	bh=ckAukCMNn/jmssYu38A1Deynv7SjDBYJaqmxIDkFapw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FLmwWgsMXKXokynvotCBuntklFjEYBryBMcd03u1dWl61OKR0dERyH4QW6Tt2qWSE
	 axzULKPK8/nuaK2yt9iFHKRHCkJ6rnVAGg+eUZkzenapl0Y/0biWpeFMTPW7ycU10c
	 XAgthR/31hd8c7FJDdVawcjl3gOXKBM6hOjHDsPT+oNpJyNMFsxqcbTJLLquWnpeN7
	 cCgR7/YheNbIXNx4R5/1y3TIFGkKjyehnb6KtYmED046Fa5PUtVOOXE+w68C9N+iVk
	 ITEj5rXYch/tI+dWg+/ypPgPA+Vo9HcSOYpCatrayJVjbRv3nMrHT6O62C/Ka0sfca
	 fIM/zKUMjKjQA==
Message-ID: <sashiko-outbox-269273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/13] ALSA: jockey3: Add driver documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-14-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-14-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:40:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: jockey3: outdated s390 CONFIG_PCI requirement in
  jockey3.rst
- [Low] ALSA: jockey3: reference codec KUnit command fails on default
  UML arch
--

commit 2ec787b976d0f3668899db8b903998f493628598
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add driver documentation

This commit adds Documentation/sound/cards/jockey3.rst, links it from
Documentation/sound/cards/index.rst and MAINTAINERS, and references it
from the channel map comment in sound/usb/jockey3/jockey3.c.

> diff --git a/Documentation/sound/cards/jockey3.rst b/Documentation/sound/=
cards/jockey3.rst
> new file mode 100644
> index 0000000000000..6c04196c5290b
> --- /dev/null
> +++ b/Documentation/sound/cards/jockey3.rst

[ ... ]

> +s390 is worth a run as the only readily available big-endian target, and=
 needs
> +``--kconfig_add CONFIG_PCI=3Dy``: on s390 ``HAS_IOMEM`` is ``def_bool PC=
I``, so
> +without it there is no sound subsystem to build against.

[Severity: Low]
Is the CONFIG_PCI=3Dy workaround still needed on s390?

Commit b290b5bff850 ("s390/Kconfig: remove PCI dependency from HAS_IOMEM")
removed the s390 HAS_IOMEM override, so s390 now inherits HAS_IOMEM with
default y from lib/Kconfig. SOUND and USB_SUPPORT both depend on HAS_IOMEM
rather than PCI, so the s390 KUnit run does not need CONFIG_PCI=3Dy.

[ ... ]

> +Only one of the three codec variants is compiled into any given build, s=
o the
> +portable reference deserves a run of its own::
> +
> +    tools/testing/kunit/kunit.py run --kunitconfig=3Dsound/usb/jockey3 \
> +        --kconfig_add CONFIG_EXPERT=3Dy \
> +        --kconfig_add CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC=3Dy

[Severity: Low]
Does this command fail Kconfig resolution when run as written?

kunit.py defaults --arch to um, where arch/um/Kconfig enables NO_IOMEM by
default even with CONFIG_EXPERT=3Dy, so CONFIG_SOUND and CONFIG_USB_SUPPORT
in sound/usb/jockey3/.kunitconfig cannot be satisfied. Adding
--arch=3Dx86_64 or the UML VIRTIO/PCI options shown above lets it run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D13
