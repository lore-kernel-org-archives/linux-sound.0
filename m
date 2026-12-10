Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939064;
	b=yyqlfzg43m8QGWMt2OeAIYBee+qY9gwekn5LqtBZw/c9rzzDkw44TErwj6BLZSpub0Lu
	 AB6dHsI4OFy2GDZNn3Podn884N47mknmvrYUWvzTMom4R8sk7wDPQ1f2jTmcA7Y8ORtR1
	 d5cw+NaawCVRUKjeYeWu87nObrDOfRdIn6/TVy6VIyPUt294u7lgGMppyLakjxmnRNTPs
	 vyc7BJ1zwTCKouWmcqYS6wy1z+/eM4kN1QjxORzhXKMLqAyRzSB0kzJf1ZIIdd79iwPJp
	 w0v6en3KyUxpzwAkilwaJ3eaDtjbQI2Ezjxfo4cyC7ZBP4wJhTL9a9bHAf13j8iP5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939064;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=64CQo3YKdKxDdLUt4kB0A90EvNK+5vVRk9Sdcd8YX5Q=;
	b=IyyUfi8iBPSLCGwi9clFglH1ZJeN3TupEevyl8bSJNdZycPObQzJv01URUqflZdsYIZO
	 QjXLj50WMxcsVnppXyDMUtZMqbkpZYiIDh2VDwtODpbpgxhmyVBFnYnDB7MApA8/o4V4H
	 /X0S12vH5djJgHaX9VMcFzWLYCDkhv2IITdBGkykpamQnY4+t0dgtLIXAJJn5wcEwRT6Z
	 ZTAMYHrSnquDi1qEaOsYeoVSDPfpZ7WQnR74DL/2juLLuh3pDMzvZGLtC29SFZ66Sw9Hi
	 Lz5wb2B8avktnDSlYhgchlqGbmD9dz3pUDjjvkL+ILstr1OD8f7ksQh2Xd/o/5Bv2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql9fRcPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E848606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 21:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql9fRcPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DB31F0092B;
	Thu, 10 Dec 2026 21:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939063;
	bh=64CQo3YKdKxDdLUt4kB0A90EvNK+5vVRk9Sdcd8YX5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Ql9fRcPi9gCHcI+lB/FzEml90tNkIdkddeKcOtsN6i2tLoKvPmQsAWMZXqdB7mT0n
	 UgEq05r/nrhmcNGWMursgoNkeBYDnyH1qynXOX+860/KzkLpIIkf3XGs/vnT7TiX8b
	 R+3lXGfEiDAeC07rYYsjsCExGMj0GtjJ0k3rd/Jh8zlbIoRZr31LnXmCG7pu8CnoR4
	 JtFWABoLy6pRR5TS82hQqbGzFFl4IJkZw5b2eyork368p6boqWkFy4vjzNeArfhf7o
	 U2r55HtwZrhSARe6DuOk0VP5HXnM3XzLQK4GyrSgsv8EuAdYQMZJ+NDs8nPBnOYEqI
	 oV4xOOdMumWGg==
From: Mark Brown <broonie@kernel.org>
To: shengjiu.wang@gmail.com, Xiubo.Lee@gmail.com, festevam@gmail.com, 
 nicoleotsuka@gmail.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261210020957.2465166-1-shengjiu.wang@oss.nxp.com>
References: <20261210020957.2465166-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_sai: Enter cache-only mode before disabling
 clocks
Message-Id: <179692980484.176092.14732964597555037883.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:10:04 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EbcJa+/Nz6VtAomioUwJFxr91W6Qv2i537nTEEziVCc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlZU0MOvesP8/j8P1gvuE0bt+dK9rXVPRzvO55wyvQr
 bR6yb1rHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIQhXDPxuH8/Vlsv8kfFkq
 qzO+yJUvsEuedH9Srx9byMG5X+frcDIyzH8Xe2fvxKkesYws5RprrkiJ5W8P6z9mb7Pu8IIkD3M
 NfgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 10:09:57 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: fsl_sai: Enter cache-only mode before disabling clocks
      https://git.kernel.org/broonie/sound/c/c187bb58a2ca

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

