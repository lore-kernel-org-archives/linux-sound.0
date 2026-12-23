Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065951;
	b=RQZdykAQ0zkh40XhaAgpgaECvYZGsAbPRgUeVESjGqHk3Y0USsj5Bs6WGNV5mYXpoZuE
	 LgozY+SRJf59Gmi7S8OvUSygE/5Y3jqPt2/4FKm1DDve5YmW5ENY09mbbYMfkjGIbJKzb
	 QHH9Bp6QX3fD+Ww5yu81N03R4Ev+yFeiBiBO55v7WIwiv0b9aiI0mqAt7e9ur/hiYy0TL
	 3LcPL0iXTNX7Z+yS4gDlrGSySKAJLlSW4TDwCvskOV47kj3eTkNfWuzfnh5a/5sZaOF3K
	 eGnEhT3E/Yc6OkmP7dsXKBXc8sIuqBfivFagpLwVcrU28XqzGCKddvCgL1haODfTLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065951;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OWu4KvExG+T1SbftPqgCSjEMYztJF3NfQ4F8RoPqkAw=;
	b=hyu3XweerMkaugtFXvrfysGwL+AbpJQh3HQldsZLI/AZXcJDe6ClKLusJDMC1oVO1bt1
	 ayBqKShnPAkquApFQv/CG/pB8CMascN0RfB0V6nhGD6vLvNX4+IGxkgTtqgT0j2+R+nly
	 ECnkUr8ikEKrcaYKwrdycFioppVqOjAH57Q7ew27B9bUMueUvlDWt9dlc7n1EqwXPktMf
	 q7lgwuEreO3XF0Dha0iU4/La6jRmAU+9V2i+LO8PxaH79Ag4JXP9HQB680GGI0VY+pxO/
	 qZq85R+MstNeCVSQt/gBuiYg64mhUghQ34JAuPCRAZzM5CFiNF4e/+D+UT2j0TLke3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARMi03F0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1378606A33A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 22:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARMi03F0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A9C1F000DB;
	Wed, 23 Dec 2026 22:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065950;
	bh=OWu4KvExG+T1SbftPqgCSjEMYztJF3NfQ4F8RoPqkAw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ARMi03F0xldi3Fiy6VZSdzLWggaDXdcfZXrCr1QjItwGJ72sE1d14I8EDIn6wTo41
	 in4+uB1k5kG0oi8XW7BlWGKXSA9uCV8xFZoB9pVh/fkD2TDfCa7ojwAIUa3p+5DfYk
	 2GPwuyDxR+5vHghxYXGj2r1bivBv8FKC+axubs2sIRq8Ze1TmhnRwWVUpnEAump6kY
	 Klpyqfc5MeNO3iLrv1uHlg2jdEGzVsJ2r+TxhQdDnkGe5mFVOof+h7hUJ21P+evSXF
	 fiMkfg+fjz9IMRF8ltjK7tzrOnMgbsaScuWZOmayIany6gMYvgklm4HxFXiBU68U6d
	 p2ZKmjTbbtV/A==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 7CE873C1C559;
	Wed, 23 Dec 2026 22:45:47 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 suoyu <suoyusuoyu223@gmail.com>
Cc: linux-sound@vger.kernel.org, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 =?utf-8?q?Bu=C4=9Frahan_T=C3=BCrk?= <bugrahanturk55@gmail.com>
In-Reply-To: <CADSKtn8E7zJ46=T4OJsShW4XQ32LeSKgN2s11jx=an6neXgnJg@mail.gmail.com>
References: <CADSKtn8E7zJ46=T4OJsShW4XQ32LeSKgN2s11jx=an6neXgnJg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: amd: yc: Enable the internal mic on MSI
 Cyborg A15 C1WE
Message-Id: <179805193993.962067.13556786257870963435.b4-ty@b4>
Date: Wed, 23 Dec 2026 18:52:19 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=uMckr1neETyctCM3lGun+waMrFu/MEKLbnpDcArYDuM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1/KXPqfyf6avtI72n87V24ZWVIRZPt2zdF/o8JrJA/
 dV/DtubHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIzw2MDKuvbV10/FbY7JYd
 nbEyW54/mRC/qs5ox0z+azO8Dk0N+p7G8M9M9mnQKYZJjoLt/XX85U8W/rB7UsaQf4JZUL1/47V
 tP7gB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 21 Dec 2026 06:23:30 -0500, suoyu wrote:
> ASoC: amd: yc: Enable the internal mic on MSI Cyborg A15 C1WE

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: yc: Enable the internal mic on MSI Cyborg A15 C1WE
      https://git.kernel.org/broonie/sound/c/f9e5dd0e75fe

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

