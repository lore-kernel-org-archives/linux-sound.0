Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648088;
	b=qS+NngtBNDhDyPA9y4tsPYt0K8NM90kkp0D2ytCOhPQF0puB+EpOX2KwM7STsTmXjLsg
	 /i2YTsimphHNcj5uglUFxED+dJsljNF/nFI2Ehn2yyLGJgDPvn2psCzrvLFTw4GCjIOBH
	 MknjPb5mQcmuU0mF0UknhLt5jTvekiUYCKBCaSLVSHNov9K4+4YsmLRzni2HsiZaIZaQE
	 RTM0iWAs/kdecJVl5Nk/BO7+XM8DlFjkD+vXs6W2XTyFCBbLReFeOXGnKkzkRcwxW4oDv
	 ZJbGYowiCfXVK67HmmhSrNyDW2v+p6p2IADRgU8IuLsQsgLlxEJK07TjiF6G4k+R/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648088;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7I2pujMOtIMHp5HVvjZM6cYS/b5uv3C67Smd/CPA5jU=;
	b=Up8OWqd6Iuv87uTEDN6wtEEjd0FhOvLpAGX/8V6LAgE8fOH71JdFpupCAaTh2wMYmH6q
	 MG/humkeSZBEA1FvN9Jb0ii72Zpo6JFWScnS4tc0n0Tp+FmP1DTba6/mgNn95cf/4CUA4
	 yGO0zFjZNi++od92d5080/Z5CoZ1efJ3jHbcGkX+pua55KiH3cE2Qa2tEOvhYtqcc1EdH
	 OkPaJ4s2RZ/1c3Z1+QhELcqHGCG6WH9vvJ5KdEQlKFxWIltXz3lA5AUyl94e1xiG0BeUB
	 mQaIYhpTllzdUKRGA8ogWQmUlbbhCU+eEOl1FdZIufQ6xtgVqyvVlraea5zsH7Cs0Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Oy/tPrnc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD89606A31D;
	Mon,  7 Dec 2026 12:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy/tPrnc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BB61F00A12;
	Mon,  7 Dec 2026 12:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648088;
	bh=7I2pujMOtIMHp5HVvjZM6cYS/b5uv3C67Smd/CPA5jU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Oy/tPrncVBWbG7Y3WKbr7bu0b4XD57xzZekJwjjh1q1FUJBSldrCoYi2vFOC4AV5U
	 rNySCO8L6t6/OpkHc+a0GbqBDix3/5QfSLFLf/GnMEY0AZogG5d5Ubg/FXGKO5BJKs
	 J85iU5rrbpiVjHULWA1I3PukrUOBKIxYOmsz9SWRQae+CWLQ9MiSfK6ROsxV3wtuah
	 vdMAuaBxbZ/iIoJSr1WrewWLCYD2Soa6YCZBR72cgAvtVrl9vsna12GHoTdMozSJfE
	 jf4kR4oJ+Gs1BLkDBAc2JWBx1Wbvm3Kvv12wYZIkgtylHMvSCGcFGDuz6Igxl6ambl
	 IMVIjUO3/iXag==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Michal Simek <michal.simek@amd.com>, 
 Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 naveen.gaddipati@amd.com, git@amd.com
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
Subject: Re: [PATCH v2 0/6] ASoC: xlnx: update audio formatter support
Message-Id: <179640923340.164407.15561516038239678505.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:33:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2027; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oA2VrmgSrXcqJUhhwrZyIXJRT9PuXByMJIf9UXDw6Q0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1ky2+JfxLaWgaKvnYcvf3MLibyvEk1t4d089Lxtc+
 611xRHJjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykz5SR4airdd1q01lhXYof
 9119rxTBNfH9Dbl1ipenN37tCWdqXcnwP+UI//EnDawbLD6nxrrpRRtc8rE7t/na5zYRi2dKE+o
 fcwEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 12:40:14 +0530, Dhanunjanrao Katta wrote:
> ASoC: xlnx: update audio formatter support
> 
> This series updates the Xilinx audio formatter driver and bindings.
> 
> It adds the AXI4-Stream clocks, enables the required clocks in the
> driver, takes the DMA address width from the device tree, and adds
> support for up to eight channels.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: dt-bindings: xlnx,audio-formatter: move allOf to the bottom
      https://git.kernel.org/broonie/sound/c/5cd76f2e304a
[2/6] ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
      https://git.kernel.org/broonie/sound/c/6fd68981ecbc
[3/6] ASoC: dt-bindings: xlnx,audio-formatter: add xlnx,addrwidth
      https://git.kernel.org/broonie/sound/c/43ea69e5eb27
[4/6] ASoC: xlnx: formatter: get the stream and audio clocks
      https://git.kernel.org/broonie/sound/c/441913a93646
[5/6] ASoC: xlnx: formatter: set the DMA mask from xlnx,addrwidth
      https://git.kernel.org/broonie/sound/c/c08293505965
[6/6] ASoC: xlnx: formatter: advertise up to eight channels
      https://git.kernel.org/broonie/sound/c/6cfd4e521f07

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

