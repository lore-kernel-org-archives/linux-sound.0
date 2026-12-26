Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307498;
	b=Q3oAwBKXfznpan2fWlQbZZJ7xMhoFuJVW8ubLNKbj2no1lhwTbAMWKC316oWv4yk4VWb
	 Z+B+pQLlkwO3YrNdoziDSYKrhdqTQNTnkPqucj7vqcig+o6AZtfDnVWhz5WJuNRmgVmLw
	 UZKEHu5uAMjxJ4mahHz0LYuW/DpaQ56wBa3fZkmp4vJDQwmDW04Ymw+TUt9fS+EN3GFgk
	 TIwgF6tzDE4zGAgEteJ3ULNJvZvRLrJN68gwgE+19HbrUnNrBE9KSP61UTsNcwjyFWhUH
	 ptDgLNrWOyh9/bj8AKpblbXoKp9Xt1ctb6wi2fWEukDfIBXN8qa3xWLdhf1GGHblweA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
	b=N3QRJvAie/D1kOJCRbHjm7m9vV9rNlgsbN6k8U71lPwpQ6xHRR/oZPt0ooOuWQpi7HRd
	 1sEpU1D+iyghCqGD7MX+t/Q0xIasM3jOyzrd5a/4YIw+gIMClKtk4Xan0xayaSu1iVfK7
	 mN9hvFN1SlilvOye2itVTbitf0E0wsgyyiVEza8tIYp8onkyNZjurzagUlRP/4UkckQrp
	 MsTywRRH1MZZdG+EBiB9nKqbetRGhAlTM1vlVa3I38k6BJUBMuVsy2310RoiLAGuvvPeF
	 l6iJ3+a0ebfvOcBIvLOJnShGnPK5P/uGB6TjR1UNY7SGGQPo1jJABt90Ddcizgq2D0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA211606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA211606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f037541aefso1213435e0c.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798307497; cv=none;
        d=google.com; s=arc-20260327;
        b=NDSln3aDIeedtVMu17MPSOT1LpO8w0fV+3lP1JV5Yg+XEVy++aeL2ElPo5sallUu9a
         fs4s9x8SFWHWqGV8+QCtFubVZ/T1yAQYXHvO4ukjw7RWpFATIp+dHIqBcyQanqtorS4Q
         eRgUyyeu8Uz03jXRMgNEEZ4i2kAUcsBogbueeSbCOSKXkMoZOG2j2WPzngEqw346nw5I
         cJG+SR/8aGtfqTdXLSjvohfqyDdqn60QWU4FcpkZN0l1XrDd49D48Kn6vtRdFbH6TCXk
         bHBd9HyvF2k4MXMkiqP6facUYNIaf9HyLwuuYXHvyBe3gs0LQ4MrHxtTm92fZpubWR9S
         l+OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        fh=0IEaCgWeX2UxKWJ6wE8x835VZsFv8jGAm0k3Jod5WcU=;
        b=l8TZ/e9R61JoDcI5wPlvChXcvIXhATCcr/gMctVdshu46rowKCsyfEonzIh/pZR4Nn
         qxnGRTYldyz+cAM4JFS6sr2NqZKD7CQaibSsMFiUGadDqSKgnANg5Qclf3+62zIDvanK
         dl6EXzc92j1octEfHtRimEoRT9SQatyYivFtFp4SqrI2woP4W75WD3qoEsLgB+bOjdFU
         f+zNc9sQHGswFNaaLI8Jijuwy4e3FpiPU2mQrbjJUMuOGpC//HGpjKXrz0fg5E55nkZe
         jeC5+nzCKGor2Hhe94CKUKZDW63TJ5pl6E8fMcXUvGI7V6s+p6QjZ3bbm4bZ+9VxRZvZ
         5S0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307497; x=1798912297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=lEBNlSUmEBTWHKe4mgPpTpb2H6Q0X+7tYpy4pqYPrigfE2gYvQ7iv7b8vF8afUGIgQ
         D/xnJkU287crkTE8SmkPa/1F/aNDpiRa9YmY2v5RrXkVFu3baVqeUBlNeixGzVngk+2M
         Tfqpg/SMtfRuDpiVswG2idKDEmRXg+q4zlNumCwF0cQSvEqCTm23AaSftW4CeFNhGZ4J
         drWFWwuMHDdPTX+FyOnxlH45nHuQsBrfuQD3ahNd4DkZVpfQtKR7IrCjGIJVLRVwHGwe
         NCekimW99P0yyOzeh5L8labWmBJVcIA7Soq3k8Zr7F1KFOT1EvOWopPnPu94hbuTzlxH
         +lGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307497; x=1798912297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=Z6p6y987Kr/HCUTEM5P95hR/uPTI2B7PY5Tk96Cr72fpwnl6i13OJBD165risgTXqx
         WSlhRoyIfRiOCpXsi4MdPpyghpv8kSYDGCaZF6ysNBTr+WiUc9PIv7NqkNrcz9CE9umV
         ZrJYWC8o0T5gckSscyu7qVtKn/GD0MF168CMTXNuSE1S2ZEEmYCDjhW6yW6M/8yp+JJe
         96kcGkKh+mGxhnxT5vNlV0fGIPfXeTNcKPlFBDo5t9+BsjRcjBsrqOOJzypet9XaVhxv
         kPtynYeL7MgRuz/foqPsrHbx+IC5tjFY/C4MckZuByYszqgTRmuQjq1GNjD11Z/IdXWM
         gUWQ==
X-Gm-Message-State: AB4q+uHniUsM0nBdKZf3RVKf85yZ+gvltph1tZEvstezltT7lGVWBvoF
	nRCD+obFkNCh84rA+bSkQp39U1rgezvaPeCpKtC0oGOpVpa6gar0Rd9uoZZWjeLk7NRf82S7G5q
	QBT7R2QZ0+jV4cKtsh2qxVy83s1ZRsPY=
X-Gm-Gg: AZFdTZepklD6szU2RSuK7aOYpNJfjtAybX7ajfBU2+kfluGhoZYKrAND3W+7ztbmCLk
	E7RM/aARPywJRN4kkssypy/ZQBhlXj/IgDBpSSdGWXSscusjHivgluVHoqPvYQHsKIv7bqmbr4Q
	G3eleldQ/OUAaO6Bo2Ovtq+ndl3qcutQOS5CXQ8gHwgjXI//M6f3D+3bV6ss+a0Qc1H3kSIp4GB
	slHVMVXJLqYzgJ8MffzZLvwlsb/L43pZwUP6kpTqpC+Q/ypGL4Ukm81SwP2hWoM7laDfCwRDYzH
	nFWUeAYsJziBZ9gwbrfXzrqbZJfv7e3+bPHpWx3ldcAQH4WQ3PWQ5rxI1f4QKvAwvZFWT2hM5zh
	G3XqNyIOXhMRZx8zi89OW6fjWkFNhQJqv43H+/P0lRweFc8qy5lnaXZ5ZTXqPmCYX7e6XlOEUMf
	3DHGZWHqd8BDw0OG/Kl1AmxDiQZC4LwnPjClCn
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id
 71dfb90a1353d-5f1f4b88ad3mr4057414e0c.11.1798307496571; Sat, 26 Dec 2026
 09:51:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 17:51:36 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com> <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
Date: Sat, 26 Dec 2026 17:51:36 +0000
X-Gm-Features: Aa3M54ol-cRQuH3sNnTNwJk0e_htsUYhao4sBr4mPKfF8v8jckpCuoFZ_h3TSaU
Message-ID: <CAO7O_xi+73T=1uVwhvQrt7TARAqL10sfFWXdBx11cmE0aU0dbw@mail.gmail.com>
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Yes, I think a shared DAPM guard would be useful beyond RT5677.
For example, adau17x1_setup_firmware() takes the DAPM mutex and
uses a common unlock label for several error paths. A scoped guard
would let those paths return directly.

Both RT5677 users pass a struct snd_soc_dapm_context * and use the
runtime locking subclass. A shared guard for that case could wrap
snd_soc_dapm_mutex_lock() and snd_soc_dapm_mutex_unlock() to
preserve the existing lockdep annotation. It would not cover callers
that need the root subclass.

I'd keep the guard local in this series and propose the shared
helper separately with a second codec user, so the common API and
its callers can be reviewed together. Would that approach make
sense to you?

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 18:20:12 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
> > +	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))
>
> =E2=80=A6
>
> Can a similar macro call become helpful for further software components?
> https://elixir.bootlin.com/linux/v7.4/A/ident/snd_soc_dapm_mutex_lock
>
> Regards,
> Markus
