Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126784;
	b=qui0bkNyGzesAdwMQhPNlSKFnDpuO+CpM7tv/CfVFk1sx2E66Wojgm0Dw/d3Sl/xejGC
	 KZgFaxiSUnfthrOfiVJWB5Iz8eHUVfFabnSNDcRM0sPFAy531OKoqBn9J6JYxi3gKHLPi
	 k5EYLnmbcaM20C4H73uA73AfgvzUL2QiMb4TQ6Jp8ZurnIQU2LbzxYBTmlUxFjH3/KF9w
	 RH8C/4+4At5q2ZYz771SLMTj6yqx6jpDckuJO2m7yXUhAXYCK0xb0oKqk4xHIym5wTGgi
	 ErAnVL4vyBAazinSsnoDr25nTmIvEcy471Ej6bexKV8W4FlTx7uQBfFSlHw21ho6KLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126784;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+/l+JbGLxRFSrDHsgK4fYVQqKZHtBChZwKUUkMSaDxg=;
	b=ULLHgAfchFX1NjcChRIYHjoyHMIqCEP2sw+K4wjrv/AjVpVObrgMpd077ICen3QO6Wdl
	 bsRrrvpNmJBLPtlp+tDSBVt/etAFyNFIs/vlmOhy/RNtxlrKJxNDU5EdjsagaPdBYymoa
	 mQ+u5baNU3lohHLypUIaBnYDxNxJWFO/DN4yfXyVoA6tVxQs6b+WHYEqs2f6d7VNKtnGI
	 SziABpJ8QJcAqVm8SksHcY8qcFCaPpqqZFICe+PdenACCHs/nBVJYxw1CDLL2Hit0Bp3i
	 4OvV4DPYJ8e3Ef9Mj1AHUPcRHEKnPpGgBziMFDfNsyBrUckpDahNjWKfp0Gr1RzdV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdwZMFqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4106D606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdwZMFqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8702F1F00898;
	Tue,  1 Dec 2026 12:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126784;
	bh=+/l+JbGLxRFSrDHsgK4fYVQqKZHtBChZwKUUkMSaDxg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PdwZMFqnox2SJ3QQIFAWqvDxw48n7uxV7F56TJmFbOD3ob0TbD15+JxMDkLleig0L
	 GFbGqx8MOuEPhIRJgUWARXsLCecMgGYpUpvXvgsTAr5/UvZRrZuxLfY5zsljEMrghg
	 Ty9eY/h5b4f793IqQEnbOWc0IQG5YbAUQ/bX2XskIadscWQxx28aa43bFUNEmx4mRl
	 JkzJH+fENHg1AP4Ob5wPMuANOyrDwJF+CTUdTJ+35mh3raam8+cfzFDYiBHZYJ1xyV
	 hY33Tp/w8d9AlotZ/bKGG6Y2r0EgV4khBhUfKlzeIeQvvdu8qPvPsg50zI8SDOeDGn
	 tw1yy0UFTuCkA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rafael Diniz <rafael@riseup.net>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
In-Reply-To: <20261128092306.1566199-1-rafael@riseup.net>
References: <20261128092306.1566199-1-rafael@riseup.net>
Subject: Re: (subset) [PATCH v3 0/2] ASoC: wm8731: interface activation
 order
Message-Id: <179605789788.253439.16773133537309165862.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:58:17 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1563; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OBvqZ1/gqFOoApjA8Ki/j2WuhP5j7GJAP/HgpcL8nzg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dlimnHldIWpkFqf1+h6r+0Fm5y2b3rq/uhDgUGP4/
 gnz32OTOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRHeyMDK092+4xLFWea//i
 gmDlNKOpbebTBS7d6bie9iX2TNvfc78Y/hc6OTNef9RnvbxgQYJiO3/Rfs7DYZnVdpuLG5I+/br
 uzA0A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 09:23:03 +0000, Rafael Diniz wrote:
> ASoC: wm8731: interface activation order
> 
> On a WM8731 that provides the clocks (96 kHz from a 12 MHz crystal, as
> on the AudioInjector stereo card for the Raspberry Pi), about one
> capture start in five came up deaf: DC offset and noise at their usual
> levels, no signal, until the interface was deactivated and activated
> again.  The trigger is the ADC powering up under an active interface,
> which the driver's ACTIVE supply widget does on every capture start.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[2/2] ASoC: wm8731: use one sample width for both directions
      https://git.kernel.org/broonie/sound/c/bc34e9913b7e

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

