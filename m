Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367985;
	b=KcDROao70sf+eroQXa/jGL3hD4Bltjz46QDDoqmJN28HVoe//eEprOw+tA45oTWwrvve
	 veUqvducccRqFVQuEryDenJ3IrXEraCu5f3mU8R6I0YPAkaOhF+zLKweYjkC1RQnwIHJS
	 arvZ/AU2SaMU+76hutUN9Yku1hN0xVpRpfXwhS1GTmMaNNL/NRi8eOZzFQ76hVPynn2mE
	 EYX277np7mhAVZaFUvP0Y8ilvgVx+Ha7+GnW2qC8sFULcmVpyYZbianPYKGA30Da/Ylz3
	 Jvket6tD6/LkF4bk2hqPAhxCT3yRZ11Wsxy7gMR4vgklvpN3GsHXbtlvZrsLRgvwssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367985;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tf9z/lyyBpN6qLUs2ZFwhG3aTAdrPh44yzK5mDOmXqE=;
	b=I2SDQnvAQojULOB23Ih82vx90GuxQlP7BhIdnX3OpD3piPk4Mh3UK95C58mtS6Fzeair
	 +M5hNLhEEODyzt1mO5VRgCVNuactt2jZbC7q/Fw3q49/iyNzO+CJpyugNmPz4TsS5XOeE
	 j769bKaSaetbFf4cJZgxpeNcqQinrGwmXkYVscoaipF93AZd+N7yjEQYPH3NSTDrcz6/Z
	 pqYHlcsPU1iOLHvsNJwYiSt+zu99Uw65CU2Oee4/KgrRg6VadbxzTwftaV7kPogcBxyJJ
	 A/TZB2SmNycLfw9I1DRhM+u0ejzGH4f2cBJo/XrjJHKxjLVNMWgowLt3t3Li/G1vGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3xYH0hU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E087606A32D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 20:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3xYH0hU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78911F00936;
	Tue, 15 Dec 2026 20:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367985;
	bh=tf9z/lyyBpN6qLUs2ZFwhG3aTAdrPh44yzK5mDOmXqE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=n3xYH0hUxetMmBc24eEPqJnOyIgooAYhz755xrgAdybYu+2QetO/htlNqIl1O+/vd
	 Q0gdbpa3ML47RFKUt1XFPUzgcbx7n85od4Db3Im0A85nbypMpd1LNje613reN9ddFn
	 I36N6Y9ab+Mpnl+37YtIVLM5f+9HsmxRElyn4BLEIc8AGYJjtQKIdBoszmdvPCAXd0
	 faUWDC0vOquJRPF9voX7cSdUegABfje2vxGIQmZpgI0jlKpWEya5Lzpj4O0ia++o+1
	 qlNDBudnt5Ezw77rlkFYuSm8scm5T9f8cyH1gyRai5dPQ1c8w+FB7WNirohNFHbDsJ
	 yzBASU0YJz/NQ==
From: Mark Brown <broonie@kernel.org>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Subject: Re: [PATCH v2 00/23] ASoC: move Card functions v2
Message-Id: <179733572620.5619.1254619097415884684.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:55:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4134; i=broonie@kernel.org;
 h=from:subject:message-id; bh=siE7MdWQriscruOgCML4ba0T8s2izG/v+Y5FYOdPnto=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVV6yL+Fjk1vRf2PZucFqom57bhie7zwU/iPn4O+r4c
 n3RJel/OkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARn3JGhjnNiRFnM//zuRRc
 XVe9+ROve7tO4/rHC4Uzks87TOr0UGVk+JW0LfyH275dDy6tSM03NrZ8Xb//tHyxXoN05HTmnF3
 TeQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 01:31:30 +0000, Kuninori Morimoto wrote:
> ASoC: move Card functions v2
> 
> 
> Hi Mark
> 
> This is v2 patch-set
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/23] ASoC: ma5311: don't use snd_soc_dpcm_mutex_lock()
        https://git.kernel.org/broonie/sound/c/67f3abdc30ae
[02/23] ASoC: soc-component: add soc_component_{to/from}_member()
        https://git.kernel.org/broonie/sound/c/c6b9536f4ad2
[03/23] ASoC: soc-core: move snd_soc_fixup_dai_links_platform_name() to soc-core.c
        https://git.kernel.org/broonie/sound/c/00715abaca1d
[04/23] ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c
        https://git.kernel.org/broonie/sound/c/97697495fbb0
[05/23] ASoC: soc-card: move snd_soc_card_dapm_mutex_xxx() to soc-card.c
        https://git.kernel.org/broonie/sound/c/6269b11f96a8
[06/23] ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c
        https://git.kernel.org/broonie/sound/c/55cffbdf4862
[07/23] ASoC: soc-card: move snd_soc_card_is_instantiated() to soc-card.c
        https://git.kernel.org/broonie/sound/c/6b1e02c12ab8
[08/23] ASoC: soc-card: move snd_soc_card_to_dapm() to soc-card.c
        https://git.kernel.org/broonie/sound/c/565022d1ee53
[09/23] ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c
        https://git.kernel.org/broonie/sound/c/e0194fe81822
[10/23] ASoC: soc-card: move snd_soc_card_{set/get}_pci_ssid() to soc-card.c
        https://git.kernel.org/broonie/sound/c/65f38e940da5
[11/23] ASoC: soc-card: move snd_soc_card_get_codec_dai() to soc-card.c
        https://git.kernel.org/broonie/sound/c/bf3684cff347
[12/23] ASoC: soc-card: move snd_soc_get_pcm_runtime() to soc-card.c
        https://git.kernel.org/broonie/sound/c/ba46a5d4c1ae
[13/23] ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c
        https://git.kernel.org/broonie/sound/c/0555fadc200f
[14/23] ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c
        https://git.kernel.org/broonie/sound/c/2640516813a1
[15/23] ASoC: soc-card: move snd_soc_of_parse_audio_simple_widgets() to soc-card.c
        https://git.kernel.org/broonie/sound/c/33f357ea2561
[16/23] ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c
        https://git.kernel.org/broonie/sound/c/f49679eff8ce
[17/23] ASoC: soc-card: move snd_soc_of_parse_pin_switches() to soc-card.c
        https://git.kernel.org/broonie/sound/c/ccc6609f893f
[18/23] ASoC: soc-card: move snd_soc_of_parse_audio_routing() to soc-card.c
        https://git.kernel.org/broonie/sound/c/836d18fcaea6
[19/23] ASoC: soc-card: move snd_soc_of_parse_aux_devs() to soc-card.c
        https://git.kernel.org/broonie/sound/c/b7d900e5eea3
[20/23] ASoC: soc-card: move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c
        https://git.kernel.org/broonie/sound/c/3b94e9b3fbeb
[21/23] ASoC: soc-card: move snd_soc_fixup_dai_links_platform_name() to soc-card.c
        https://git.kernel.org/broonie/sound/c/796a8ae43ea9
[22/23] ASoC: soc-card: move for_each_card_xxx() to soc-card.h
        https://git.kernel.org/broonie/sound/c/5c764bac0a07
[23/23] ASoC: soc-card: move devm_snd_soc_register_card()
        https://git.kernel.org/broonie/sound/c/45c400cb6bb2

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

