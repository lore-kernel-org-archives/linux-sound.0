Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648163;
	b=WcRvjsmEXFl9e8bpZT4T1gu7n+2bx2zrt7e928/3qwslDwKXqJjKcpz4Up4U0FcYCP8K
	 5MVxAQmYZebWIkp4JoajoD++gZGq3KpIvHIgCTNcqbUM8q0HFrJZPmkjVdej//+DPnBP6
	 AgaeAZa4oK0DxqUBsA1CtmEwVAvLTgr5gz725ObGlB2UhBfr0LOI5bLU891cz4DnbVquL
	 fs+IjSM7Rvp7msK0J55IedZ9DCv28kqIDYwvb5wFRmH6g937uS8NU7qwG41Aq7xpB6AFm
	 l3WnbtpNU7rRJ+YQE2fC0EOcu6M1n1uAHI31touko1bRyUF4VMchG1ByumFTTY0AiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648163;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o3V/tmjFTe8McUDgk9K1P8rOeQlHpwFSmyvudBvVOvE=;
	b=pFt/ijbG3yO3xJbk/HzKcDrlhCQVOgwSO/FCoGgvZ495k1A5+HGZ41wGk5LiPdPnC+vd
	 hIfOf9f1uIjWsliyDznv1GLqn3JwQGPufLkGQVGT/eZm56/0JQI1DkHamoBcHaMv67FyH
	 xQtKUdbqEdV3wbe0O43a+Hj5lP/Kx5C9acGxJFHbskaewDuygyUvzAlmcdyt3oMWSadfP
	 Ct1I6SD8sawZb8wkslXLXUBSnAZnsGYd94pvbSUg50hkTLe89dgaGd+tfW6unABDgk4eb
	 Wyh1Y62tOc4H/bDcsFLJE1eYeRHHgNguBt3Aa7BwcgK4MGbhSWOOWOTXEs8/ULA5tfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzOo5BuG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D3C606A322
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzOo5BuG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E07B1F00936;
	Mon,  7 Dec 2026 12:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648163;
	bh=o3V/tmjFTe8McUDgk9K1P8rOeQlHpwFSmyvudBvVOvE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gzOo5BuGNckcuvWNHcZwq9ZTw+DcSzyr4qGGC/yz9AE2ignWbb0Zfl0poyBfed92q
	 /BUOHkEldDDd/LwBr3Eqcse06wAiHbgW33rM3NtVUk2m02p9bYNGw4voTUM9DpLkRE
	 CC5HZOYP8b1HWtp52SO2RVtKAN+C2W7pwpgfetLp0GWavG6MNvcQkmjKbwVpk8IJzA
	 mk9I3JHtmq/DVBnmmh6Jr++X/+Mba6SWKU7YyBF7+tGZ9YZLGOVrxJ7wW968KPO5Yt
	 Oh+hlg3zk87mBLZ1mVKxJ5QzHmaCiAsNgm0HgMiqxXar1O/r0kYMz05o2eeKR67xBE
	 PIfBE5Li4MhUw==
From: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
Subject: Re: [PATCH 0/6] ASoC: codecs: awinic: Fix component re-probe
Message-Id: <179640512719.164407.5191163407994348216.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:25:27 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2070; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oXeWtjQ4DbOpDbDeiJeidE+QO46hP5PTVm3toyg6X78=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1tz3r3yX1ybrnP2sh92Eq9xyM5/xPZnCsmuTT5cYO
 bF3F2/qKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETs+BgZHmm5thus3uSywuiB
 2IGe1K+LLVPFWn7byWXr23mEfCoxZPjDE8Yk+CWOSTzvq1hAz9H5Z8S3sPUu090n/4wrNf7S2WQ
 +AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:24:49 +0400, Arina Kharlamova wrote:
> ASoC: codecs: awinic: Fix component re-probe
> 
> Five Awinic amplifier drivers load their firmware file in the component
> probe, which runs again on every card bind. Patch 1 makes the shared
> parser start from an empty profile list on each load. Patches 2-6 free
> the copy of the firmware file when the component is removed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: codecs: aw88395_lib: Reset the profile info on each load
      https://git.kernel.org/broonie/sound/c/64ee142146ba
[2/6] ASoC: codecs: aw87390: Free firmware copy on component remove
      https://git.kernel.org/broonie/sound/c/3104e02c312b
[3/6] ASoC: codecs: aw88081: Free firmware copy on component remove
      https://git.kernel.org/broonie/sound/c/3e4f770c2bd4
[4/6] ASoC: codecs: aw88261: Free firmware copy on component remove
      https://git.kernel.org/broonie/sound/c/61b3ea024f56
[5/6] ASoC: codecs: aw88166: Free firmware copy on component remove
      https://git.kernel.org/broonie/sound/c/b5902511f561
[6/6] ASoC: codecs: aw88399: Free firmware copy on component remove
      https://git.kernel.org/broonie/sound/c/f7d90957b26b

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

