Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417292;
	b=t2SeP0qmW72CpSCuOQ0UVAdkOUI9Rt/CgDrBAv7r1AJmqjPDIzJbbWYOMx4jmHcanieA
	 NSKPwwUixMaxYy7APAbISTcvriZZLly28B5tbq3riDjbyGjQMR0z6rFH4zALgvuZWqCaj
	 KdpW+8TCXqQh4/hqeTUINk07/CXJgUbe8OSyMrpCIVnBUOdGBZVyXZq8gwStbQJhzoQFu
	 s8qoA6tYXaNK5EHywH1MnE1l4KRAveUwQD3QZUa+lo6DLAQDCoQsEOEncEBuLGN5YaiRv
	 rQETZeaub47Cjwa+a50kvLI6yHf6KE93bSpVxJ6UXO8Fur/ntx7g56lrgiJNVLw4s8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417292;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dFzZI8kg6VrG6vb/oTNg76+KE4cFKNWnqvo6PHvhhDs=;
	b=13zv/Xg3t/YWHnaDU79fvzr+UMkx3NACmWqNSsoKib3hOizqon8vItMa3/9t415wsmkq
	 gnCsD6y+6oLdUX9OZHgxKE/0olJBYmRbe2MBjmsaEPL6qN8ehjxiCIg9OKjwYadP/C5l5
	 JcA6I9hJ5GWfSHmhuBthH0i/RA22OkGl46J+Bc8H1X5Cqe/cs4Bk4zeJfgnORJ7SKDBco
	 AZbFL72ND/+19L/IDRkFHs6oENykTekSiYagUJW+7Pc28aQ3Wpp1OI1wSFEUfD9FFmJvc
	 yPl9f/yzTPAKmly+3/UJNQtv//qguD4Nq6iYzP5aOyhV1EyI30aurFRz+ziYTjBiTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GasHLKx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58B3606A31F;
	Wed, 16 Dec 2026 10:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GasHLKx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1001F00936;
	Wed, 16 Dec 2026 10:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417292;
	bh=dFzZI8kg6VrG6vb/oTNg76+KE4cFKNWnqvo6PHvhhDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GasHLKx+KvN3s6x1LR63CFeaFxG8wMdrhnpsvkTiYfknte8haPAT3Ad9qXYicGB1J
	 jokegOW9nFA5IoBc9p9e5LR5/BGcMNd7GIY+U230FJa+cYx/GnMLpZVJHSz6S6JKO8
	 tHlJQZ7E9qt1vhMwN7Le92rNiFH2u6wY1fBrSPpotPbSQCLNfC8StEv490ETQeEKkF
	 PjHy7AD++pA/7lFMLSLXNxo/Xf+jCqbfx/cbNiXU2sGdgTwDmHReN29SqjRZlhY/Pj
	 UTjTDdauVIO0BOIwqwuwBoSMJSGW3BuUFWumYUK7GVMrAg/33PmiCCoVIBPuxHSLkj
	 K44oYKElYCCXQ==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261209134143.1296-1-phucduc.bui@gmail.com>
References: <20261209134143.1296-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: codecs: Use devm_clk_get_enabled()
Message-Id: <179735154528.5619.11212974642934161396.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:19:05 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fTGuIz5OWGLyfoF7n53L0jgX5YhgxTHWBLX5TnUGodg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMj1mK0eylqy6fb777jtDExOmGvHdZvV8Vbf+zlydq
 tOx3W5uRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaSp8bwV/517ub4HNvX5Rfs
 7G4WqLe8iNi3s8VWsJaZQYyBKWzDM0aGU583WLM7ZtyYcr/O9KjlRr+Nz2unGHKv1RbWm8ZgvlK
 CGQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 20:41:41 +0700, phucduc.bui@gmail.com wrote:
> ASoC: codecs: Use devm_clk_get_enabled()
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_clk_get_enabled() to simplify clock management and
> remove manual clock cleanup in these codec drivers.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
      https://git.kernel.org/broonie/sound/c/855398a4ab1a
[2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
      https://git.kernel.org/broonie/sound/c/8716a56f09da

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

