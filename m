Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399857;
	b=xumL/e2IA9UiPlR2LGGpPLL6XAWDAzzVzeKZ3fn0CCieZLKcLm+gT0mp0KK3eqbkNZXI
	 AvmUv5US9Jb8tcqJHWMp0vTBp3g3up3q60McVIkLEnY/QLOeiHwVQRfHVadd6q4P2L/nC
	 +shhlBr9Bom2E4s06AmREKSC7evwzgSJYBphElU3i+WaK/9iPVYMoGwY6C4mIKGea4uZ2
	 krtlHp0O7HAqUaMaCZ3Au2dyBa6z3MZ9voMSfYtaUpPhkKnhGPGw2URoAihMU4RYXDukC
	 j7Kb7xDZ/F4UAH+7XOPBq2oJIEIz1mgLhSVGwhAEUs8Qc1AYR6gVs14/5dyeu1lQrMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399857;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z7rQqPFTfBykXJ/PxNIiNr9Zs+vROy9FfipPId6jFlw=;
	b=vi4E3oHo+wVRWkhWCp45EOLzxZVGh8cdMB5uPahh+6ILXDwQ/3QXU1xjkwKt/3T3EGg7
	 ljShQ0C9x/Wis4vt7S3q3CuEgwTA2jE65B672SiQ8JIt2YTGJRUqAPK8/Sx0oXJb/qIuT
	 xjZoUJusrGt/1JMJ27yVNJqvzLeEjXScYashwXHBuunaPzydyfn80vIxYa9cfZ98md0im
	 FCEN3+/N78UrSJhdMz7jF5X5IWDgJCahF2kbTyTvauduRoAbBTSYi9p9onpiqwvrgO5ym
	 hyFDi0tKhKy/wMrOmikV7I8VrB7zhgNIkazHAkGKtq5X5JoYQaU5Q4pfZEFV+pqTICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XLk/WnUC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9B9606A31A;
	Sun, 27 Dec 2026 19:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLk/WnUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABBF1F000D9;
	Sun, 27 Dec 2026 19:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399856;
	bh=Z7rQqPFTfBykXJ/PxNIiNr9Zs+vROy9FfipPId6jFlw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XLk/WnUCYQzv2CZC9UEVmNMyVb+T34PfHSPDFf1szsEdpI6Ji5tgur6a8wP4NftO9
	 Ot5+95fJHz7yhaCEpltfUBx4zxF1p1sEHu01CiGiBRILIK7BKCamYX6Fmg4/3hjzz/
	 c4kfT4a6/sr2cz5pfFenCvW8cjej31YkQPld45Xi58/ulSlIGpv1K9YqE5RAvmlGiM
	 37sDzZSWVfcW9kXBCfOBS8TDbcoRldKjMJh7ZQAAKaJbRwBubVA1SinKZmM9R+kMAP
	 esmg99gysircWf48TWQgRJVLquOHP5mGmivSVPbOAJaWhMZ4HHoEINWOSwlA5cmioj
	 feLLI6Is26E0Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 8F335411B414;
	Sun, 27 Dec 2026 19:30:54 +0000 (GMT)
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
Subject: Re: [PATCH 2/3] ASoC: codecs: ES8389: release the supplies on
 removal
From: Mark Brown <broonie@kernel.org>
To: Alexander Grec <alex092lap@gmail.com>
Cc: broonie@kernel.org, zhangyi@everest-semi.com, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261227152631.2812750-3-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
 <20261227152631.2812750-3-alex092lap@gmail.com>
Date: Sun, 27 Dec 2026 19:30:53 +0000
Message-Id: <179839985369.962067.14759998772705462692.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=932; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hXzxKllRr7eR2H3ewTi3yuENN1N4xrIKkOYs81mfqCc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIN0/PkdQKTV+xt1dDa/umI9XSrVA7uqldLIsINvtz+7
 bjb9fzDjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEtpvhf+3P8ijVjP3Ncy9J
 7wsvFhT+cvXGi1/Lmj49Xv0yTqNhbiLD//hzc/RiHphll36yuSE7WdfL1tBt9o0r3pKHyvI6DN3
 2MQMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> es8389_probe() enables the core supplies, but only the I2C shutdown handler
> disables them, so each rebind of the sound card leaves one more enable
> behind. The shutdown handler also disables them when the component was
> never probed.
> 
> Use one power-off helper for both paths, and run it only when the supplies
> are on.

> @@ -1101,6 +1104,14 @@ static void es8389_remove(struct snd_soc_component *component)
>  	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
>  	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
>  	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
> +
> +	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);

This keeps the regmap cache so we'll be out of sync if the supplies
actually turn off and we reprobe.  We need to either restore all the
chip defaults, reset the chip or resync the cache on probe.

-- 
Mark Brown <broonie@kernel.org>
