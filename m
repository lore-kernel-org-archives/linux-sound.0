Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917118;
	b=2ZldIK1Pl/+GKA9dd8wu1ACTIFKptkAV0JPigcOh4f/2k3V3CPyZ0f3bSQ7Z+XetGSXe
	 JgOFdA2494JXvVX7sJoY54JvaOzWGIVbl/jIcoFBtP/m7gN2C87VcNoSMw50y5K6KD65e
	 7rtITppjpeuYNCERZU4AOdTW94IUb715H/4vNU2SeNeMPbLGfUAU6Ihf6JKNg2ymV98qE
	 PDgjwm4ws4K/dhnKzUFl/e/QJOOZom+agQrc+oZ/rI6HWAKDf3s8xX7WATF+L4zjIyhUh
	 t51dci5Oykn6MI1Y05TcD95ToxxAabqDIXxLJ0Qj/mm10oSGBPaLGl/liDHhv5ZZDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917118;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cbyTgNssBBTlaKBHDF5GYpn5q2BhHkTZpx5COiHF46M=;
	b=1SoHAOvjNBkU8DyZ4lSaGZ4W/waAeypEVsruKRzEnMAyaOoucdHSuWpduWJH7mwHvUqX
	 wFtsXSaQ8s0GAUirkoV9/xoHT/bZEubIJm0OZs1gZcvxsmnEYZZZVRoVeocMkGWRKwvu+
	 l6W/RKry5uGYXyTE4D63Cf47hiRRfrppsGFrgvaxLjy2zskb+HXSTckatuQa1kn1mXiqj
	 hjxURQmplaP1pzUx833a+CYwb6ErPLvtbK0ofM+3GlI4aZiI4D7fWbqt5ZI60YgtIw7/l
	 juQgJXjS8hJPiPJnGhp4/hKqzanb/866q36N44NvdRtQ2KK9FvJepEZ573hzwtQ8New==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtRNnr05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9056C606A31A;
	Thu, 10 Dec 2026 15:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtRNnr05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CE01F00936;
	Thu, 10 Dec 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917118;
	bh=cbyTgNssBBTlaKBHDF5GYpn5q2BhHkTZpx5COiHF46M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MtRNnr05EPD/2xYHl6p99j0dMi8sv4+MmMwZP4hvc1OufKqGFJMDcPKbr6VQIyqfo
	 UDpU5ZPmPdmvKqjZIiNSddQ+Dy9XPoz5dxW2JggsQXdZqZgXWSUrcxCGYQMMVTrx2L
	 KNMPAG/RnvbLrNsAi83sHUqs9Ro+OMJAFh9WPdrCTPEJ2fHwarM3ccX9Q5keN+Jw/F
	 Gj0xLXijUMKkp59RyxxBntBvSRtz9QU2/99T8e6dqXYPwYLaQ3h3M/yG0bxbwso8zB
	 YJBq7VyoTszW2vVu1Iz+xrVy19xa88e4Vxt7PLNJI8I5UIOJcCZph6VSciTxD7YWP5
	 CcWx9Oo3ih1ow==
From: Mark Brown <broonie@kernel.org>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <SN6PR19MB2303BE99A9E0E7C4F64B516CFC422@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303BE99A9E0E7C4F64B516CFC422@SN6PR19MB2303.namprd19.prod.outlook.com>
Subject: Re: [PATCH 1/6] ASoC: aw88166: fix RE value accumulating bits
 across profile updates
Message-Id: <179691360272.176092.1879387004590295868.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:40:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1788; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KF2pep39KvjRaD6tkttyqpc3x0IClqjVFFHiY1TZSNk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKljlf/fntB5OvdHBNPmV4deaVdmX0+Lyravr9t6+C8t
 G5S/wm7jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwkIovhf/av1PKH6jz+GQ5T
 v12ylJYRm+x07MRRUVcPLc7nXPvqhRj+Sv8Wn2665rF+qLT+Z560j44vuA4LebEopN1XL9zOfHA
 hKwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 26 Nov 2026 22:28:43 +0100, Marco Giunta wrote:
> ASoC: aw88166: fix RE value accumulating bits across profile updates

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: aw88166: fix RE value accumulating bits across profile updates
      https://git.kernel.org/broonie/sound/c/3b65a2449b44
[2/6] ASoC: aw88399: fix error checks in aw_dev_fw_crc_check()
      https://git.kernel.org/broonie/sound/c/1d4dae94d044
[3/6] ASoC: aw88166: fix error checks in aw_dev_fw_crc_check()
      https://git.kernel.org/broonie/sound/c/76c9887bd942
[4/6] ASoC: aw88166: check chip ID at probe
      https://git.kernel.org/broonie/sound/c/68d4a9000082
[5/6] ASoC: aw88399: fix the expected value printed in aw_dev_check_sysst() error
      https://git.kernel.org/broonie/sound/c/037586f110ad
[6/6] ASoC: aw88166: fix the expected value printed in aw_dev_check_sysst() error
      https://git.kernel.org/broonie/sound/c/eaf40249449c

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

