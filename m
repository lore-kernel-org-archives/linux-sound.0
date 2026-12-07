Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665403;
	b=LUL7GrapVrnJeAReRkdT+UTaBpjAtyA5yMumpcvv2zTcCFAionoT1j7hOeLRf08PNzlF
	 Ce4Uiq4Sk1ir8RwwYLCODjGd0PaORzXpzvPxTq7TJxrBqqOsEtHLJyBK75hOzL5GyNRPj
	 mlws6oL27Z8uZ45cnhKOii0Wy52m9ZnghOLSUI4Rqa3z6UtJRBN6DtAMAyJEduezTrqb5
	 DjKw/y7Z9e975aAuWPQL9y6RDp68LyXut/z7rN+s3fnJvQuCoN5JPYlkzF+f5wOw3v6Vf
	 F5HY0BWt7qMdHEIJF7V0u2GijE/cr9F/kExWpXgmh4/OGVgTWpaeE43X7vgJz8FGBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CErSRAfn1JF8ceXRdX1R2A2Lb/G5llqXt1r36OHy6j4=;
	b=mMXm8MJnGOllUZtMr06B3qNupmWxhvPAOm8qjHTiEbq4rum+AR9zYoJQix11aOfncOSS
	 D8JaHtbibcqVBvsTNdLFeZ4eE8zY8Gid/Rub+j2NN3S1Jse2GTTsL2bnPJqKlbWr013H+
	 gqcPj0VGYPFouogRl1VBLM3o+qEifSio9OJUy9SpSbO5/d/bWqSF1ojU900ZGnlZbX22g
	 7UdWce4ES+L0qV01PnkSr6RMqi9BG5CL8AJYKgjnTnr+5EJ+7FnKuR5NW1DlpEK8I/slT
	 tr7px/YnORSQM4rjVusnYTa+ox/mMVxCSwJy8BtbAXylSZjI/vGZMsdOgICYfEqb0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkXo+2Zv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E83B606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 17:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkXo+2Zv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC741F00936;
	Mon,  7 Dec 2026 17:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665403;
	bh=CErSRAfn1JF8ceXRdX1R2A2Lb/G5llqXt1r36OHy6j4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LkXo+2ZvICLgQGRf4dctzk/R8AW11yaNh5oaoeg1Z4YoPVn2KqVgdvJhX8mvSiHrA
	 FGRirl/SgH51ogMOtxx65GOkTKM8I43zqoXSOhUsbVR82dbDxnekjFIzSc1lPfKYIl
	 sr/XludxgsyI/OYtHTqIibuRgrvIn/doUM0abSjjFEA8guVagipW/3s+AhGUP71xpm
	 i6ESqGe1WlEfjWSPZfWdGhgIoKDIbYclwFVVGa9u5EafCcuArGgu7m2n/2FRsfLzs/
	 F2sYEIikdetN/YW25CGCRaBALNXbFz5SNuTxMA448OQd552dn76t82slprtubaJ5lU
	 1GfE10xA7gTZw==
Message-ID: <sashiko-outbox-254641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] ASoC: amd: yc: Add DMI entry for Acer Extensa
 215-23
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Starostin" <ndrstrstn@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207165042.19853-1-ndrstrstn@gmail.com>
References: <20261207165042.19853-1-ndrstrstn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:43:22 +0000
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
- [Low] ASoC: amd: yc: obsolete Assisted-by: LLM trailer fails
  checkpatch.pl
--

commit 5b0b8f9f16529dacc6fe34724069fb1d0060dbe3
Author: Andrey Starostin <ndrstrstn@gmail.com>

> ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23
>
> The Acer Extensa 215-23 has an internal digital microphone connected to
> the AMD ACP6x audio coprocessor, but its BIOS does not expose the DMIC
> through ACPI (_WOV / AcpDmicConnected). acp6x_probe() therefore falls
> back to the DMI quirk table, finds no match and returns -ENODEV, so no
> DMIC sound card is created and the internal microphone is unusable.
>
> Add a DMI entry for this model.
>
> Assisted-by: LLM
> Signed-off-by: Andrey Starostin <ndrstrstn@gmail.com>

[Severity: Low]
Should the Assisted-by trailer be dropped?

Commit 1e035297ffda ("docs: remove Assisted-by references") removed the
Assisted-by tag from the process documentation and scripts/checkpatch.pl,
so checkpatch.pl now flags this line as a non-standard signature with an
unrecognized email address.

Tool-use disclosure is already covered below the --- separator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207165042.1985=
3-1-ndrstrstn@gmail.com?part=3D1
