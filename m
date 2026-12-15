Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417283;
	b=h7+dtEMfe4Ii4Wt/1n2Rw4vdWjcqOqx+RfoUovZaMBphVeUuCMOYWjvTkkZR5r2s2okE
	 WH8n2GIsWZhKAQQsmZc2NFRwJbnIu1MtXrQ+iNtSoATJB5d83L/UmzMR+ppvKkzCqj3Z7
	 GK2g5rj66gAN2L9tVObBjrG+4nwN2/OCEFHQHNfJpCtQhgm6IB2Yo4nxtKuj6BYMy4Oec
	 3F4uJ9DUFdwEfeQlQ7mK18xgsIO1TeRbznGLpC23h+KOy0n3fYeJh+E0GNrDxn8AKjov3
	 gEgqQaqMNioGuSS4Aafykxz/8zBXP0Ev9akzhaNGdMSG7YlBrsNLHaMO3PsMJtk3kpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417283;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qtML+X+ypOdFDALc3YUAM+yxaJD9IBDTB7KZT3yIOg0=;
	b=zfx0ugWw7Q6Vdd4qEt+ehBonfqvLlImYMv65U3ZB5XzvWz1rzjIFz7AzRVE4Eb22gu9U
	 KOGIh8Ta+eMXCvlOk70G2+27i+5lCUqd7APsX1JkHbpdDfIxfLUp4Dyhdf8oxvjLibV6l
	 9iUXi7zsxe70ZvHI6eMozoQYYw0mHbhlIG8ddxQu2qp9wAN1S1doBkghHx08mw88SP8tI
	 bRc2NgHK6X/gLsJMurfq3auLXFyyWYqd3C4sO+8C2KTR9lBAlCuLygkT8Xh9vrG3w3X5q
	 NKPteMvi20bcGWPeXa5Q7ed9t3enTg36IQ8WuXapZf395wyPCurjdSrc6ac7mwRze1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuF1mnr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657A5606A31F;
	Wed, 16 Dec 2026 10:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuF1mnr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A521F00936;
	Wed, 16 Dec 2026 10:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417283;
	bh=qtML+X+ypOdFDALc3YUAM+yxaJD9IBDTB7KZT3yIOg0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PuF1mnr8h5KgeM+bBPQ0YrsbHJux81fdiBlmTbmxBXEOz5zt5HFlEyNObpRz6FGJF
	 NlM+LDSDGP/qpYlLMTFJ8WUnrwZxS5kMUKFexBhfbbaljiJHC63aUnuEgUy3ERbXaj
	 +8D79MqleP1qPS4miCljdxSqsSM4mlz5yajLjCfiSxZ4ahRVEwJelz7lI3NGbpDpG5
	 Jym00aiTXjxuiIfkMbiEeCDil3sLffOT8I6GkHBsFs6sxN5Hx5KQW9HYoiTvl9P/cW
	 vu5wvyJI7pYRlULPN9a88rZUHTEJHgc4jT74UPSK6ZiSLaVRRUiZRaf3wxomC5NRD4
	 OLu7QniuYHlVw==
From: Mark Brown <broonie@kernel.org>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Shengjiu Wang <shengjiu.wang@nxp.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Cezary Rojewski <cezary.rojewski@intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
 Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
 Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Myeonghun Pak <mhun512@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Tristan Madani <tristan@talencesecurity.com>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v3 0/4] ASoC: codecs: Use devm_pm_runtime_enable() for
 I2C codecs
Message-Id: <179735276003.5619.12892533230043629192.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:39:20 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1690; i=broonie@kernel.org;
 h=from:subject:message-id; bh=XLwlH8XziQc/7lFv09ImZ0IlWRFLO4TcHpdM6DepOKo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMm2KPVZ/S5oQH6E+WzSr4EPrswgvptPhX09Hhyfd+
 fxOt8Wwo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABOxu8fI8Jjfl7Pr88HPb/Zs
 3rDDyO8e+/3sedHTeNW+r/xleLKsSYSR4U/Rs+hzQtHhJa7+p5QecWo6tb2dz3H66vlnTGv3qHw
 KYgAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 20:40:21 +0700, phucduc.bui@gmail.com wrote:
> ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() in I2C codec drivers to
> automatically disable runtime PM when the devices are removed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/5e7c569c176a
[2/4] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/faf2d263d205
[3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/8c85a84e3189
[4/4] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/6a656c7e40cb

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

