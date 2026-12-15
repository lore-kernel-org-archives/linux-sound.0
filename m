Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417275;
	b=FGKXfu6RVBntmapS6DrvEXpkDuggqUm1ruQxnZOOs1YhTFSzKQosa++xCWCbo7WLkGHH
	 cMgrB447b5OBIK3oLdiXviSmkCWzjfUpABhXbHnmiQQmvhUges8O9HH/CQrLNofxNyZPP
	 Ij7Odc4ldVox4TziJT71r9W70wehVuVdEAwQkS0WZerE8cq6av8Xt5N6acYF5G368SJ/P
	 8tAhxEXSHkXewO6O9Ghv3TomvLuSelVcWQU3oDVFsqmw0Cw4HpjHnfILxKoEA05eDvSNs
	 ak/0Ox6y1QXYTbTaX3FawJ8o04v+0PivLJlco4yN6/ZWa7uuxDBdwhoHeb8VYCoOZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417275;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/8ceCxQwF9MiFcaoizirpqEa9WiV8vlGGTI2EaESn4g=;
	b=U0dMeoIL5Nkf8h9DAgUno0JjdCl65o9iAL/zI3ZA7v2D1UQairgkHHxL4WRod44jKUty
	 u5ZC5lMXF60KnR8JeSGFxvW7EEoUdeQ5AVQZ5Q0IBxLTCv1XBKLNlK5atYyteC6/q1d1b
	 /5dYk7QTgk/zJFolrRER+L+uMH9OJMQKBMH7O2snLRWlxwJq9JgQkDKHMiSD/OL0CLPuk
	 EV+3OQ+Asu3x/Lh7eV4RmQ32/X6jvMIYzx9Z2LnQDCUYmTWOh9nDiaXA+8lWuQusL58mv
	 B1Fjnlgv8+Ooj+dA+eUo+lGoyIrLAtVwoy9gtDdrzQW4HvVjEFDZ3XiptbXWWvJbYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQbwW+u0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD64606A327;
	Wed, 16 Dec 2026 10:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQbwW+u0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148CE1F01565;
	Wed, 16 Dec 2026 10:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417275;
	bh=/8ceCxQwF9MiFcaoizirpqEa9WiV8vlGGTI2EaESn4g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TQbwW+u0QTWI+eEVd7ls9JUN8p13FmHJvi3Q6GeBmePqhixr6QPWvX5GoR84nd/S1
	 e0ixEuCUtGl3P63xDZm8pUhIrvlVHwgO3Vrmtprs053kiTrUpDQFed7SfiXqKrOPr4
	 8ewCxPUyiIq7ccetTiF3q8RLjislduCKHKMyCwWHCBuBoZY7mEsU1hRfYS+u4qdmIS
	 jglBN2y8mmTUN+Bsd+MTD+vAJIQTJk6HSDv+4GwqLblbciMKSKbTqUi85YDnoYaCZQ
	 pW4nOyaQPRfGayDwkz4LSc4cdCi4owDHkQ5oDMvGNWyhwmHBwPt+FcQrYp0YE91zsO
	 6dcwaXkoEri8Q==
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Syed Saba Kareem <syed.sabakareem@amd.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 wangdicheng <wangdicheng@kylinos.cn>, 
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v5 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Message-Id: <179734984796.5619.15583949633309495773.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:50:47 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2370; i=broonie@kernel.org;
 h=from:subject:message-id; bh=wohyQvL/hQj18DevlqVWtlhya7+dv7pHl6ZMoxRwr5U=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMs2VeM3eCk77tzGg7JS7e/W+uQUqB9a+3RH479385
 VbyM76GdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAidiKMDH+nrZ6iI7oucEvD
 4oN3JZZ5z6l9ns1R9TPl8Brbw63c06UYGZ7dTvXmmXDK5JZy9l2NXwUaCw5qcBZGnFJ7lzuvcl3
 qf1YA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 18:47:55 +0700, phucduc.bui@gmail.com wrote:
> ASoC: amd: Use devm_pm_runtime_enable()
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() in AMD DMA drivers to
> automatically disable runtime PM when the devices are removed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/377fbba6bf73
[02/10] ASoC: amd: ps: Simplify component registration
        https://git.kernel.org/broonie/sound/c/e7239168e7f7
[03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/33d5abf46c94
[04/10] ASoC: amd: raven: Preserve probe error codes
        https://git.kernel.org/broonie/sound/c/6abbe557a88c
[05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/c8a6297d6c8e
[06/10] ASoC: amd: renoir: Preserve probe error codes
        https://git.kernel.org/broonie/sound/c/3542af3543a8
[07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/ac96d6692a38
[08/10] ASoC: amd: vangogh: Remove redundant error messages
        https://git.kernel.org/broonie/sound/c/88f732c3d640
[09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/349cabd27670
[10/10] ASoC: amd: yc: Simplify component registration
        https://git.kernel.org/broonie/sound/c/a9202d05a8b9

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

