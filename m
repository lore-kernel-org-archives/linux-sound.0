Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126719;
	b=DbEJrUS9zWlZWbG29WItJriKJU0f9wxM2oDhm6beWJa6jv205Hg3w86UsuIxF5IgkT+A
	 O1rhwSmUad0cfe62Rgfk5X2+cnfiKSNG2dgfc/THBU8/YWW1474AFC2uACieiuz4VjACB
	 0fpWEkkjNIhnBD3Fz7pTNmm976EA+npgvOla1LQa2+xes8B49vsj1WxjK7NKMzN8BLo3/
	 LHtvHEon7n9odZYeLgZIpZ7SvGBUP/izHFqMErXG7S/XZQsdgE5wBS9e1sLX4pcZFMmAK
	 D+I+W6MEXfQ11X+MizEDVHKH7hSLTlF5cUMLaLJAKqCFV3qW1w3atrC4s6YTBMz0c9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126719;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oRmT3s+9/hIQG5hkCM3GwFvQNXB40lUmvqMOIksAK7o=;
	b=4dK3Wy6N6CqbUnI9zD/4Zf1y/ak/pfB5XEuZQus9hhAn4OyCVAqonw/dGkreWn56JfV4
	 NvMZJf3Eu0QbgjbqvWwQ4ORTSF2IMo/SdVsinVV81xCX+DLBiFI80FjIZbgmgb42Em6WF
	 uYdkkWC/eukPwOJVcZ0dj75lsEcN57W1irzxzLjkZwmx/Aejsbom3v7Q0ZMH2tqN6cr9R
	 9GtUbnr2xVQC094HkffS1bERmqcm8Msq1fe0WV7W8PJ5XKEFDHWeky9vw+d+eKvQ5SHFr
	 azgJqzpmkfb1v4EQbFkgpQzWn3B2U2Xn1N6shWisIkkvdUMy2Whhv5tSyOUZBF0b3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/GCsIhQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DEA606A31A;
	Tue,  1 Dec 2026 12:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/GCsIhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E701F000C1;
	Tue,  1 Dec 2026 12:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126718;
	bh=oRmT3s+9/hIQG5hkCM3GwFvQNXB40lUmvqMOIksAK7o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l/GCsIhQjSSov1nevlFMY/wnkcp/uvpI8teCNTrBC7cXC/k9eQYwajz+O1E6DJ/Qp
	 gu7Fm5x1+swHDDfKlUzs0Lmb0cX80Mmn4dcFBXRW+WZJI0RcV/Lbdlry5XWlHZ39lo
	 +nSb6QuCWzWblq8Ys6B/J2lAXZ/AWxEu6YeppWgjvy/Az/ZeQB2Evs6hBlOUfF0IBR
	 MrNtr+q+zBTc/5LpHiXC5J5Y3al9BzEyrnhEw75d0FrKVnHPz+TA5BtE3E69xj7QBq
	 L70umrsrEOr90b4Ao05B/uJnJxjT0tXkc2Ihvm31yPntAxDL73T35/ICryIzFNMRAY
	 AzwWAx2VdaCFg==
From: Mark Brown <broonie@kernel.org>
To: npoojith@amd.com
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 yung-chuan.liao@linux.intel.com, Basavaraj.Hiregoudar@amd.com, 
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com, 
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Richard.Gong@amd.com, 
 Vijendar.Mukunda@amd.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Poojitha N <Poojitha.N@amd.com>
In-Reply-To: <20261130152104.3803413-1-npoojith@amd.com>
References: <20261130152104.3803413-1-npoojith@amd.com>
Subject: Re: [PATCH] ASoC: amd: acp: add RT766 SoundWire machine entries
 for ACP7.F
Message-Id: <179606381693.253439.12684551687168410341.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:36:56 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Mw3pYiCrTjmZjejXSc0QxTK5aAnumk/+9wf0IbOetws=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tv9MMzQtkjAqi10eGrvt/4FMr/Ck1Se/LRE+0JL23
 mEC9/umjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyklJGR4VV84IsNe1MqLV+u
 etxsLnf0yN8fNgJFeazPbZpnRkhfE2dkWPZJfp6+RL6Gp8H/GdIuf1kLb26tyeU8eXwDU2Nmjqs
 CJwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 20:49:42 +0530, npoojith@amd.com wrote:
> ASoC: amd: acp: add RT766 SoundWire machine entries for ACP7.F

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: acp: add RT766 SoundWire machine entries for ACP7.F
      https://git.kernel.org/broonie/sound/c/c292fb07f795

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

