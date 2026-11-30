Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127912;
	b=a3tsRI0SltWtgce17qFwFxBX+WjucX7hOEAwo5mnWJE35S99fMEsX3BiMKjg3VpEban+
	 8yky3FzpUI1QzeDLIa5OQUNG05wDpEwW3ILxwj6ZE7Y3FcOngKzQ7HW3j/8Qgk/Yp+/9H
	 Grl+ih4sM5KTldSe/Ktk5oqFYX8yavaBwgLbAxpFxvhrVQXxIBHZB5kO7/GH5Fwu8xNXI
	 CyhTLc6Fi6YhjoACarGDGGN5xDqd2MW+SKEXTMXNMThV3+YQvXeqZalCu1euubxPeUago
	 9Ux2w2cF9cEsOdqXE6+ArSx+MVk2QGHaGgZs2vjlKlc+/RZ5Bw1XlxNa2fVirtj2awg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127912;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s7utmGXZu2J80t9TcNqVHCx85v+iRLdZjlG/FIjMPD8=;
	b=WY6iaogfVBZtGavJQRvjKaDabDnHLekfahAOG6qJSioBX5TaQmcNdC4NbhClyEtdX70Q
	 uzog9azMl9TtG04BTpKxVxSnVEBQu2XyPyKrVhLenIdp2O3dhUzE7B02NywRCAuat/PmB
	 GfObwVUJBUTMLISCtCG6e1QyYggGMkZGxnA9DL8sP4qvTQygBPqCJUTKe3OvJ/YEIW3nh
	 8TFNBiS0Vt+bALPvZd4rJ1jZYDsiY8wSudftAH5p6fdim6xhrM/zer53PpRuKefFfENOz
	 L29iMZiiKHScc25nOjQy1AjRduEJHmdMKU+UDoOP2kHfm1/ON9CDPbl5b0pshMNw+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2pwD9TT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4EA606A32C;
	Tue,  1 Dec 2026 12:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2pwD9TT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42C71F0092B;
	Tue,  1 Dec 2026 12:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127912;
	bh=s7utmGXZu2J80t9TcNqVHCx85v+iRLdZjlG/FIjMPD8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=g2pwD9TTaWqLdHv1+XanF5NGu+17uE4FrCnvfTtEmLxx6BDRkSn99lertsI0xKH78
	 um09HRn53kOh4DKQq61y/ktT7AP8bTv/S3EFH3ol49YFAFeWqozLl+EZHYLxHck54J
	 G1wL7OCiO/FOoCuYE8jJTSSaxTplpLyJ8uMNKbItF8lHme7Hr5y7p0AH0FEcUCQ9DJ
	 Q7pV6/hgabeB5U47veejHuaWPX6JpBMiwlCsQuC14l0BSuTClF+f6TtJzQqsez6oS8
	 BmeLdCq7COcVrxCPEArQmTDeShHLQT598/uUMZHiAzATgIXComYkmRfDNg0pJ2csIX
	 96wjyBkEQ5q2Q==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Manuel Ebner <manuelebnerli@mailbox.org>
Cc: sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130092932.1812155-2-manuelebnerli@mailbox.org>
References: <20261130092932.1812155-2-manuelebnerli@mailbox.org>
Subject: Re: [PATCH] ASoC: SOF: fix kernel-doc
Message-Id: <179606538260.253439.12094824721881210939.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:03:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1068; i=broonie@kernel.org;
 h=from:subject:message-id; bh=25dyF3BVUIlvRcS/osBplRLbCj8tVhWqm3W+/l7+4Dk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59iyJXLFgxdvGQ9/Krfi5SmM+NDjPlnh4s7eEQ3s33
 7z8PQcudZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi3/sZGbb2ZT74eiU+nukW
 654ryp/SZxdOdFXoi3Cvtvv2OtA7J5fhn9E+4a3PO5oTEwUD3+3/qBW/MPSCl8bWkFOiPsbWKit
 6eAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 10:29:32 +0100, Manuel Ebner wrote:
> ASoC: SOF: fix kernel-doc

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: fix kernel-doc
      https://git.kernel.org/broonie/sound/c/dccd5c63dd37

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

