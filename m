Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816662;
	b=dhky6OoDUYujVj+o6AU8LjIlQ/zJEUOWvfvkbRrw2VW5c7q14boUYVsSKqQlRSiqrZlf
	 BEvujSyFB453KDQxYbrESC8EUjpvG/EHmQAuFP2+kzfhi6uLMYP8X4doU0tZGHcDdCS2S
	 rucaym75MWR/FMKdv8ROQfjDbfI5jgVN/2lb4golT6mcbjhBix7xmfFbuRzxvp9jBFo8c
	 +bKYybSFM5FONlRF3Zuv2cuCwm1y9HEobJiIOK1CgbXoTgaPgh90zA+KaCjpo/9DNXfsZ
	 V24M/Biy7teQzcwKPHlWPx3ZycFjzDmaL6i9S8aJb89Dqwht1zNr5C8QCmf+H2eIBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816662;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=61UrT0bLNnr8sLaROSM/lCRcvYQcYzhpbhiADTKQWS0=;
	b=EQOkTja9KeEnTiUZyLnl1+/E16ZOY4RBRCLqgK5CdECqrPWjNRILI/fhdA37+1wvfHlZ
	 ewgqe+JjyL460S7NhWJn31/93uH5qs8lPQELvCm5A08vg115yYGVTAcoZb9GMdgyJ5bVh
	 pXFkejssSWjle402zWr+yHMz8Tvt1ILTYL8K5FKL9+ROMR/IK3evSNXG/+ZxwoBg5sS34
	 KFEwti+4TanSoDyCqcqvWnQM0KCjmtEkHkCCRDs79fC8mo3VHGkJE8wwwnPBWBMrnktwW
	 cH2rjPeK+vxVpovCmPMvEYth3ODFMeHCVxJ3Jsw4GgE/JgP/5s+NH2jS1z7rO/muakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWq1u6XB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0F606A336;
	Wed,  9 Dec 2026 11:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWq1u6XB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0041F00A07;
	Wed,  9 Dec 2026 11:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816662;
	bh=61UrT0bLNnr8sLaROSM/lCRcvYQcYzhpbhiADTKQWS0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mWq1u6XBm71sywnaOjZcADEmi2YmjcXc9U1fOWeKuBqyKGJT70zdUY9zexXKV5Riw
	 xtfM/pfv9YJwMO6YFnjjLtlpxLViLHz4VLpvKAI5CzHm+kHk6QxSUWrMfgy+n87LF5
	 IRrrq/fUI7ZEYvTbunTpzPldhGDr4ydTdBMvGHzEzjzp1dUiAqDualLVNGuePKpf5w
	 T4oiOYxhbnUxBhQY0MoMdQtc92DodO6DFLbXfoEjjSp0eEzo6XYZM6qilr89NdH8BQ
	 j7G6NTVqn2YGb3taJ1x3hH5Cjk4R1EU2TBtetoMEGk3pwdHPQeutrtluglNc0ZrTNd
	 7gAMo+XbLHRaQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, Weidong Wang <weidongw@illinois.edu>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Ranjani Sridharan <ranjani.sridharan@linux.intel.com>, 
 sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206-kbug-sof-dfsentry-read-v1-1-fec0a49ff734@illinois.edu>
References: <20261206-kbug-sof-dfsentry-read-v1-1-fec0a49ff734@illinois.edu>
Subject: Re: [PATCH] ASoC: SOF: debug: Fix out-of-bounds read in
 sof_dfsentry_read()
Message-Id: <179674904375.6344.9104597015603555910.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:57:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1144; i=broonie@kernel.org;
 h=from:subject:message-id; bh=09gM1xpxH558+4xs6jN3Df+Zt6rextZ2sn+udNFBqf4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7YU2pDJ6fffKeLHF6fPbTv2g7emW7FrVGVpH/p/ou
 fBn5tJnHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiI2QaGv9KXt9yb28PO/N/x
 +oQnt1Od56/SPvtm1VGLczwif2Q3Tklk+MO99nZ7nOH3+QuaPrfXvOsIXNl7+sui1Uc3zHyTk1a
 y/C8LAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 06 Dec 2026 19:03:28 -0600, Weidong Wang wrote:
> ASoC: SOF: debug: Fix out-of-bounds read in sof_dfsentry_read()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: debug: Fix out-of-bounds read in sof_dfsentry_read()
      https://git.kernel.org/broonie/sound/c/c03782610744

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

