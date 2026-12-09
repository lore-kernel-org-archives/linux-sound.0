Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838163;
	b=btsdLFoMoe78AfqQCbmcLfhrTnNn6gTbCQkbe/yQNp91YPMWftrnoIecWgwK+qIx9llJ
	 uHdXLAOnJWvvijG8fnBFWClmEYn69fyo7aZDMUX9peHRsgjEGFyWNIytOc9t/G1g7mF6v
	 A/mdaYhev6y/1lOvy4LtDdlytF2M8Ty+pj5WFdW/Sz2yQpzBVHq8EJwmDPYbRFPc0qtMI
	 dLlW1zPerDjVOSK5tNNfVkc1VKpTtgqG31eD1TL98+ONTvRibDmTZySKOZ82Ztvz7bU2q
	 snlajQvRuI5w3UhGhV0tV5AGT7+6c9Y832OJt9J+R4GCCsydSVL/NvOoxo3/2idz/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838163;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=y95vgKCElHq+6oLKr2clA6fizAexEz0lE+MDIWXOcAQ=;
	b=yIOZMNkNOq9eUqM6sgtG/IfacxZ2t3XUHbro4YpVL2iWziHqi6skh9HbBx0KH5UfUwdw
	 hJJFubjU+fDiLD5P69+WuKCQnw7l58r2Niavj6sEuxFe9H4b42QqqvgF9LwmP9dzS8vSz
	 TkfTUjf8XnaA7QL7ush0FQf9zso0N/+XQt6frxmGleKdvbCx9ZGdSNH7o6Hr8ZW2bvAV7
	 vtqWL7t/mPmIlpAZysJ2qSULwgE+3lOfSaicgrr5U8CdHX0+W65Ex4qz1TKEGD0W/SliJ
	 pKW8pFeGcs77/YQ/6Qqlr0Rhq9ULzymPZfyNA2gbZwdcIYywocgvEJGSI+bMLn/y6yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFYYLKfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03121606A31D;
	Wed,  9 Dec 2026 17:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFYYLKfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304241F00936;
	Wed,  9 Dec 2026 17:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838162;
	bh=y95vgKCElHq+6oLKr2clA6fizAexEz0lE+MDIWXOcAQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gFYYLKfo7ptyFxUC4NfRpnIv4gnJhSLtqkwV6N++XH2fxOcZ2SZyKhexR2TTVXm5W
	 RMIdrGJoxxY1mKnYzOd8YESdNViK+dyaNLKtcBmXzHKbeTkz9YAiQzsdMc0MlnmZGG
	 iDW5Ch51leWetzA2F/bwosQYwSUKMnOq2TQc2B6ryfQiS7ysRr5AoUYov367mGUrqh
	 5KSP0wSCuOB5bgn2/hQ5jfzmdWUy71n0hD6r7+hKds/NZRFLRT6Vfh8Xk/NBQIdUUS
	 pbXipRslanul03YZg0vtOwIqEJxKEuAg/DklFSNEuqizWJbLbKftB87v/nw7jZ74VH
	 ba7yh8eF0iQXw==
From: Mark Brown <broonie@kernel.org>
To: hansg@kernel.org, lgirdwood@gmail.com, 
 Suyuan Wang <shyckless@gmail.com>
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
In-Reply-To: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
Subject: Re: [PATCH v4 0/5] ASoC: arizona: Disable jack detection on
 teardown
Message-Id: <179682790998.65207.18088814154789839158.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:51:49 +0000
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

On Wed, 09 Dec 2026 12:36:30 +0000, Suyuan Wang wrote:
> ASoC: arizona: Disable jack detection on teardown
> 
> The arizona codecs (wm5102, wm5110, wm8997, wm8998) keep their jack
> detection interrupts requested until set_jack(NULL) is called, and
> bytcr_wm5102, the only machine driver that sets a jack on them, never
> calls it. 5/5 adds an exit callback to bytcr_wm5102 that does, as Hans
> suggested.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/5] ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detection
      https://git.kernel.org/broonie/sound/c/094a1551dad4
[2/5] ASoC: arizona-jack: Keep the device resumed while disabling jack detection
      https://git.kernel.org/broonie/sound/c/2ab7eac5dc53
[3/5] ASoC: arizona-jack: Use arizona_stop_mic() when disabling jack detection
      https://git.kernel.org/broonie/sound/c/c9b736863512
[4/5] ASoC: arizona-jack: Put the micd-pol GPIO only after the component is gone
      https://git.kernel.org/broonie/sound/c/c4cf2f711181
[5/5] ASoC: Intel: bytcr_wm5102: Disable jack detection on exit
      https://git.kernel.org/broonie/sound/c/7067e7373162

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

