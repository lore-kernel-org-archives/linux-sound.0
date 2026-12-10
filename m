Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938734;
	b=ktERVuKQYKEmQ7yuSV5+JlNcT46MZ1PIvAgY6woqmbtxgfbs6rbL0LIOvIdCsaU5Ft9S
	 YLznvzoJVrxtbYcAtprMMNsKACYJeQzaTUQWzFKgr6CG57eLUTS17If4CRf+o5J83xVUK
	 p/fU2UmtnFBbwYX+2WhVRb5WJlUjm2RgUZvOeU/hLJ1uumOiMadslAxPUFJDFfKF2v6ko
	 gWERFVVusFnSXbw1jDrmlqoI2lDru6vrGvCM2hO9HtIp5dE8oaPpMGT7uZ5sf7kI97nUv
	 M+VSWdmiuADIP58ULkP1fEpt7xYOOJO2RXOlHcZstYPiKVPej/2m+KWnLXlhcoPWFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938734;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k7oSPLcwzbEkt3xPH658lgXkKwSssqU4gnjFF/UZmw8=;
	b=ll1duOExr67atihZxlNN1+v99oRRxlA0q0nfHqaFnmPfNicvlrMpJ7F9Z/SfdwuLKym3
	 2GzeyN8ZDqV4Sek6wsUtNfs0XZeK9iMdUs7WmzXFk7XF+LfsHmlM2/GSFgTCX55jSomlV
	 qtSmYYDAws+nsnbsxrpJYQqIpMVFNUpRaWJljgA3LgNqdEKI9DphR1qScKeYuEpGrO5Ie
	 6aU4iKGVrR1EMqVO9RUDxsgUTSvmuYTpGY55NeZM25cJ/NP712RBXzlMM49vxSz6A9ylR
	 jOUAhZhPEyfwnfrnpdi+gDhP2nsI5D9Vw5KZ696wr41Yy6zWhRJzm55k1ZQizAiWZbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki1SrKRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293FC606A31A;
	Thu, 10 Dec 2026 21:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki1SrKRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02981F0092B;
	Thu, 10 Dec 2026 21:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938733;
	bh=k7oSPLcwzbEkt3xPH658lgXkKwSssqU4gnjFF/UZmw8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ki1SrKRXZbt0MO/AUEqQNjXE2XdZqEjrl1lqO4xtLruwWicn3dvwvRbGnHwG9ZBuE
	 I0zCIaGBDrdYf5MTnUXxS/GYcMV5Qzh5HuG1b53B4axynaBF9JdummYU9C0z47nOgM
	 M++/0yMRI6FQVDtL48CFa3wnblNCWPQuxd04WqjUg1am+08wz6Q7DRKEj4vIAkn80d
	 wQ8ZBAaw4Xhm18QYdob0T2++BXZ5hvP6cQru0w4xYzUZW/0HcjQYznXNrm2HLHseFL
	 U1kOTzZ2n5h2wP7fHvEALYBc7/EVE0dKsEtXU19tdOVJJnofjOgAWFRoZfwJZRLc5z
	 k4ureDUWzRXCQ==
From: Mark Brown <broonie@kernel.org>
To: Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
References: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
Subject: Re: [PATCH 0/2] ASoC: Limit CS42L43 headphone volume on ASUS
 UX5406AA
Message-Id: <179692870670.176092.8533979923247615733.b4-ty@b4>
Date: Thu, 10 Dec 2026 18:51:46 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1532; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jshI8EY7xVcFi48t3nZVtLRctvNLMFh1IuIVyDPq+04=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlpV9qVgs/i3hUdcPVtOwgw08Wiaai/VuevDeJ1r3ha
 l1/8ej1jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkxUxGhjc/o3if7J6ilFbd
 kbMs41670LnihL2hvdumRlaUTX5v9YaRYffx6LDXKj4OE8NvMP5u+67FMkFur9mEZ78TNmadnJ4
 ZzgcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 14:28:18 +0000, Maciej Strozek wrote:
> ASoC: Limit CS42L43 headphone volume on ASUS UX5406AA
> 
> The first patch fixes how the volume limit is calculated in
> snd_soc_limit_volume() for SX controls, which is necessary for the second
> patch to correctly limit the headphone volume on the ASUS UX5406AA, where
> maximum volume causes false button interrupts.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/2] ASoC: ops: Fix volume limit for SX controls
      https://git.kernel.org/broonie/sound/c/8ebc1c130e9e
[2/2] ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA
      https://git.kernel.org/broonie/sound/c/08a4fb7a42c7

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

