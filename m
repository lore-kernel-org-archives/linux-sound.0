Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395335;
	b=GVCbpOQ+nTVXatqjZgB0hRvTT+Z0JC16m9OjQnJhinhnnElJGPAMZDvNpjtcnpqsg3NJ
	 ezIWiGBs4oohxxJ0EKGu0L4Lbe6VCHdAjXYypSOWaBOY5B74Tqr7XmlCtTUbyiLhz8hgT
	 jB4VxE79T6fSV2ruBpszfi6T82EjXJGuy9VHjL/A5pxGnRSeuIoqZX20px4FfREuHZ0jH
	 QhMP34JCn7XoFMLWFSC10QR4M93C2C/7wZGbUW47wZDZKutbjkiPW06bw8sWyjj4Z4XIZ
	 AcYMBzpeL3HyKxP85CeTIZ6ZrvDTEOFq87bK6+Ft0djp3j+dWx+M1UDuEP35RLY0dOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zXMch5XaAC3qYnASzcelVPVuFVBcTbAgJeTcF+ay0t4=;
	b=yhGyvlPO3L57BloX+atYukHOXloNF0SuDCJrLSxYuRZYe2+qe0DontKvadLPKkxZAQel
	 NmuKVAOOM+XvpRTbS/RAwqnisR5ENZIXPjfLFmCQe69TCBVEvVK9ixxkhkjkQ2u4LG6Z4
	 3xcm15d4NjPRObq9Ik28jaahoBTnmqYTvFfC1BAFQB3Wh+OK5TjaFruLT/Q+83EQFXlqN
	 4kDh7Xs3D4OGQe+ZUtd5DFButqFjsbJeKwD6Ze78HsEU2jZuSYPydx3pLmWSgQq0vaohK
	 UWGo8TO0cFMpduRKWr46xbu2AXQiLommLTjYx05EGh7V8Rm8fLiCfdthklNlZfntEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGk30HFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B062606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGk30HFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE751F00936;
	Wed, 16 Dec 2026 04:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395334;
	bh=zXMch5XaAC3qYnASzcelVPVuFVBcTbAgJeTcF+ay0t4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YGk30HFsEY4qAcErL1fDpIwIrH1pFXPUZc5x4/ZE+j37a46d8hSj/VHEae6GP1+uO
	 AQ26Yqgaan+zBbF63fW87mlzGCoGgyl1E+8pKQxwFAYgVzrc94pU9R4sySlZ9LogN9
	 EOP7KEVn/CCgnMUDb5Xou/qV/YTABmuyOnfRa0u2h4xsT3jwGsqjrQu0AKTJRjpqlb
	 q9E6fAj0RkH1RG80JBaG6exzBe0ReraeL5daGv+BO0kQ1MlB3HlU+hkR+a5Vv6z6PL
	 k29MSo0XYrgQJf7IUbFY4ZSp9KlWAC/jVzpRDJclQaAAX1TAK1Hq6LmcesbQ5G0Y9i
	 J/SrDmOkntCDg==
Message-ID: <sashiko-outbox-272066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/26] ASoC: soc-card: add soc_card_to_dev()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87mrq5zwik.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87mrq5zwik.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:28:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: commit message misnames snd_soc_card_to_dev()
--

commit 10ca5966e2002d65785402e7b0d26b9013028b32
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

> ASoC: soc-card: add soc_card_to_dev()
>
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
>
> This patch adds soc_card_to_dev() to get card->dev.
>
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

[Severity: Low]
Should both the subject and body refer to snd_soc_card_to_dev() instead of
soc_card_to_dev()?  The patch declares and exports snd_soc_card_to_dev(), so
git log searches for the real symbol name will miss this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D6
