Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126688;
	b=nyraXIqq00GZMl0VDamyW5uTKpsWsRozYL5AwF2N+wHJMgwF/bEHnzhNHvUYAP4e5uWE
	 v+JbKprIAYpvGxedfEr08EZvzblxmbwM+c8ntB/bHEGRAk0uG7c8QBlHwOvC+CdIW5fag
	 weCMuFiZ3ZAiM8UMCiObhNwj9AXBkt4a3VBQ+0PY+yMTtNZvqL8+4f2l9yb0JshWhZc3O
	 Uz9Y7PJqeErcdS4r4/+4zH8pXBgeEoC+hgEyjQPu6k2KMiwLrnU0fzyP8xUBCPT6B+GVO
	 BByUFjZJ6E46DoR5iaxaEKaq/Ec9Svj6sxc8G9b729RvDgrYVncdt4YfOhlDXX0nDvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126688;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FW8mMJBCphlD0uEuao+iowjnb89cpP1v0jG7W+vZGt4=;
	b=V0pLrrdBb+tZvxzrX6J8GkfGOKET9IZXyu5qEPAdP3WXsTdXTIHOeSiUrAGuGm8BdzxP
	 +0Rl7aHiKUaCGDD7jC4glDXGqDpymVsynaIuBGOK1H7N6EjHfGB8L3hreOAJfEqEx3kgX
	 aKQrWlN8QG6P7aK8Z3AU+hGJmiCPsfhVdxGqM9AI1eoVP+EV5wSQq1Mi+gyg8i94vemEI
	 1ac69dxRttxi90o8RggZRKcUYzlwg5zmuqkF9/Xlqkm2IJ+0gn/d6av7TCi5jONcfraeD
	 rYDejsx4SEOIsD+BqJvnnbT0LxMh6bar652RPJjmAb3SsUW/T+kA6m566FzEMNVvPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecNLX61F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B52606A31A;
	Tue,  1 Dec 2026 12:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecNLX61F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD131F0089A;
	Tue,  1 Dec 2026 12:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126687;
	bh=FW8mMJBCphlD0uEuao+iowjnb89cpP1v0jG7W+vZGt4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ecNLX61FvL4LYPkfmVsrm0F/lGRyA4r56f8f4swBqBsCKBCQhIX7HbhdlhZyCPdYy
	 OTqO2MRJnnWc1AmwQxiH/dh7tP4Mb20EVBIeEOuAkcS4NSgM+kug10pTYQBeMo+wuz
	 C+oGiWOtERsLiGz1cA7WBNAPhuIN7uDG8osmP1aG1hzUgeIFlJPskGgzJXoqNbKsnb
	 P7tZ8EOhjQOCwK7syYlB7GZeUINr8v/MA/JgJC1H3Q5pH0O4+gKdLxTi4GHbDHBXrQ
	 pL7I4RwjCfBY3RW2QsElb2YLr6qq/xgKznaEj0UPfZBs754Gv8dYiu3TQwC87ZzcMC
	 8Z2XXMCHyX8IA==
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, yung-chuan.liao@linux.intel.com, 
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com, 
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com, 
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
References: <20261130090246.3653208-1-sravisar@amd.com>
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
Message-Id: <179605584962.253439.8721615617064431623.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:24:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1604; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sm9FYwkX5xRdHuGqq5ihvQ2tV4P9Z4uMDYEFjWNqCfo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tt920z39+PvEpQw2Iew/FHinJu5usIwTvHFf7NIVx
 rd+y5dc6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBELqsx/M9smtYyy3DG7GvG
 XI1flzT9d7yUej5R/mxdW/lRv9Oc/csZ/unqv159qmFG6H/dVeGp69PdTLZ+klM4G3m5P6Vjf2r
 STHYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 14:32:21 +0530, sravisar@amd.com wrote:
> ASoC: SOF: amd: acp7x: fix S4 resume with ASP carveout firmware loading
> 
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
> the ASP carveout in DDR. The carveout loses its contents across S4
> (hibernate), but on resume the loader still SHA-DMAs the image from it,
> so the DSP fails to boot.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: SOF: amd: acp7x: enable ACPI target power states
      https://git.kernel.org/broonie/sound/c/8d1e5a7a1b58
[2/2] ASoC: SOF: amd: acp7x: reload firmware from disk on S4 resume
      https://git.kernel.org/broonie/sound/c/f256500eae71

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

