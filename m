Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417270;
	b=AD4KLIG8Hwsau3Rk1yOPBj7RwhZQtKKvF+QiQ6Lnr9LAQNSUtrulOlvlxdrJ3xHaMIiR
	 PyxjNH0gvPqNpD3/oSDZK1lpvEkml3Lr5P9xhZ8lmQQyrBi52xgqZe1DV25U5GwFu2NE7
	 MFbfLbZennOwzlDab8kZsFk1E3mnY7uy+nA9HBfwJURbhxVFQHfA2gNRP457KWwIOCCSa
	 jepWpvyidIOC7j8OwANuxPRm+tSe4SlnEB8iliAT7jxMj6UY04hDUDmjavXtrfLJk2MoM
	 6e6zftJSf5qTQSk0pT+iFzqm1JocvgrNKdqb8aV5+a2Oo7Oy3rMP7aqSfZrtGvO31/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417270;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YSnR6uCFAB9VvqkBH/EGhfzewN53yYHndv88o9pClys=;
	b=CCnkjcEbnySHbWTZcGu7s4UBDSVtezdlj3BAp19N6Bj57HdzSqlfWNQNuqYWXVVuRRZ0
	 vxy6fJAexp5pHcfnGdTRGtmvDjW+kWCvwJ3ccBFTua9fKKZb5i4xuBKSLj8V1E4OI+K6F
	 EEWjUXQU4VzEj55jOFQ1xErApPJCho3J9jsjqKbr5ZZ5jatVW9LoUH0Tc6FbMAFDZfgnN
	 ZL+wEFAvEYgFK96EM0BdUpY3PTUNK24aAcy4atnSfZyINPPBukJ4aMskm5CxC6JJyd2K8
	 gdWQl52/ZryvPDrzOaaI21rVKR7eTldgNoO+/VxLcHU4qfSmdRrm0hm6nzJQRQkR5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/A/Qxpz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D451606A326;
	Wed, 16 Dec 2026 10:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/A/Qxpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1321F00936;
	Wed, 16 Dec 2026 10:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417270;
	bh=YSnR6uCFAB9VvqkBH/EGhfzewN53yYHndv88o9pClys=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b/A/QxpztcUc1pC+9v9jFsrMJXOJtiS+gWRxHcX6fuO6uW4Nchw1jAMJz83qMzODb
	 qoeUmRLLK7AqV2MahzGNGKZCdaTHqzkHe3nM9Sm1CIYWqZ9lASNbX8S53u9NIUa5UK
	 CMkb5gpe6mI+njkHRwTd3MrtzkLCprBgeAUaJRFtG+PdCqW6F/CKuH61QzfSac/xc0
	 YRxDdOo78fwiIHul+DcBWOBrHsA8ZU4VGjVsXsf0dlDXcaL4qvyc6sILr71Z+r8Bwa
	 JP8UoDHt6EVSxnPAV9fY75yuFYkl2UtxE6Ujg2vYqdcMqWLajEjanu5LwMHUVm9VUR
	 8doQMN0jCx4Kw==
From: Mark Brown <broonie@kernel.org>
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
Subject: Re: [PATCH 0/4] ASoC: Do not leak allocations across card rebind
Message-Id: <179734528388.5619.17744450962983987120.b4-ty@b4>
Date: Tue, 15 Dec 2026 14:34:43 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EeeGF8gIltfPAu+LM+gg0UOSALEO8UWZ8NFCBt7SxIw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMg1ZkrzZ0vV5HH49f30pTPbVy7L4pPNBxz0vcJ9Iv
 +TY0WfbUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImsKmFk6Lu3JeFf7exu5uQ3
 7HMXp10Rqapl0c5fHc+k2LzzdO5jOYb/CdkpjbFdB3Y90//Iw8Tzb9XigztnGXWvfb9nYdjFwnV
 LeAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:11:56 +0400, Arina Kharlamova wrote:
> ASoC: Do not leak allocations across card rebind
> 
> These drivers allocate memory or get a supply with devm in a
> callback that runs on every card bind, so each bind adds to what
> stays allocated until the device itself is unbound. Move the
> allocation to the device probe, or release it in the matching remove.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ASoC: adau7002: Allocate private data in platform probe
      https://git.kernel.org/broonie/sound/c/1b3b667b0aa3
[2/4] ASoC: codecs: mt6358: Fix Avdd supply leak across card bind/unbind
      https://git.kernel.org/broonie/sound/c/82dd26795dfe
[3/4] ASoC: codecs: twl6040: Allocate private data in the platform probe
      https://git.kernel.org/broonie/sound/c/99dcc6779d2b
[4/4] ASoC: ux500: Do not allocate the DMA data on every DAI probe
      https://git.kernel.org/broonie/sound/c/6198cae2959f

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

