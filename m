Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507589;
	b=lj8nmhEMJYrgB7nts4GLHTq6sBiubSjV9Xujenzo0fZ71MoNQ2S/enqZLYyK9vuGaTlE
	 e+fGGjYm+w7x+utp79eyJ1qsp/xuZVG29L5E/COwL9BOY5FPorYwmQwYpMB+Zx0sICIzj
	 qZNMYP8aMCCPQk7DdhbrBcGOnM+AbP4etBeAsfry5C8pSa74CG/lryO/hx9QvXYIN2p1y
	 NxwfuYKBDSqfz7iVF1LJHqN0EvjYetB46KiVOU+/Y8WilVDzNYyD6z36ULQ+CRPxfhYfV
	 KHAjOnJBr4cINzUHing2Ll/TwIVAq/9KNzMJIyTXLi2Zn1gE4LnWyddKrvdv+w/Cddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KBmu+MOi5rkSuQeUgoABC7FcSUOzNy7EfMwrkb5ST1k=;
	b=Ym66nnzjzKR1fk21ID9aIqhoWGI1of05FZRZ3O6EEDYlHuJcAsYcMD1tYsRv2NNZCUZH
	 hVnnqDXBWAFO7ifiIbJ8nNWjDv/0kTcaY+aFjm+G3JpbO4rj5ikxxH/10zieA1aPh/oXi
	 3kryxPYuH8moTPvLNHg5nmOgFHkLs1MPCHCyFOp9fKSQrK9bH8AZ4qdkSS/gM0SijZnzE
	 hJiZphmBBhwtM0o1DjfZ2p4sK2bV7rEKlglafoMsitR4Xu6+EJh2NXRI67Orn/vkL2R+L
	 3yxhoScU24S1v8mQ8Ab6/Xeu2NPo2URPiKGYh6Rp3nbrwZ/tGxJACH8BXqxUUdCGjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMtyTO0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CDD606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 21:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMtyTO0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8D81F0092B;
	Sat,  5 Dec 2026 21:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507589;
	bh=KBmu+MOi5rkSuQeUgoABC7FcSUOzNy7EfMwrkb5ST1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMtyTO0ZhTtyckZT8Yl8jW1GVW+I4xySM9B1fO7Yh4LEroAjRKgA0BzjgsSxBBMxv
	 2l/1IGJn3KlDr6bggv9Cm00MuGW40gL56QOhbueCaaM4kV6q4daLREEvr4cdKvyZ6Z
	 R+tr45t97N3g9aFOZuM82K2LZfa+GoJVAa04YLT3NDPlX5mGGl+yja6f+GYkzLc1fL
	 nX3PoB+VJUTOa/pTQJ310vFd1pVoxsjujbZ8rfYswPbe8BpPxQhpLVaBoBpp6JO28y
	 ZiH7e8vuZH5zeJlOgyI3SzQgvTKOqWQmk/x2pN74OG+nlDNHSOGWKr06KKGJhjMfMb
	 4O3dDeTLGvRtQ==
Message-ID: <sashiko-outbox-251930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ALSA: hda/realtek: Honor no_shutup_pins in
 alc225_shutup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hsinyi Chien" <suzu1dev@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261205213840.62481-2-suzu1dev@gmail.com>
References: <20261205213840.62481-1-suzu1dev@gmail.com>
 <20261205213840.62481-2-suzu1dev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 21:53:08 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: hda/realtek: missing Fixes trailer for alc225_shutup()
  no_shutup_pins
--

commit 0a0853f2c09e04f93a99b33ccf24a99357c64345
Author: Hsinyi Chien <suzu1dev@gmail.com>

> ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
>
> alc282_shutup(), alc283_shutup(), alc256_shutup() and
> alc_default_shutup() do not clear the headphone pin control when
> spec->no_shutup_pins is set. alc225_shutup() clears it
> unconditionally, so on the codecs that use alc225_shutup() the flag
> only skips the later alc_shutup_pins() call.
>
> Skip the pin control write in alc225_shutup() too when the flag is
> set. The 3k pull-low toggle, the headphone amp mute and the EAPD
> change stay as they are.
>
> This changes runtime suspend and shutdown on every machine that
> already sets no_shutup_pins and has a codec that uses
> alc225_shutup(), for example through alc_fixup_thinkpad_acpi(). The
> headphone pin control is no longer cleared there. Only the ASUS
> GU605CX was tested, with the fixup from the next patch.
>
> This patch and its changelog were drafted with an LLM coding
> assistant (Anthropic Claude).
>
> Signed-off-by: Hsinyi Chien <suzu1dev@gmail.com>

[Severity: Low]
This fixes an omission from the commit that introduced spec->no_shutup_pins
and guarded the other shutup callbacks, leaving the headphone pin control
writes in alc225_shutup() unguarded.  Should this include:

  Fixes: c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell Prec=
ision 5820 headphone")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205213840.6248=
1-1-suzu1dev@gmail.com?part=3D1
