Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072058;
	b=dPq2sytYeREibiQ4hSClwa4sN+bIeWa5ICda0LyWVdVL5kCvWvXU93x5gw470KHpxNwM
	 swFuKh3GDCLpRHfuscDf5xIkXsdiG/HvKvmj6yovjUMKsg8OwGs3+/3Eqop3br+T06rxP
	 Osv28SWSu5aniyMhMIcE3vPXjt2QrwrMiq2tnhbROOiSwfmElGoWw94J6UaEd8WrTCG7z
	 l/hVaQSxWpHjPihFGIvr3PWdg96SNUvw98XuK35mPn/FhcLS8yy6kal2I+DOekqZriXqQ
	 zViUgzeDdsHcjmMNOhqf0Gmr/DjMiTMoFGlclnX0qgjwl+tQnn3WD3FcRtBM9Q5sxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072058;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=toPGActG5atCT5btclrctshjdD+M0ERMH4qR80i07vg=;
	b=SfPvInBs8GI/kVKWKPDv7WS0UYNeVkZgT2hgTNsUKM0H3k7LTNjnsz7JDhIywnL0loKM
	 TJnzX9ufyNC3kQq/aokDNioeZ7BP3iFmhpnrchHwxCoKloxKqiwmYetD5UPt9UB+nn84E
	 SpD8+bmuyEOfRux8UyJU7aUzhBrRtUNlPhxcVhcKEObs7NRwzjrhw3Mp1vZykK+0immd7
	 Uj5rSzxtfi4jHmVtqbsgezk28InBWRELiZ+8qwBagyAe5bF8lay7+Qv5OjwIr1i2b1ynR
	 APNsiAqWaZAJYEIPN7KtqlkzBPC/92Oa5fXb1+4HEkXbG8FwiceD78I2VVzxYJQDGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbYYpqcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41341606A31A;
	Thu, 24 Dec 2026 00:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbYYpqcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80F01F000DA;
	Thu, 24 Dec 2026 00:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072058;
	bh=toPGActG5atCT5btclrctshjdD+M0ERMH4qR80i07vg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NbYYpqcBtEJhmnO2dbIPK20fZ3SoLJ7Jq2CIJ/NqfKID+l43QdDD+IQvlkRdp6YVk
	 LipbhLkQRysG6J0FAsRzCJ9vQjwrL+tR4kWmR12xzUQUaboUoqFqyNXLuRtx2CtP/4
	 8b8hAe9icJqynKTR9h2f4jjmZwKfgpTYMsq2PlisSVXP/J/5ALDOP4VJos8saebIOu
	 iQUeeaIVFzxlf9iRrs0rp4qIPXA+8lT55VaMO1dQdKKRHaucstqfCiIs0snMAiwEi5
	 cPxxfs6aT1bRlhyrItF7f4f7EJYoZWyAQNY5eUpzzrsUt2VH5PRCAcjTxePeEgN1jn
	 szpXK/veOr+Jg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 48BE13C1C97C;
	Thu, 24 Dec 2026 00:27:36 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: marco_giunta@outlook.it, lgirdwood@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
Subject: Re: [PATCH v3 00/11] ASoC: aw88461: fixes and cleanups on top of
 the applied series
Message-Id: <179806086636.962067.6921525443764573493.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:21:06 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2787; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zki0T7XptgOrESE1QWsgn6bzG0gZWhGl8NM/dy4WWNI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ10n6kr3t5ZUVsoMbB8BOOV6/6mjvckuF3eTcleKIPL
 /vRd84rOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRFeUM/+xuVIhuep3ZKKbn
 qyy96e+0zDCzLIbOJO3dxpV5F4P2fQWqUHH8zdJZxvloR0XY2jLr/H1VCseClwhNb7u63bCxKpY
 ZAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 22 Dec 2026 20:32:02 +0800, Qianhui Xu wrote:
> ASoC: aw88461: fixes and cleanups on top of the applied series
> 
> Board test: same tree and .config as the running kernel, booted from RAM
> so nothing is written to storage.  Both amplifiers probe, and with no
> dvdd-supply node the log says "supply dvdd not found, using dummy
> regulator" instead of failing.  Two playbacks over hw:0,0 returned 0;
> dmesg had no start, PLL-lock or fault messages.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/11] ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
        https://git.kernel.org/broonie/sound/c/9227a99cd9ba
[02/11] ASoC: codecs: aw88461: fix the I2SCTRL1 field writes
        https://git.kernel.org/broonie/sound/c/7124882b2c83
[03/11] ASoC: codecs: aw88461: support boards without an RSTN line
        https://git.kernel.org/broonie/sound/c/c3638c80c06f
[04/11] ASoC: codecs: aw88461: fall back to a default ACF file name
        https://git.kernel.org/broonie/sound/c/3ea4da9b8ea7
[05/11] ASoC: codecs: aw88461: enable the DVDD supply
        https://git.kernel.org/broonie/sound/c/fcbcc6d0b2b1
[06/11] ASoC: codecs: aw88461: give the volume control a TLV and the usual name
        https://git.kernel.org/broonie/sound/c/2499731071db
[07/11] ASoC: codecs: aw88461: use named delays and poll timeouts
        https://git.kernel.org/broonie/sound/c/5fbffed93eaf
[08/11] ASoC: codecs: aw88461: simplify the profile loader
        https://git.kernel.org/broonie/sound/c/030a6c2827ee
[09/11] ASoC: codecs: aw88461: use dev_err_probe() in the probe path
        https://git.kernel.org/broonie/sound/c/cbbc45b94f9d
[10/11] ASoC: codecs: aw88461: keep the stop error paths uniform
        https://git.kernel.org/broonie/sound/c/b858a59ef794
[11/11] ASoC: codecs: aw88461: name registers and masks consistently
        https://git.kernel.org/broonie/sound/c/b0a1c8a5ad04

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

