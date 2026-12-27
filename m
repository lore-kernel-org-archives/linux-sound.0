Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499141;
	b=UMmKV3FHEepsWON4itQYwL3GT4BhFeWBuOjQLUF4sjo/KSuD3d/JyBQNy2I+z+a5cb4d
	 5s/9M2kzkXeSxmwjth5hUcasyZCrUJ5iTbyOPWOOEsxGaoAGIzIxFH1d9rDzEUrwZ8JnQ
	 hLPangJi4kRg283nb1oAzbUaiACOz5GRM2G9azDqT2dfLr84gVThEbK/nu28uHS/9vd8B
	 MfM8s7at2BYxR9ZbwIG6FU7aXT3sWNP229nZY1F/XLdeM+/HL5P9+ldNyV9w7v6ICqaF1
	 4PCBWMEYRFE0pNjvPJhWh5kYT3HEOttrBft2im7bp1jUEPDWXl+M02aIt+wsfR8tL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499141;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=WEpkhDPZB//+SZK8hJgtuI6YHA9YxwYpCEi8nrjNkkw=;
	b=07FbhGEubvl9g5ThB7hoRrKclGwk5wo9ZqXmcUUBgD/qck8fgduYMsnvvW+Rx+ZDAEXm
	 Eps33Z+dzg/LQQu1KQinY8ZFVIKj1orQQGqlTXnmE20DPXV6IEdNnDR4NVF4DkfGEjqNX
	 E/1H+cE5kqlJTjvDIRTeLn9qIq2Cb5yzUfj/YGO9rTpFbCOVQZF/3h9YVOKK2RGlaNNsa
	 pZT7FlPuhr2cOqdP2IvNkTOgFW/R+JYkx8dGG1lNcoISQD7QwrMtJHuqbYIxwEW19lJak
	 3bZpmT95SsT+bWRk7nDXW6CBXcVI52PWm+Dn85Pnzo05mRVGTpikkkd3UlFlkPm7FPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeEdCXr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E7A606A689;
	Mon, 28 Dec 2026 23:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeEdCXr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A1F1F000DB;
	Mon, 28 Dec 2026 23:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499141;
	bh=WEpkhDPZB//+SZK8hJgtuI6YHA9YxwYpCEi8nrjNkkw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WeEdCXr9EiMiswC3ZDx/ooYVkIQdhBu9a2rrKt5Vg2T6H0/wQZoJZWthyrO28T/mX
	 8XKgmynMQZmc9fs56tJykW41YIOVYXDr2E/gUMjQaTN3EwX511GAXxZ3hqRQV8NN7V
	 rp35bHjUaeto3LV8bxy33sUZbysDWG9ylFVSYrwtQme9QeTvMXygw06ND/D7EgBS3X
	 NKvd2NhEVLx6kvx8qFHdEyinMoMRTV5JrLik4NNzdUr3hSJFh+uhXWF7D/9ShHITLy
	 XDxWIJeZ8vXfkhE8owAIyJqP+Sd13XtZ+QvEqxSla+NiMD1bMtgGPzfD9/h1aITb64
	 9aqu66UsL9dIA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C58334363644;
	Mon, 28 Dec 2026 23:05:39 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, yung-chuan.liao@linux.intel.com, 
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com, 
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com, 
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261218140359.828020-1-sravisar@amd.com>
References: <20261218140359.828020-1-sravisar@amd.com>
Subject: Re: [PATCH v3 0/2] ASoC: amd: add RT721 SoundWire support
Message-Id: <179833448151.962067.8847460162952602763.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:21:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1405; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2WLXNkZe/21C6CxYcXUru8Dbv7PtTlero/LVzeHDLrM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXjvvis5QZtzrcP3xV5ubWWLvdz4UvriZr6w2c9FMn
 y5fp3a5jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk+E5GhnNeW2ZzpLJdO5tx
 zuNI7ic/rxWv+38tWpB4+ce3yp9GHe8Y/spuWrilrdHEvehUelttbVDIxStRgVL1PHn8O7ZP4At
 q4AYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 19:33:45 +0530, sravisar@amd.com wrote:
> ASoC: amd: add RT721 SoundWire support
> 
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> This series adds RT721 SDCA codec support for AMD ACP SoundWire
> machine drivers.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: amd: acp63: add RT721 SoundWire machine
      https://git.kernel.org/broonie/sound/c/6483628c47a7
[2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF SoundWire machine
      https://git.kernel.org/broonie/sound/c/ae7e279ebf0d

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

