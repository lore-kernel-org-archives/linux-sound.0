Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817103;
	b=eFy7BFjm9+KcH73+zaRhcBuSYTBAREqLDAnY0lQGj4LFk1CgbjSbXLl/2SXRxiaCDQ/+
	 +/kS26UD5AB8D9K6QSfZpWz5PZU03PiykYFiO2HnmDMCyIoDNcuRl7PgP0r6Fw8Hp+xrC
	 aXtXjC5yR49t+TzELtrmn5GgO5l9bCGWoGhJOtHgl8XLyj/wm+kZVg6euRvX1gblvoNbo
	 hBjablsPtwes+j7tZk9MRieyCr7s8rxEFyTceLlrCuEchY4dCvTkpzzYBdGqeWvqGzoZT
	 wXAAoavc0YKIiHYM6KoGVKk1yLx0hyOJDZZ1TGH2TBxl7Vl1UTDHbTIJlXZxDsNM6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817103;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3xNj0NQztHjRHNYOsSFQjyw8fJCvrzuv0p/5YaezD8Q=;
	b=Qs2ClnV+8XlR531B3sLUZ5Zl/svvjfhwLm6eUBuYoTAsg+eFFxmVlsV0DA9I1AJf9fzp
	 stF5fOCpF5oXAxLBf+CnbYJ9SB0rWhWzge/MrSeI4XgoNFUHo87/OSS3rJXQuqzemtkEJ
	 +fDxOo5feaPcIbdFhYablT1iP1ooa/K+FYlE+MDvhM/ZuzPz4gDDO/+DaAIrd282fCIpY
	 vJAXzmE1hMvPSKM4NjvHB8IRntVKL6WT0dUPBFTB9pjOfiLWJ8GwR9v97zdX+JvEVUzVW
	 AavZkVeRuEy6KzRCe/gqbLx/T9Dm0SzSMxrveDz3DCTWUsVgMCxNIv/+H2Ls2JbTsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyuIOANT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE65606A330;
	Wed,  9 Dec 2026 11:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyuIOANT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167231F00A04;
	Wed,  9 Dec 2026 11:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817102;
	bh=3xNj0NQztHjRHNYOsSFQjyw8fJCvrzuv0p/5YaezD8Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lyuIOANTAhEXIyEXIDXhjftJeypMjU+YOs8ZyVV5/a//gWU9kCSVygPfR3D9XmpRP
	 Q0KeaKmM5JfLU7Ee3g3XuXqv6uhlxVyp08C/67VsDVjTCM9YynxTt5gA0kE2NYVGyJ
	 t4biQMu9pz+Ufzk/ywuQycS8jkSUciGnYaQnMtYL3kR5FN63RoX4zT/DpYVV78vjR1
	 VOjNrpb8HM7D8YCf+V3ANzzcbbAgmfWIeom+pCwxSGrshXrBRfgp1c6erQRUKMhT8+
	 SyuEc59bicu2mbmtMWjh3tGnrfEECzsLqePK8muchKrClP4a+0VZYxEjD42vxcCwu2
	 tJ8CPL/vwOZ/A==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@nxp.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204112626.63927-1-phucduc.bui@gmail.com>
References: <20261204112626.63927-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: codecs: ak4xxx: Use devm_pm_runtime_enable()
Message-Id: <179674945866.6344.15557420205824886295.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:04:18 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1464; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EeZxlD5jMYC99oE6H1yo0t4TSJiKoHKmno1BcQ8nMc0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHU6v+DYrgJd7TVZw39v735f7ukYWSH/S3uAmOukis
 0eE5V+xjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykfC8jwxOJ+Fnvfbc37Pj1
 Qo1xaV3apu2/3upVq6s5nV9y+Mx3v88M/+NVT9+Q/eO7X3O68Sze7eofOrhO5bwzymq/oFektud
 qIjMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 18:26:24 +0700, phucduc.bui@gmail.com wrote:
> ASoC: codecs: ak4xxx: Use devm_pm_runtime_enable()
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series converts the AK4458 and AK5558 drivers to use
> devm_pm_runtime_enable() and removes their redundant remove
> callbacks.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/265b7387dd33
[2/2] ASoC: codecs: ak5558: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/154886509a71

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

